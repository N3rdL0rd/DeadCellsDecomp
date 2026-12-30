// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class Librarian extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Librarian {
        var e: en.mob.Librarian = new en.mob.Librarian(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [13049, 32068, 38538];
    public var dest: tool.FPoint;
    public var flyOverPf: Platform;
    public var isUsingLasers: Bool;
    public var curLaser: Int;
    public var laserBeamSkill: OldSkill;
    public var laserBeamArea: tool.Area;
    public var fxLaserBeam: HSprite;
    public var fxPentacle: HParticle;
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Librarian", dmgTier, lifeTier);
        this.radius = 16.799999999999997;
        this.hei = 55.199999999999996;
        this.frict = 0.72;
        super.disableAllPhysics(true);
        this.dest = new tool.FPoint(0.0, 0.0);
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Librarian);

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Librarian.atlas");
        var var6: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Librarian0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var fxLibrarian: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxLibrarian);
        if (fxLibrarian != null) {
            if (fxLibrarian.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxLibrarian.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_FOREGROUND_FX);
            this.fxLaserBeam = new HSprite(fxLibrarian, "fxLaserLoad");
            var fxLaserBeamPivot: SpritePivot = this.fxLaserBeam.pivot;
            fxLaserBeamPivot.centerFactorX = 0.5;
            fxLaserBeamPivot.centerFactorY = 0.5;
            fxLaserBeamPivot.usingFactor = true;
            fxLaserBeamPivot.isUndefined = false;
            var loop2: AnimManager = this.fxLaserBeam.get_anim().play("fxLaserLoad", null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = 0.5;
            }
            this._level.scroller.addChildAt(this.fxLaserBeam, this.curLayer);
        }
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
        super.get_mvFly().onTargetReached = this.onTargetReached;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("laserBeam");
        this.laserBeamArea = new tool.Area(48.0 * inf.radius, 24.0 * cast(inf.props.height, Float));
        this.laserBeamArea.setRelativePos(this, 0.0, (this.laserBeamArea.heiPx + this.hei) * 0.5 + 24.0);
        var announced = false;
        this.laserBeamSkill = super.createOldSkill("laserBeam", null);
        this.laserBeamSkill.useMobSkillInfos(inf, 1.0);
        this.laserBeamSkill.dynOnChargeStart = () -> {
        this.fxPentacle = this._level.fx.librarianPentacle(this.sbFx, this);
        this.laserBeamSkill.playChargeSfx(null, null);
        announced = false;
        var var23: en.mob.Librarian = this;
        var23.curLaser--;
        return;
    };
        this.laserBeamSkill.dynOnCharging = (this_) -> {
        var var33: Float;
        var var11: Bool;
        var var19: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var75: Float;
        var relativeTo2: Entity;
        var var89: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var var6: Bool = announced;
        if (!var6) {
            var laserBeamSkill2: OldSkill = this.laserBeamSkill;
            if (laserBeamSkill2.chargeF > 0.0) {
                var33 = laserBeamSkill2.framesToSec(laserBeamSkill2.chargeF);
            } else {
                var33 = 0.0;
            }
            var11 = var33 <= 0.32;
        } else {
            var11 = false;
        }
        if (var11) {
            announced = true;
            this._level.fx.attackAnnounce(this);
        }
        var cd2: tool.Cooldown = this.cd;
        var var47: Float = 0.01 * this.cd.baseFps;
        if (cd2.fastCheck.exists(2080374784)) {
            var19 = true;
        } else {
            var var52: Float = Math.ffloor(var47 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2080374784);
            if (get2 == null || !(var52 < get2.frames) || !false) {
                if (var52 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var52;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2080374784, var52);
                        cd2.fastCheck.set(2080374784, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var19 = false;
        }
        if (!var19) {
            var fx2: Fx = this._level.fx;
            var laserBeamArea2: tool.Area = this.laserBeamArea;
            if (laserBeamArea2.relativeTo == null) {
                var75 = laserBeamArea2.x;
            } else {
                relativeTo2 = laserBeamArea2.relativeTo;
                var75 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
            }
            var laserBeamArea3: tool.Area = this.laserBeamArea;
            if (laserBeamArea3.relativeTo == null) {
                var89 = laserBeamArea3.y;
            } else {
                if (laserBeamArea3.relativeTo.affects[0].length > 0) {
                    relativeTo3 = laserBeamArea3.relativeTo;
                    var89 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - laserBeamArea3.relativeTo.hei * 0.5 + laserBeamArea3.y;
                } else {
                    relativeTo4 = laserBeamArea3.relativeTo;
                    var89 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + laserBeamArea3.y;
                }
            }
            var var126: Float = var89 - laserBeamArea3.heiPx * 0.5;
            var var132: Float = (this.cx + this.xr) * 24.0;
            var var138: Int = this.getGround() * 24;
            fx2.collectorChargeLaserBeam(this, var75, var126, var132, var138, 14477078, 16733440);
        }
        return;
    };
        this.laserBeamSkill.dynOnAttackAnim = function() {
        var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxLibrarian, "fxLaserBeam", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.laserBeamSkill.getCastSpeed());
        this.spr.get_anim().play("atk", null, null);
        this._level.fx.attachToEntity(p, this, null, null);
    };
        this.laserBeamSkill.dynOnExecute = (this_) -> {
        var cdInst: tool.Cooldown.CdInst;
        var o: tool.Team.TeamIterator;
    
        var var93: Float;
        var relativeTo2: Entity;
        var var122: Float;
        var relativeTo3: Entity;

        var var153: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;

        var var212: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;

        var var274: Float;
        var relativeTo8: Entity;
        var var300: Float;
        var relativeTo9: Entity;

        var var327: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;

        var var382: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var440: Float;
        var relativeTo14: Entity;
        var var456: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
    
    
        var var536: Float;
        var relativeTo17: Entity;
        var var566: Float;
        var relativeTo18: Entity;

        var var597: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;

        var var655: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        if (this.fxPentacle != null) {
            this.fxPentacle.kill();
            this.fxPentacle = null;
        }
        this.laserBeamSkill.playReleaseSfx(null, null);
        this.cd._setF(23068672, cast(inf.props.duration, Float) * this.cd.baseFps, false);
        if (ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugArea(this.laserBeamArea, 16711680);
        }
        if (this._team == null) {
            o = null;
        } else {
            var var82: tool.Team = this._team;
            o = var82.opponentsIterator.reset(var82);
        }
        while (o.hasNext()) {
            var o1 = o.next();
            var laserBeamArea2: tool.Area = this.laserBeamArea;
            var var90: Bool;
            if (o1.life <= 0 || o1.destroyed) { var90 = false; } else {
                if (o1.useRectHitbox) {
                    if (laserBeamArea2.isCircle) {
                        if (laserBeamArea2.relativeTo == null) {
                            var93 = laserBeamArea2.x;
                        } else {
                            relativeTo2 = laserBeamArea2.relativeTo;
                            var93 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        var var43: Bool;
                        if (var93 >= (o1.cx + o1.xr) * 24.0 - o1.radius - laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (laserBeamArea2.relativeTo == null) {
                                var122 = laserBeamArea2.x;
                            } else {
                                relativeTo3 = laserBeamArea2.relativeTo;
                                var122 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            var43 = var122 < (o1.cx + o1.xr) * 24.0 + o1.radius + laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var43 = false;
                        }
                        var var46: Bool;
                        if (var43) {
                            if (laserBeamArea2.relativeTo == null) {
                                var153 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = laserBeamArea2.relativeTo;
                                    var153 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo5 = laserBeamArea2.relativeTo;
                                    var153 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            var46 = var153 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var46 = false;
                        }
                        if (var46) {
                            if (laserBeamArea2.relativeTo == null) {
                                var212 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = laserBeamArea2.relativeTo;
                                    var212 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo7 = laserBeamArea2.relativeTo;
                                    var212 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            var90 = var212 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var90 = false;
                        }
                    } else {
                        if (laserBeamArea2.relativeTo == null) {
                            var274 = laserBeamArea2.x;
                        } else {
                            relativeTo8 = laserBeamArea2.relativeTo;
                            var274 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        var var325: Bool;
                        if (var274 >= (o1.cx + o1.xr) * 24.0 - o1.radius - laserBeamArea2.widPx * 0.5) {
                            if (laserBeamArea2.relativeTo == null) {
                                var300 = laserBeamArea2.x;
                            } else {
                                relativeTo9 = laserBeamArea2.relativeTo;
                                var300 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            var325 = var300 < (o1.cx + o1.xr) * 24.0 + o1.radius + laserBeamArea2.widPx * 0.5;
                        } else {
                            var325 = false;
                        }
                        var var380: Bool;
                        if (var325) {
                            if (laserBeamArea2.relativeTo == null) {
                                var327 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = laserBeamArea2.relativeTo;
                                    var327 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo11 = laserBeamArea2.relativeTo;
                                    var327 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            var380 = var327 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - laserBeamArea2.heiPx * 0.5;
                        } else {
                            var380 = false;
                        }
                        if (var380) {
                            if (laserBeamArea2.relativeTo == null) {
                                var382 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = laserBeamArea2.relativeTo;
                                    var382 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo13 = laserBeamArea2.relativeTo;
                                    var382 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            var90 = var382 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + laserBeamArea2.heiPx * 0.5;
                        } else {
                            var90 = false;
                        }
                    }
                } else {
                    if (laserBeamArea2.isCircle) {
                        if (laserBeamArea2.relativeTo == null) {
                            var440 = laserBeamArea2.x;
                        } else {
                            relativeTo14 = laserBeamArea2.relativeTo;
                            var440 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        if (laserBeamArea2.relativeTo == null) {
                            var456 = laserBeamArea2.y;
                        } else {
                            if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = laserBeamArea2.relativeTo;
                                var456 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                            } else {
                                relativeTo16 = laserBeamArea2.relativeTo;
                                var456 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + laserBeamArea2.y;
                            }
                        }
                        var var498 = (o1.cx + o1.xr) * 24.0;
                        var var508 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var90 = (var440 - var498) * (var440 - var498) + (var456 - var508) * (var456 - var508) <= (laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (laserBeamArea2.relativeTo == null) {
                            var536 = laserBeamArea2.x;
                        } else {
                            relativeTo17 = laserBeamArea2.relativeTo;
                            var536 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        var var594: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= var536 - laserBeamArea2.widPx * 0.5 - o1.radius * 0.75) {
                            if (laserBeamArea2.relativeTo == null) {
                                var566 = laserBeamArea2.x;
                            } else {
                                relativeTo18 = laserBeamArea2.relativeTo;
                                var566 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            var594 = (o1.cx + o1.xr) * 24.0 < var566 + laserBeamArea2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var594 = false;
                        }
                        var var652: Bool;
                        if (var594) {
                            if (laserBeamArea2.relativeTo == null) {
                                var597 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = laserBeamArea2.relativeTo;
                                    var597 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo20 = laserBeamArea2.relativeTo;
                                    var597 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            var652 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var597 - laserBeamArea2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var652 = false;
                        }
                        if (var652) {
                            if (laserBeamArea2.relativeTo == null) {
                                var655 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = laserBeamArea2.relativeTo;
                                    var655 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo22 = laserBeamArea2.relativeTo;
                                    var655 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            var90 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var655 + laserBeamArea2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var90 = false;
                        }
                    }
                }
            }
            if (var90) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                ad.addTag(14);
                ad.addTag(7);
                tool.atk.AttackUtils.hit(ad, o1);
                if (ad.isSuccess()) {
                    o1.bumpAwayFrom(this, null, null);
                    o1.setAffectS(8, 0.5);
                }
            }
        }
        var laserBeamSkill2: OldSkill = this.laserBeamSkill;
        var var731: Float = 0.9 + Math.random() * 0.6;
        laserBeamSkill2.coolDownF *= var731;
        this.cancelVelocities();
        return;
    };
        this.laserBeamSkill.dynOnInterrupt = function(_arg: Float) {
        this.baseWeight = 1.0;
        this.isUsingLasers = false;
        this.removeAllAffects(5);
        this.spr.get_anim().stopWithStateAnims();
        this.laserBeamSkill.startCooldown(null);
        var arg0LaserBeamSkill: OldSkill = this.laserBeamSkill;
        arg0LaserBeamSkill.coolDownF *= 4.0;
        if (this.fxPentacle != null) {
            this.fxPentacle.kill();
            this.fxPentacle = null;
        }
    };
        this.laserBeamSkill.startCooldown(null);
        var laserBeamSkill3: OldSkill = this.laserBeamSkill;
        laserBeamSkill3.coolDownF *= 4.0;
    }

    public function getGround(): Int {
        var cy: Int = this.cy;
        while (true) {
            var var3: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            if (!(var3.hasColl(cx2, cy))) {
                break;
            }
            var var8: LevelMap = (this._level == null ? null : this._level.map);
            if (cy >= var8.hei) {
                break;
            }
            cy++;
        }
        var var29: LevelMap = (this._level == null ? null : this._level.map);
        return var29.getGroundY(this.cx, cy) + 1;
    }

    public override function inDetectArea(e: Entity): Bool {
        var var3: Float;
        var var63: Float;
        var var69: Float;
        var var82: Float;
        var var19: Bool;
        var var16: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var115: Bool;
        var var124: Int;
        var var137: Int;
        var var146: Int;
        var var159: Int;
        var var160: Int;
        var var29: Int;
        var var30: Int;
        var var31: Int;
        var var162: LevelMap;
        var var22: LevelMap;
        var var37: Bool;
        var var248: LevelMap;
        var var250: Int;
        var var253: Int;
        var var40: Bool;
        var var41: SpotFlags;
        var var258: Int;
        var var264: LevelMap;
        var var35: LevelMap;
        var var44: Bool;
        var var355: LevelMap;
        var var357: Int;
        var var360: Int;
        var var45: Bool;
        var var365: SpotFlags;
        var var369: Int;
        var var374: Bool;
        var var377: Int;
        var var378: Int;
        var var380: Int;
        var var382: Int;
        var var383: Bool;
        var var384: Int;
        var var385: Int;
        var var386: Int;
        var var387: Int;
        var var389: Int;
        var var393: Int;
        var var49: Int;
        var var50: Int;
        var var394: Bool;
        var var52: Int;
        var var397: LevelMap;
        var wid2: Int;
        var var416: Bool;
        var wid3: Int;
        var var430: LevelMap;
        var var58: Bool;
        var var484: LevelMap;
        var var486: Int;
        var wid4: Int;
        var var489: Int;
        var var60: Bool;
        var var494: SpotFlags;
        var var498: Int;
        var var504: Int;
        var var510: Int;
        var var513: LevelMap;
        var wid5: Int;
        var var535: Bool;
        var wid6: Int;
        var var549: LevelMap;
        var var604: Bool;
        var var606: LevelMap;
        var var608: Int;
        var wid7: Int;
        var var611: Int;
        var var614: Bool;
        var var617: SpotFlags;
        var var621: Int;
        var var627: Int;
        var var631: Int;
        var var632: Int;
        var var633: Int;
        var var634: Int;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
        var var638: Int;
        var var639: Int;
        var var641: Int;
        var var643: Int;
        var var644: Bool;
        var var645: Int;
        var var646: Int;
        var var647: Int;
        var var648: Int;
        var var652: Int;
        var var656: Int;
        var var657: Int;
        var var658: Int;
        var var659: Bool;
        var var662: Int;
        var var666: Int;
        var var672: Int;
        var var676: Int;
        var var682: LevelMap;
        var var703: Bool;
        var viewport2: Viewport;
        var var714: Float;
        var var734: Float;
        if (e == null) {
            var3 = 99999.0;
        } else {
            if (e == null) {
                var63 = 99999.0;
            } else {
                var69 = this.cx + this.xr - (e.cx + e.xr);
                var82 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var63 = var69 * var69 + var82 * var82;
            }
            var3 = Math.sqrt(var63);
        }
        if ((cast 7) >= var3) {
            var tr0_var9: level.LevelMap;
            var tr0_var129: level.LevelMap;
            var tr0_var16: level.LevelMap;
            var tr0_var215: level.LevelMap;
            var tr0_var41: level.LevelTypes.SpotFlags;
            var tr0_var231: level.LevelMap;
            var tr0_var35: level.LevelMap;
            var tr0_var322: level.LevelMap;
            var tr0_var332: level.LevelTypes.SpotFlags;
            var tr0_var354: Int;
            var tr0_var364: level.LevelMap;
            var tr0_var397: level.LevelMap;
            var tr0_var451: level.LevelMap;
            var tr0_var461: level.LevelTypes.SpotFlags;
            var tr0_var480: level.LevelMap;
            var tr0_var516: level.LevelMap;
            var tr0_var573: level.LevelMap;
            var tr0_var584: level.LevelTypes.SpotFlags;
            var tr0_var615: Int;

            var tr0_rtLimit0:Null<Int> = null;
            var tr0_rtOwner0:Entity = this;
            var tr0_var13: Bool;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    tr0_var9 = null;
                } else {
                    tr0_var9 = this._level.map;
                }
                var tr0_eCx: Int = e.cx;
                var tr0_eCy: Int = e.cy;
                tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
            } else {
                tr0_var13 = false;
            }
            if (tr0_var13) {
                var115 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (tr0_rtLimit0 != null) {
                    var tr0_var127: Int = tr0_var95;
                    var tr0_var29: Int = tr0_var106;
                    var tr0_var30: Int = tr0_var115;
                    var tr0_var31: Int = tr0_var126;
                    if ((this : Entity)._level == null) {
                        tr0_var129 = null;
                    } else {
                        tr0_var129 = (this : Entity)._level.map;
                    }
                    var tr0_var37: Bool;
                    if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                        if (true) {
                            if ((this : Entity)._level == null) {
                                tr0_var16 = null;
                            } else {
                                tr0_var16 = (this : Entity)._level.map;
                            }
                            if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                    if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                        var tr0_rtIndex = tr0_var106 - 1;
                                        tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                    } else {
                                        tr0_var37 = true;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = false;
                        }
                    } else {
                        tr0_var37 = true;
                    }
                    var tr0_var40: Bool;
                    if (!tr0_var37) {
                        if ((this : Entity)._level == null) {
                            tr0_var215 = null;
                        } else {
                            tr0_var215 = (this : Entity)._level.map;
                        }
                        var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                        var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                        if (tr0_var220 >= tr0_var215.fastSpots.length) {
                            tr0_var40 = false;
                        } else {
                            tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                            if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                        }
                    } else {
                        tr0_var40 = true;
                    }
                    var tr0_var341: Bool;
                    if (tr0_var40) {
                        if ((this : Entity)._level == null) {
                            tr0_var231 = null;
                        } else {
                            tr0_var231 = (this : Entity)._level.map;
                        }
                        var tr0_var44: Bool;
                        if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                            if (true) {
                                if ((this : Entity)._level == null) {
                                    tr0_var35 = null;
                                } else {
                                    tr0_var35 = (this : Entity)._level.map;
                                }
                                if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                    if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                        if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                            var tr0_rtIndex = tr0_var126 - 1;
                                            tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                        } else {
                                            tr0_var44 = true;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = false;
                            }
                        } else {
                            tr0_var44 = true;
                        }
                        var tr0_var45: Bool;
                        if (!tr0_var44) {
                            if ((this : Entity)._level == null) {
                                tr0_var322 = null;
                            } else {
                                tr0_var322 = (this : Entity)._level.map;
                            }
                            var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                            if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                tr0_var45 = false;
                            } else {
                                tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                            }
                        } else {
                            tr0_var45 = true;
                        }
                        tr0_var341 = !tr0_var45;
                    } else {
                        tr0_var341 = true;
                    }
                    if (tr0_var341) {
                        var115 = false;
                    } else {
                        var tr0_var344: Int = tr0_var126 - tr0_var106;
                        var tr0_var345: Int = tr0_var115 - tr0_var95;
                        var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                        var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                        var tr0_var350: Bool = tr0_var347 > tr0_var349;
                        if (tr0_var350) {
                            tr0_var127 = tr0_var106;
                            tr0_var29 = tr0_var95;
                            tr0_var30 = tr0_var126;
                            tr0_var31 = tr0_var115;
                        }
                        if (tr0_var30 < tr0_var127) {
                            var tr0_var351: Int = tr0_var127;
                            tr0_var127 = tr0_var30;
                            tr0_var30 = tr0_var351;
                            var tr0_var352: Int = tr0_var29;
                            tr0_var29 = tr0_var31;
                            tr0_var31 = tr0_var352;
                        }
                        var tr0_var353: Int = tr0_var30 - tr0_var127;
                        var tr0_var354: Int = tr0_var31 - tr0_var29;
                        var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                        var tr0_var356: Int = Math.floor(tr0_var356T);
                        var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                        var tr0_var49: Int = tr0_var29;
                        var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                        var tr0_var361: Bool = true;
                        if (tr0_var350) {
                            for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var364 = null;
                                } else {
                                    tr0_var364 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var58: Bool;
                                if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                    if (true) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var397 = null;
                                        } else {
                                            tr0_var397 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                            if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                    var tr0_rtIndex = tr0_var362 - 1;
                                                    tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                } else {
                                                    tr0_var58 = true;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = false;
                                    }
                                } else {
                                    tr0_var58 = true;
                                }
                                var tr0_var60: Bool;
                                if (!tr0_var58) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var451 = null;
                                    } else {
                                        tr0_var451 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                    if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                        tr0_var60 = false;
                                    } else {
                                        tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                        if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                    }
                                } else {
                                    tr0_var60 = true;
                                }
                                if (!tr0_var60) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var471: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var471;
                                if (tr0_var471 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        } else {
                            for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var480 = null;
                                } else {
                                    tr0_var480 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var571: Bool;
                                if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                    if (true) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var516 = null;
                                        } else {
                                            tr0_var516 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                            if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                    var tr0_rtIndex = tr0_var49 - 1;
                                                    tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                } else {
                                                    tr0_var571 = true;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = false;
                                    }
                                } else {
                                    tr0_var571 = true;
                                }
                                var tr0_var581: Bool;
                                if (!tr0_var571) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var573 = null;
                                    } else {
                                        tr0_var573 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                    if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                        tr0_var581 = false;
                                    } else {
                                        tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                        if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                    }
                                } else {
                                    tr0_var581 = true;
                                }
                                if (!tr0_var581) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var594: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var594;
                                if (tr0_var594 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        }
                        var115 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = tr0_var95;
                    var tr0_var599: Int = tr0_var106;
                    var tr0_var600: Int = tr0_var115;
                    var tr0_var601: Int = tr0_var126;
                    var tr0_var61: ((Int, Int) -> Bool) = (true ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                        var115 = false;
                    } else {
                        var tr0_var605: Int = tr0_var126 - tr0_var106;
                        var tr0_var606: Int = tr0_var115 - tr0_var95;
                        var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                        var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                        var tr0_var611: Bool = tr0_var608 > tr0_var610;
                        if (tr0_var611) {
                            tr0_var598 = tr0_var106;
                            tr0_var599 = tr0_var95;
                            tr0_var600 = tr0_var126;
                            tr0_var601 = tr0_var115;
                        }
                        if (tr0_var600 < tr0_var598) {
                            var tr0_var612: Int = tr0_var598;
                            tr0_var598 = tr0_var600;
                            tr0_var600 = tr0_var612;
                            var tr0_var613: Int = tr0_var599;
                            tr0_var599 = tr0_var601;
                            tr0_var601 = tr0_var613;
                        }
                        var tr0_var614: Int = tr0_var600 - tr0_var598;
                        var tr0_var615: Int = tr0_var601 - tr0_var599;
                        var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                        var tr0_var619: Int = Math.floor(tr0_var619T);
                        var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                        var tr0_var624: Int = tr0_var599;
                        var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                        var tr0_var626: Bool = true;
                        if (tr0_var611) {
                            for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var624, tr0_var630)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var633: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var633;
                                if (tr0_var633 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
                                }
                            }
                        } else {
                            for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var640, tr0_var624)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var643: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var643;
                                if (tr0_var643 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
                                }
                            }
                        }
                        var115 = tr0_var626;
                    }
                }
            }
        } else {
            var115 = false;
        }
        if (var115) {
            if (this._level == null) {
                var682 = null;
            } else {
                var682 = this._level.map;
            }
            var eCx2: Int = e.cx;
            var eCy2: Int = e.cy;
            var703 = !(var682.hasColl(eCx2, eCy2));
        } else {
            var703 = false;
        }
        if (var703) {
            viewport2 = this._level.viewport;
            var var712: Float = (this.cx + this.xr) * 24.0 - viewport2.x;
            var714 = (var712 < 0.0 ? -var712 : var712);
        } else {
            return false;
        }
        if ((viewport2.wid >> 1) + -50 >= var714) {
            var var732: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport2.y;
            var734 = (var732 < 0.0 ? -var732 : var732);
        } else {
            return false;
        }
        return var734 <= (viewport2.hei >> 1) + -50;
    }

    public function onTargetReached(): Void {
        if (this.aTarget == null) {
            super.setDirDelayed(-this.dir);
        }
    }

    public override function behaviourAi(): Void {
        if (this.delayedVolte != null) {
            return;
        }
        if (this.isUsingLasers) {
            if (this.curLaser > 0) {
                this.laserBeamSkill.prepare(null);
            } else {
                this.baseWeight = 1.0;
                this.isUsingLasers = false;
                super.removeAllAffects(5);
                this.spr.get_anim().stopWithStateAnims();
                this.laserBeamSkill.startCooldown(null);
                var laserBeamSkill3: OldSkill = this.laserBeamSkill;
                laserBeamSkill3.coolDownF *= 4.0;
                if (this.fxPentacle != null) {
                    this.fxPentacle.kill();
                    this.fxPentacle = null;
                }
            }
        } else {
            var var21: Bool;
            if (!this.isUsingLasers && !(this.laserBeamSkill.coolDownF > 0.0) && this.aTarget != null) {
                if (this.aTarget.inSanctuaryRoom(null)) {
                    var var18: Room;
                    if (this._level == null) {
                        var18 = null;
                    } else {
                        var var20: LevelMap = (this._level == null ? null : this._level.map);
                        var18 = var20.getRoomAt(this.cx, this.cy);
                    }
                    var aTarget3: Entity = this.aTarget;
                    var var22: Room;
                    if (aTarget3._level == null) {
                        var22 = null;
                    } else {
                        var var84: LevelMap = (aTarget3._level == null ? null : aTarget3._level.map);
                        var22 = var84.getRoomAt(aTarget3.cx, aTarget3.cy);
                    }
                    var21 = var22 == var18;
                } else {
                    var21 = true;
                }
            } else {
                var21 = false;
            }
            if (var21 && this.aTarget.canBeDetected()) {
                this.isUsingLasers = true;
                this.curLaser = cast(super.getOldSkillInfos("laserBeam").props.count, Int);
                this.spr.get_anim().play("idleLoadAtk", null, null).play("loadAtk", 99999, true);
                this.laserBeamSkill.startCooldown(null);
            }
            if (this.aTarget == null) {
                if (this.flyOverPf == null) {
                    var var108: Int;
                    if (this._level == null) {
                        var108 = -1;
                    } else {
                        var var110: LevelMap = (this._level == null ? null : this._level.map);
                        var cx2: Int = this.cx;
                        var cy2: Int = this.cy;
                        var var118: Int = (cx2 >= 0 && cx2 < var110.wid && cy2 >= 0 && cy2 < var110.hei ? var110.cellToRoom[cx2 + cy2 * var110.wid] : -1);
                        var108 = var118;
                    }
                    var dh: tool.DecisionHelper<Platform> = new tool.DecisionHelper<Platform>((cast this._level.map.getRoomPlatforms(var108, false) : Array<Platform>));
                    dh.score(function(element1) {
                        var var148: Float = Std.int(element1.left + element1.wid * 0.5);
                        var var151: Float = this.cx + this.xr;
                        var var157: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                        var var159: Float = var148 + 0.5;
                        var var162: Float = element1.walkY + 0.5;
                        return -Math.sqrt((var151 - var159) * (var151 - var159) + (var157 - var162) * (var157 - var162));
                    });
                    dh.score(function(element2) return element2.wid);
                    dh.score(function(element3) {
                        var var213: Int = this.cy - element3.walkY;
                        return -((var213 < 0 ? -var213 : var213) + (this.cy >= element3.walkY ? 5 : 0));
                    });
                    this.flyOverPf = dh.getBest();
                }
                if (this.flyOverPf != null) {
                    var dest2: tool.FPoint = this.dest;
                    var var237: Int;
                    if (this.dir == 1) {
                        var flyOverPf2: Platform = this.flyOverPf;
                        var237 = flyOverPf2.left + flyOverPf2.wid - 1;
                    } else {
                        var237 = this.flyOverPf.left;
                    }
                    dest2.x = var237 * 24;
                    dest2.y = (this.flyOverPf.walkY - 2) * 24;
                }
            } else {
                this.flyOverPf = null;
                super.lookAt(this.aTarget);
                var laserBeamSkill4: OldSkill = this.laserBeamSkill;
                var framesToSec2: Float = laserBeamSkill4.framesToSec(laserBeamSkill4.coolDownF);
                var laserBeamSkill2: OldSkill = this.laserBeamSkill;
                var r: Float = framesToSec2 / (laserBeamSkill2.framesToSec(laserBeamSkill2.coolDownMaxF) * 4.0) * 6.28 - 1.57;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var range: Float = (cast(this._infos.props.range, Float) + Math.random() * (Std.random(2) * 2 - 1)) * 24.0;
                var dest3: tool.FPoint = this.dest;
                var aTarget4: Entity = this.aTarget;
                var var289: Float = (aTarget4.cx + aTarget4.xr) * 24.0 + range * Math.cos(r);
                var aTarget2: Entity = this.aTarget;
                var var298: Float = (aTarget2.cy + aTarget2.yr) * 24.0 + range * Math.sin(r);
                dest3.x = var289;
                dest3.y = var298;
            }
            if (this.aTarget != null || this.flyOverPf != null) {
                this.move.gotoPixel(this.dest.x, this.dest.y);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.isUsingLasers) {
            if (this.aTarget == null) {
                this.baseWeight = 1.0;
                this.isUsingLasers = false;
                super.removeAllAffects(5);
                this.spr.get_anim().stopWithStateAnims();
                this.laserBeamSkill.startCooldown(null);
                var laserBeamSkill2: OldSkill;
                laserBeamSkill2 = this.laserBeamSkill;
                laserBeamSkill2.coolDownF *= 4.0;
                if (this.fxPentacle != null) {
                    this.fxPentacle.kill();
                    this.fxPentacle = null;
                }
                return;
            }
            if (!this.cd.fastCheck.exists(23068672)) {
                if (this.affects[8].length <= 0) {
                    if (this.affects[23].length <= 0) {
                        super.lookAt(this.aTarget);
                        var aTarget2: Entity;
                        aTarget2 = this.aTarget;
                        var var58: Float = (aTarget2.spr != null ? aTarget2.spr.x : (aTarget2.cx + aTarget2.xr) * 24.0);
                        var var66: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                        var var73: Float;
                        var73 = (var58 - var66) / 300.0;
                        var aTargetDx: Float;
                        aTargetDx = this.aTarget.dx;
                        this.dx = var73 + aTargetDx;
                        var var79: Int;
                        var79 = this.aTarget.cy + 1;
                        var var84: Float;
                        var84 = cast(super.getOldSkillInfos("laserBeam").props.height, Float) + 1.0;
                        this.dy = ((var79 - var84) * 24.0 + this.hei * 0.5 - (this.cy + this.yr) * 24.0) / 100.0;
                    } else {
                        super.cancelVelocities();
                    }
                } else {
                    super.cancelVelocities();
                }
            } else {
                super.cancelVelocities();
            }
        } else {
            if (this.aTarget != null) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var dist: Float;
                if (aTarget3 == null) {
                    dist = 99999.0;
                } else {
                    var var109: Float;
                    var109 = (this.cx + this.xr) * 24.0;
                    var var117: Float;
                    var117 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var123: Float;
                    var123 = (aTarget3.cx + aTarget3.xr) * 24.0;
                    var var131: Float;
                    var131 = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5;
                    dist = Math.sqrt((var109 - var123) * (var109 - var123) + (var117 - var131) * (var117 - var131));
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var range: Float;
                range = (cast(this._infos.props.range, Float) + 1.0) * 24.0;
                var var168: Float;
                if (range < dist) {
                    var min2: Float;
                    min2 = Math.min((dist - range) / (range * 3.0), 1.0);
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var168 = 1.0 + min2 * cast(this._infos.props.maxSpeed, Float);
                } else {
                    var168 = 1.0;
                }
                super.get_mvFly().speed = var168;
                var mvFly: tool.mv.MvFly;
                mvFly = super.get_mvFly();
                mvFly.speed *= super.getMoveSpeedMul();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.isUsingLasers) {
            var fxLaserBeam2: HSprite = this.fxLaserBeam;
            fxLaserBeam2.posChanged = true;
            var var5: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            fxLaserBeam2.x = var5;
            fxLaserBeam2.posChanged = true;
            var var50: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
            fxLaserBeam2.y = var50;
            var fxLaserBeam3: HSprite = this.fxLaserBeam;
            var alpha2: Float = fxLaserBeam3.alpha;
            var var58: Int = (this.spr.groupName == "laserLoad" ? 1 : 0);
            var fxLaserBeamAlpha: Float = this.fxLaserBeam.alpha;
            fxLaserBeam3.alpha = alpha2 + (var58 - fxLaserBeamAlpha) / 10.0;
            if (this.cd.fastCheck.exists(23068672) && !this.cd._hasSetF(2082471936, 0.03 * this.cd.baseFps, false)) {
                var laserBeamArea2: tool.Area;
                laserBeamArea2 = this.laserBeamArea;
                var var96: Float;
                if (laserBeamArea2.relativeTo == null) {
                    var96 = laserBeamArea2.x;
                } else {
                    var relativeTo2: Entity;
                    relativeTo2 = laserBeamArea2.relativeTo;
                    var96 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                }
                var laserBeamArea3: tool.Area;
                laserBeamArea3 = this.laserBeamArea;
                var var111: Float;
                if (laserBeamArea3.relativeTo == null) {
                    var111 = laserBeamArea3.y;
                } else {
                    if (laserBeamArea3.relativeTo.affects[0].length > 0) {
                        var relativeTo3: Entity;
                        relativeTo3 = laserBeamArea3.relativeTo;
                        var111 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - laserBeamArea3.relativeTo.hei * 0.5 + laserBeamArea3.y;
                    } else {
                        var relativeTo4: Entity;
                        relativeTo4 = laserBeamArea3.relativeTo;
                        var111 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + laserBeamArea3.y;
                    }
                }
                this._level.fx.collectorPreparingLaserBeam(var96, var111 - laserBeamArea3.heiPx * 0.5, 14477078, 16733440, this);
                var laserBeamArea4: tool.Area;
                laserBeamArea4 = this.laserBeamArea;
                var var152: Float;
                if (laserBeamArea4.relativeTo == null) {
                    var152 = laserBeamArea4.x;
                } else {
                    var relativeTo5: Entity;
                    relativeTo5 = laserBeamArea4.relativeTo;
                    var152 = (relativeTo5.cx + relativeTo5.xr) * 24.0 + laserBeamArea4.x * laserBeamArea4.relativeTo.dir;
                }
                var laserBeamArea5: tool.Area;
                laserBeamArea5 = this.laserBeamArea;
                var var168: Float;
                if (laserBeamArea5.relativeTo == null) {
                    var168 = laserBeamArea5.y;
                } else {
                    if (laserBeamArea5.relativeTo.affects[0].length > 0) {
                        var relativeTo6: Entity;
                        relativeTo6 = laserBeamArea5.relativeTo;
                        var168 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - laserBeamArea5.relativeTo.hei * 0.5 + laserBeamArea5.y;
                    } else {
                        var relativeTo7: Entity;
                        relativeTo7 = laserBeamArea5.relativeTo;
                        var168 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + laserBeamArea5.y;
                    }
                }
                this._level.fx.collectorLaserBeam(this, var152, var168 - laserBeamArea5.heiPx * 0.5, (this.cx + this.xr) * 24.0, this.getGround() * 24, 14477078, 16733440);
            }
            var anim: AnimManager = this.spr.get_anim();
            var var37: AnimManager;
            var var247: Bool;
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group != "atk") {
                    var37 = this.spr.get_anim();
                    var247 = !(!var37.destroyed && var37.stack.length > 0 && var37.stack[0].group == "idleLoadAtk");
                } else {
                    var247 = false;
                }
            } else {
                var37 = this.spr.get_anim();
                var247 = !(!var37.destroyed && var37.stack.length > 0 && var37.stack[0].group == "idleLoadAtk");
            }
            var var262: Bool;
            if (var247) {
                var anim2: AnimManager;
                anim2 = this.spr.get_anim();
                var262 = !(!anim2.destroyed && anim2.stack.length > 0 && anim2.stack[0].group == "loadAtk");
            } else {
                var262 = false;
            }
            if (var262) {
                this.spr.get_anim().play("loadAtk", null, null).loop(null);
            }
        } else {
            var fxLaserBeam4: HSprite = this.fxLaserBeam;
            var alpha3: Float = fxLaserBeam4.alpha;
            var var274: Float = 0.0 - this.fxLaserBeam.alpha;
            fxLaserBeam4.alpha = alpha3 + var274 / 10.0;
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (isActive && x == 23) {
            if (this.fxPentacle != null) {
                this.fxPentacle.kill();
                this.fxPentacle = null;
            }
            this.laserBeamSkill.interrupt();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Librarian.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Librarian.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.dest);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("dest");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.FPoint"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Librarian.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.dest = (cast __ctx.getRef(tool.FPoint, tool.FPoint.__clid) : tool.FPoint);
    }
}
