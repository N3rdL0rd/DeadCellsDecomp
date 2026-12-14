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
    public static var __eclids: Array<Int> = [13049, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Librarian);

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

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Librarian {
        var e: en.mob.Librarian = new en.mob.Librarian(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Librarian.atlas");
        var var6: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Librarian0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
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
            this.fxLaserBeam = new HSprite(fxLibrarian, "fxLaserLoad", 0, null);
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
        var announced: Array<Dynamic> = [false];
        this.laserBeamSkill = super.createOldSkill("laserBeam", null);
        this.laserBeamSkill.useMobSkillInfos(inf, 1.0);
        this.laserBeamSkill.dynOnChargeStart = () -> {
        this.fxPentacle = this._level.fx.librarianPentacle(this.sbFx, this);
        this.laserBeamSkill.playChargeSfx(null, null, false, 0.0, null);
        var var14: Array<Dynamic> = announced;
        var14[0] = false;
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
        var var6: Bool = announced[0];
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
            var var35: Array<Dynamic> = announced;
            var35[0] = true;
            this._level.fx.attackAnnounce(this);
        }
        var cd2: tool.Cooldown = this.cd;
        var var47: Float = 0.01 * this.cd.baseFps;
        if (cd2.fastCheck.exists(2080374784)) {
            var19 = true;
        } else {
            var var52: Float = Math.ffloor(var47 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2080374784);
            if (get2 == null || var52 >= get2.frames || !false) {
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
            var var132: Float = this.cx + this.xr;
            var var138: Int = this.getGround() * 24;
            fx2.collectorChargeLaserBeam(this, var75, var126, var132 * 24.0, var138, 14477078, 16733440);
        }
        return;
    };
        this.laserBeamSkill.dynOnAttackAnim = function() {
        var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxLibrarian, "fxLaserBeam", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, this.laserBeamSkill.getCastSpeed());
        this.spr.get_anim().play("atk", null, null);
        this._level.fx.attachToEntity(p, this, null, null);
    };
        this.laserBeamSkill.dynOnExecute = (this_) -> {
        var cdInst: tool.Cooldown.CdInst;
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var93: Float;
        var relativeTo2: Entity;
        var var122: Float;
        var relativeTo3: Entity;
        var var43: Bool;
        var var153: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var46: Bool;
        var var212: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var90: Bool;
        var var274: Float;
        var relativeTo8: Entity;
        var var300: Float;
        var relativeTo9: Entity;
        var var325: Bool;
        var var327: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var380: Bool;
        var var382: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var440: Float;
        var relativeTo14: Entity;
        var var456: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var498: Float;
        var var508: Float;
        var var536: Float;
        var relativeTo17: Entity;
        var var566: Float;
        var relativeTo18: Entity;
        var var594: Bool;
        var var597: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var652: Bool;
        var var655: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        if (this.fxPentacle != null) {
            this.fxPentacle.kill();
            this.fxPentacle = null;
        }
        this.laserBeamSkill.playReleaseSfx(null, null, false, 0.0, null);
        var cd2: tool.Cooldown = this.cd;
        var var63: Float = Math.ffloor(cast(inf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(23068672);
        if (get2 == null || var63 >= get2.frames || !false) {
            if (var63 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var63;
                } else {
                    cdInst = new tool.Cooldown.CdInst(23068672, var63);
                    cd2.fastCheck.set(23068672, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
            o1 = o.next();
            var laserBeamArea2: tool.Area = this.laserBeamArea;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (laserBeamArea2.isCircle) {
                        if (laserBeamArea2.relativeTo == null) {
                            var93 = laserBeamArea2.x;
                        } else {
                            relativeTo2 = laserBeamArea2.relativeTo;
                            var93 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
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
                        var498 = (o1.cx + o1.xr) * 24.0;
                        var508 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var90 = (var440 - var498) * (var440 - var498) + (var456 - var508) * (var456 - var508) <= (laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (laserBeamArea2.relativeTo == null) {
                            var536 = laserBeamArea2.x;
                        } else {
                            relativeTo17 = laserBeamArea2.relativeTo;
                            var536 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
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
            } else {
                var90 = false;
            }
            if (var90) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                ad.addTag(14);
                ad.addTag(7);
                tool.atk.AttackUtils.hit(ad, o1);
                if (ad.isSuccess()) {
                    o1.bumpAwayFrom(this, null, null);
                    o1.setAffectS(8, 0.5, 0.0, null);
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
        var var3: LevelMap;
        var var8: LevelMap;
        var var29: LevelMap;
        var cy: Int = this.cy;
        while (true) {
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            var cx2: Int = this.cx;
            if (!(cx2 < 0 || cx2 >= var3.wid || cy < 0 || cy >= var3.hei || var3.collisions[cx2 + cy * var3.wid] & 1 != 0)) {
                break;
            }
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            if (cy >= var8.hei) {
                break;
            }
            cy++;
        }
        if (this._level == null) {
            var29 = null;
        } else {
            var29 = this._level.map;
        }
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
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var19 = false;
            } else {
                if (this._level == null) {
                    var16 = null;
                } else {
                    var16 = this._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                var19 = eCx < 0 || eCx >= var16.wid || eCy < 0 || eCy >= var16.hei || var16.collisions[eCx + eCy * var16.wid] & 1 != 0;
            }
            if (var19) {
                var115 = super.sightCheckCase(e.cx - 1, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var124 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var137 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var146 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var159 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var160 = var124;
                    var29 = var137;
                    var30 = var146;
                    var31 = var159;
                    if (this._level == null) {
                        var162 = null;
                    } else {
                        var162 = this._level.map;
                    }
                    if (var124 >= 0 && var124 < var162.wid && var137 >= 0 && var137 < var162.hei) {
                        if (var124 < 0 || var124 >= var162.wid || var137 < 0 || var137 >= var162.hei || var162.collisions[var124 + var137 * var162.wid] & 1 != 0 && var162.collisions[var124 + var137 * var162.wid] & 4 == 0) {
                            if (this._level == null) {
                                var22 = null;
                            } else {
                                var22 = this._level.map;
                            }
                            if (var124 >= 0 && var124 < var22.wid && var137 >= 0 && var137 < var22.hei) {
                                if (var22.collisions[var124 + var137 * var22.wid] & 8 != 0) {
                                    if (var124 < 0 || var124 >= var22.wid || var137 + 1 < 0 || var137 + 1 >= var22.hei || var22.collisions[var124 + (var137 + 1) * var22.wid] & 1 != 0) {
                                        var37 = var124 >= 0 && var124 < var22.wid && var137 - 1 >= 0 && var137 - 1 < var22.hei && var22.collisions[var124 + (var137 - 1) * var22.wid] & 512 != 0;
                                    } else {
                                        var37 = true;
                                    }
                                } else {
                                    var37 = false;
                                }
                            } else {
                                var37 = false;
                            }
                        } else {
                            var37 = true;
                        }
                    } else {
                        if (this._level == null) {
                            var22 = null;
                        } else {
                            var22 = this._level.map;
                        }
                        if (var124 >= 0 && var124 < var22.wid && var137 >= 0 && var137 < var22.hei) {
                            if (var22.collisions[var124 + var137 * var22.wid] & 8 != 0) {
                                if (var124 < 0 || var124 >= var22.wid || var137 + 1 < 0 || var137 + 1 >= var22.hei || var22.collisions[var124 + (var137 + 1) * var22.wid] & 1 != 0) {
                                    var37 = var124 >= 0 && var124 < var22.wid && var137 - 1 >= 0 && var137 - 1 < var22.hei && var22.collisions[var124 + (var137 - 1) * var22.wid] & 512 != 0;
                                } else {
                                    var37 = true;
                                }
                            } else {
                                var37 = false;
                            }
                        } else {
                            var37 = false;
                        }
                    }
                    if (!var37) {
                        if (this._level == null) {
                            var248 = null;
                        } else {
                            var248 = this._level.map;
                        }
                        var250 = cast(null, Int);
                        var253 = var124 + var137 * var248.wid;
                        if (var253 >= var248.fastSpots.length) {
                            var40 = false;
                        } else {
                            var41 = var248.fastSpots[var253];
                            if (var41 != null) {
                                if (var250 > 31) {
                                    var258 = var41.high;
                                } else {
                                    var258 = var41.low;
                                }
                                var40 = var258 & 1 << var250 != 0;
                            } else {
                                var40 = false;
                            }
                        }
                    } else {
                        var40 = true;
                    }
                    if (var40) {
                        if (this._level == null) {
                            var264 = null;
                        } else {
                            var264 = this._level.map;
                        }
                        if (var146 >= 0 && var146 < var264.wid && var159 >= 0 && var159 < var264.hei) {
                            if (var146 < 0 || var146 >= var264.wid || var159 < 0 || var159 >= var264.hei || var264.collisions[var146 + var159 * var264.wid] & 1 != 0 && var264.collisions[var146 + var159 * var264.wid] & 4 == 0) {
                                if (this._level == null) {
                                    var35 = null;
                                } else {
                                    var35 = this._level.map;
                                }
                                if (var146 >= 0 && var146 < var35.wid && var159 >= 0 && var159 < var35.hei) {
                                    if (var35.collisions[var146 + var159 * var35.wid] & 8 != 0) {
                                        if (var146 < 0 || var146 >= var35.wid || var159 + 1 < 0 || var159 + 1 >= var35.hei || var35.collisions[var146 + (var159 + 1) * var35.wid] & 1 != 0) {
                                            var44 = var146 >= 0 && var146 < var35.wid && var159 - 1 >= 0 && var159 - 1 < var35.hei && var35.collisions[var146 + (var159 - 1) * var35.wid] & 512 != 0;
                                        } else {
                                            var44 = true;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = true;
                            }
                        } else {
                            if (this._level == null) {
                                var35 = null;
                            } else {
                                var35 = this._level.map;
                            }
                            if (var146 >= 0 && var146 < var35.wid && var159 >= 0 && var159 < var35.hei) {
                                if (var35.collisions[var146 + var159 * var35.wid] & 8 != 0) {
                                    if (var146 < 0 || var146 >= var35.wid || var159 + 1 < 0 || var159 + 1 >= var35.hei || var35.collisions[var146 + (var159 + 1) * var35.wid] & 1 != 0) {
                                        var44 = var146 >= 0 && var146 < var35.wid && var159 - 1 >= 0 && var159 - 1 < var35.hei && var35.collisions[var146 + (var159 - 1) * var35.wid] & 512 != 0;
                                    } else {
                                        var44 = true;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        }
                        if (!var44) {
                            if (this._level == null) {
                                var355 = null;
                            } else {
                                var355 = this._level.map;
                            }
                            var357 = cast(null, Int);
                            var360 = var146 + var159 * var355.wid;
                            if (var360 >= var355.fastSpots.length) {
                                var45 = false;
                            } else {
                                var365 = var355.fastSpots[var360];
                                if (var365 != null) {
                                    if (var357 > 31) {
                                        var369 = var365.high;
                                    } else {
                                        var369 = var365.low;
                                    }
                                    var45 = var369 & 1 << var357 != 0;
                                } else {
                                    var45 = false;
                                }
                            }
                        } else {
                            var45 = true;
                        }
                        var374 = !var45;
                    } else {
                        var374 = true;
                    }
                    if (var374) {
                        var115 = false;
                    } else {
                        var377 = var159 - var137;
                        var378 = var146 - var124;
                        var380 = (var377 < 0 ? -var377 : var377);
                        var382 = (var378 < 0 ? -var378 : var378);
                        var383 = var380 > var382;
                        if (var380 > var382) {
                            var160 = var137;
                            var29 = var124;
                            var30 = var159;
                            var31 = var146;
                        }
                        if (var30 < var160) {
                            var384 = var160;
                            var160 = var30;
                            var30 = var384;
                            var385 = var29;
                            var29 = var31;
                            var31 = var385;
                        }
                        var386 = var30 - var160;
                        var387 = var31 - var29;
                        var389 = Math.floor((var31 - var29 < 0 ? -var387 : var387));
                        var393 = Math.floor(var386 / 2.0);
                        var49 = var29;
                        var50 = (var29 < var31 ? 1 : -1);
                        var394 = true;
                        if (var383) {
                            var52 = var30 + 1;
                            for (var395 in var160...var52) {
                                if (this._level == null) {
                                    var397 = null;
                                } else {
                                    var397 = this._level.map;
                                }
                                if (var49 >= 0 && var49 < var397.wid && var395 >= 0 && var395 < var397.hei) {
                                    if (var49 >= 0 && var49 < var397.wid && var395 >= 0 && var395 < var397.hei) {
                                        wid2 = var397.wid;
                                        var416 = var397.collisions[var49 + var395 * var397.wid] & 1 != 0;
                                    } else {
                                        var416 = true;
                                    }
                                    if (var416) {
                                        wid3 = var397.wid;
                                        if (var397.collisions[var49 + var395 * var397.wid] & 4 == 0) {
                                            if (this._level == null) {
                                                var430 = null;
                                            } else {
                                                var430 = this._level.map;
                                            }
                                            if (var49 >= 0 && var49 < var430.wid && var395 >= 0 && var395 < var430.hei) {
                                                if (var430.collisions[var49 + var395 * var430.wid] & 8 != 0) {
                                                    if (var49 < 0 || var49 >= var430.wid || var395 + 1 < 0 || var395 + 1 >= var430.hei || var430.collisions[var49 + (var395 + 1) * var430.wid] & 1 != 0) {
                                                        var58 = var49 >= 0 && var49 < var430.wid && var395 - 1 >= 0 && var395 - 1 < var430.hei && var430.collisions[var49 + (var395 - 1) * var430.wid] & 512 != 0;
                                                    } else {
                                                        var58 = true;
                                                    }
                                                } else {
                                                    var58 = false;
                                                }
                                            } else {
                                                var58 = false;
                                            }
                                        } else {
                                            var58 = true;
                                        }
                                    } else {
                                        var58 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var430 = null;
                                    } else {
                                        var430 = this._level.map;
                                    }
                                    if (var49 >= 0 && var49 < var430.wid && var395 >= 0 && var395 < var430.hei) {
                                        if (var430.collisions[var49 + var395 * var430.wid] & 8 != 0) {
                                            if (var49 < 0 || var49 >= var430.wid || var395 + 1 < 0 || var395 + 1 >= var430.hei || var430.collisions[var49 + (var395 + 1) * var430.wid] & 1 != 0) {
                                                var58 = var49 >= 0 && var49 < var430.wid && var395 - 1 >= 0 && var395 - 1 < var430.hei && var430.collisions[var49 + (var395 - 1) * var430.wid] & 512 != 0;
                                            } else {
                                                var58 = true;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                }
                                if (!var58) {
                                    if (this._level == null) {
                                        var484 = null;
                                    } else {
                                        var484 = this._level.map;
                                    }
                                    var486 = cast(null, Int);
                                    wid4 = var484.wid;
                                    var489 = var49 + var395 * var484.wid;
                                    if (var489 >= var484.fastSpots.length) {
                                        var60 = false;
                                    } else {
                                        var494 = var484.fastSpots[var489];
                                        if (var494 != null) {
                                            if (var486 > 31) {
                                                var498 = var494.high;
                                            } else {
                                                var498 = var494.low;
                                            }
                                            var60 = var498 & 1 << var486 != 0;
                                        } else {
                                            var60 = false;
                                        }
                                    }
                                } else {
                                    var60 = true;
                                }
                                if (!var60) {
                                    var394 = false;
                                    break;
                                }
                                var504 = var393 - var389;
                                var393 = var504;
                                if (var504 < 0) {
                                    var49 += var50;
                                    var393 += var386;
                                }
                            }
                        } else {
                            var510 = var30 + 1;
                            for (var511 in var160...var510) {
                                if (this._level == null) {
                                    var513 = null;
                                } else {
                                    var513 = this._level.map;
                                }
                                if (var511 >= 0 && var511 < var513.wid && var49 >= 0 && var49 < var513.hei) {
                                    if (var511 >= 0 && var511 < var513.wid && var49 >= 0 && var49 < var513.hei) {
                                        wid5 = var513.wid;
                                        var535 = var513.collisions[var511 + var49 * var513.wid] & 1 != 0;
                                    } else {
                                        var535 = true;
                                    }
                                    if (var535) {
                                        wid6 = var513.wid;
                                        if (var513.collisions[var511 + var49 * var513.wid] & 4 == 0) {
                                            if (this._level == null) {
                                                var549 = null;
                                            } else {
                                                var549 = this._level.map;
                                            }
                                            if (var511 >= 0 && var511 < var549.wid && var49 >= 0 && var49 < var549.hei) {
                                                if (var549.collisions[var511 + var49 * var549.wid] & 8 != 0) {
                                                    if (var511 < 0 || var511 >= var549.wid || var49 + 1 < 0 || var49 + 1 >= var549.hei || var549.collisions[var511 + (var49 + 1) * var549.wid] & 1 != 0) {
                                                        var604 = var511 >= 0 && var511 < var549.wid && var49 - 1 >= 0 && var49 - 1 < var549.hei && var549.collisions[var511 + (var49 - 1) * var549.wid] & 512 != 0;
                                                    } else {
                                                        var604 = true;
                                                    }
                                                } else {
                                                    var604 = false;
                                                }
                                            } else {
                                                var604 = false;
                                            }
                                        } else {
                                            var604 = true;
                                        }
                                    } else {
                                        var604 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var549 = null;
                                    } else {
                                        var549 = this._level.map;
                                    }
                                    if (var511 >= 0 && var511 < var549.wid && var49 >= 0 && var49 < var549.hei) {
                                        if (var549.collisions[var511 + var49 * var549.wid] & 8 != 0) {
                                            if (var511 < 0 || var511 >= var549.wid || var49 + 1 < 0 || var49 + 1 >= var549.hei || var549.collisions[var511 + (var49 + 1) * var549.wid] & 1 != 0) {
                                                var604 = var511 >= 0 && var511 < var549.wid && var49 - 1 >= 0 && var49 - 1 < var549.hei && var549.collisions[var511 + (var49 - 1) * var549.wid] & 512 != 0;
                                            } else {
                                                var604 = true;
                                            }
                                        } else {
                                            var604 = false;
                                        }
                                    } else {
                                        var604 = false;
                                    }
                                }
                                if (!var604) {
                                    if (this._level == null) {
                                        var606 = null;
                                    } else {
                                        var606 = this._level.map;
                                    }
                                    var608 = cast(null, Int);
                                    wid7 = var606.wid;
                                    var611 = var511 + var49 * var606.wid;
                                    if (var611 >= var606.fastSpots.length) {
                                        var614 = false;
                                    } else {
                                        var617 = var606.fastSpots[var611];
                                        if (var617 != null) {
                                            if (var608 > 31) {
                                                var621 = var617.high;
                                            } else {
                                                var621 = var617.low;
                                            }
                                            var614 = var621 & 1 << var608 != 0;
                                        } else {
                                            var614 = false;
                                        }
                                    }
                                } else {
                                    var614 = true;
                                }
                                if (!var614) {
                                    var394 = false;
                                    break;
                                }
                                var627 = var393 - var389;
                                var393 = var627;
                                if (var627 < 0) {
                                    var49 += var50;
                                    var393 += var386;
                                }
                            }
                        }
                        var115 = var394;
                    }
                } else {
                    var631 = var124;
                    var632 = var137;
                    var633 = var146;
                    var634 = var159;
                    isPositionEmptyWithoutOneWay2 = this.isPositionEmptyWithoutOneWay;
                    if (isPositionEmptyWithoutOneWay2(var124, var137) && isPositionEmptyWithoutOneWay2(var146, var159)) {
                        var638 = var159 - var137;
                        var639 = var146 - var124;
                        var641 = (var638 < 0 ? -var638 : var638);
                        var643 = (var639 < 0 ? -var639 : var639);
                        var644 = var641 > var643;
                        if (var641 > var643) {
                            var631 = var137;
                            var632 = var124;
                            var633 = var159;
                            var634 = var146;
                        }
                        if (var633 < var631) {
                            var645 = var631;
                            var631 = var633;
                            var633 = var645;
                            var646 = var632;
                            var632 = var634;
                            var634 = var646;
                        }
                        var647 = var633 - var631;
                        var648 = var634 - var632;
                        var652 = Math.floor((var634 - var632 < 0 ? -var648 : var648));
                        var656 = Math.floor(var647 / 2.0);
                        var657 = var632;
                        var658 = (var632 < var634 ? 1 : -1);
                        var659 = true;
                        if (var644) {
                            var662 = var633 + 1;
                            for (var663 in var631...var662) {
                                if (!isPositionEmptyWithoutOneWay2(var657, var663)) {
                                    var659 = false;
                                    break;
                                }
                                var666 = var656 - var652;
                                var656 = var666;
                                if (var666 < 0) {
                                    var657 += var658;
                                    var656 += var647;
                                }
                            }
                        } else {
                            var672 = var633 + 1;
                            for (var673 in var631...var672) {
                                if (!isPositionEmptyWithoutOneWay2(var673, var657)) {
                                    var659 = false;
                                    break;
                                }
                                var676 = var656 - var652;
                                var656 = var676;
                                if (var676 < 0) {
                                    var657 += var658;
                                    var656 += var647;
                                }
                            }
                        }
                        var115 = var659;
                    } else {
                        var115 = false;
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
            var703 = !(eCx2 < 0 || eCx2 >= var682.wid || eCy2 < 0 || eCy2 >= var682.hei || var682.collisions[eCx2 + eCy2 * var682.wid] & 1 != 0);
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
        var laserBeamSkill3: OldSkill;
        var var18: Room;
        var var20: LevelMap;
        var aTarget3: Entity;
        var var22: Room;
        var var84: LevelMap;
        var var21: Bool;
        var var108: Int;
        var var110: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var118: Int;
        var dh: tool.DecisionHelper;
        var dhElementsCount: Int;
        var var132: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item2: Platform;
        var var148: Float;
        var var151: Float;
        var var157: Float;
        var var159: Float;
        var var162: Float;
        var dhElementsCount2: Int;
        var var181: tool.DecisionHelper.DecisionElement;
        var dhElementsCount3: Int;
        var item3: Platform;
        var var213: Int;
        var var215: tool.DecisionHelper.DecisionElement;
        var dest2: tool.FPoint;
        var flyOverPf2: Platform;
        var var237: Int;
        var laserBeamSkill4: OldSkill;
        var framesToSec2: Float;
        var laserBeamSkill2: OldSkill;
        var r: Float;
        var range: Float;
        var dest3: tool.FPoint;
        var aTarget4: Entity;
        var var289: Float;
        var aTarget2: Entity;
        var var298: Float;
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
                laserBeamSkill3 = this.laserBeamSkill;
                laserBeamSkill3.coolDownF *= 4.0;
                if (this.fxPentacle != null) {
                    this.fxPentacle.kill();
                    this.fxPentacle = null;
                }
            }
        } else {
            if (!this.isUsingLasers && !(0.0 < this.laserBeamSkill.coolDownF) && this.aTarget != null) {
                if (this.aTarget.inSanctuaryRoom(null)) {
                    if (this._level == null) {
                        var18 = null;
                    } else {
                        if (this._level == null) {
                            var20 = null;
                        } else {
                            var20 = this._level.map;
                        }
                        var18 = var20.getRoomAt(this.cx, this.cy);
                    }
                    aTarget3 = this.aTarget;
                    if (aTarget3._level == null) {
                        var22 = null;
                    } else {
                        if (aTarget3._level == null) {
                            var84 = null;
                        } else {
                            var84 = aTarget3._level.map;
                        }
                        var22 = var84.getRoomAt(aTarget3.cx, aTarget3.cy);
                    }
                    var21 = var18 == var22;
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
                    if (this._level == null) {
                        var108 = -1;
                    } else {
                        if (this._level == null) {
                            var110 = null;
                        } else {
                            var110 = this._level.map;
                        }
                        cx2 = this.cx;
                        cy2 = this.cy;
                        if (cx2 >= 0 && cx2 < var110.wid && cy2 >= 0 && cy2 < var110.hei) {
                            var118 = var110.cellToRoom[cx2 + cy2 * var110.wid];
                        } else {
                            var118 = -1;
                        }
                        var108 = var118;
                    }
                    dh = new tool.DecisionHelper((cast this._level.map.getRoomPlatforms(var108, false) : Array<Dynamic>));
                    dhElementsCount = dh.elementsCount;
                    for (var126 in 0...dhElementsCount) {
                        if (!dh.all[var126].out) {
                            var132 = dh.all[var126];
                            score2 = var132.score;
                            item2 = dh.all[var126].item;
                            var148 = Std.int(item2.left + item2.wid * 0.5);
                            var151 = this.cx + this.xr;
                            var157 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                            var159 = var148 + 0.5;
                            var162 = item2.walkY + 0.5;
                            var132.score = score2 + -Math.sqrt((var151 - var159) * (var151 - var159) + (var157 - var162) * (var157 - var162));
                        }
                    }
                    dhElementsCount2 = dh.elementsCount;
                    for (var172 in 0...dhElementsCount2) {
                        if (!dh.all[var172].out) {
                            var181 = dh.all[var172];
                            var181.score += (dh.all[var172].item : Platform).wid;
                        }
                    }
                    dhElementsCount3 = dh.elementsCount;
                    for (var197 in 0...dhElementsCount3) {
                        if (!dh.all[var197].out) {
                            item3 = dh.all[var197].item;
                            var213 = this.cy - item3.walkY;
                            var215 = dh.all[var197];
                            var215.score += -((var213 < 0 ? -var213 : var213) + (this.cy >= item3.walkY ? 5 : 0));
                        }
                    }
                    this.flyOverPf = dh.getBest();
                }
                if (this.flyOverPf != null) {
                    dest2 = this.dest;
                    if (this.dir == 1) {
                        flyOverPf2 = this.flyOverPf;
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
                laserBeamSkill4 = this.laserBeamSkill;
                framesToSec2 = laserBeamSkill4.framesToSec(laserBeamSkill4.coolDownF);
                laserBeamSkill2 = this.laserBeamSkill;
                r = framesToSec2 / (laserBeamSkill2.framesToSec(laserBeamSkill2.coolDownMaxF) * 4.0) * 6.28 - 1.57;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                range = (cast(this._infos.props.range, Float) + Math.random() * (Std.random(2) * 2 - 1)) * 24.0;
                dest3 = this.dest;
                aTarget4 = this.aTarget;
                var289 = (aTarget4.cx + aTarget4.xr) * 24.0 + range * Math.cos(r);
                aTarget2 = this.aTarget;
                var298 = (aTarget2.cy + aTarget2.yr) * 24.0 + range * Math.sin(r);
                dest3.x = var289;
                dest3.y = var298;
            }
            if (this.aTarget != null || this.flyOverPf != null) {
                this.move.gotoPixel(this.dest.x, this.dest.y);
            }
        }
    }

    public override function fixedUpdate(): Void {
        var laserBeamSkill2: OldSkill;
        var aTarget2: Entity;
        var var58: Float;
        var var66: Float;
        var var73: Float;
        var aTargetDx: Float;
        var var79: Int;
        var var84: Float;
        var aTarget3: Entity;
        var dist: Float;
        var var109: Float;
        var var117: Float;
        var var123: Float;
        var var131: Float;
        var range: Float;
        var min2: Float;
        var var168: Float;
        var mvFly: tool.mv.MvFly;
        super.fixedUpdate();
        if (this.isUsingLasers) {
            if (this.aTarget == null) {
                this.baseWeight = 1.0;
                this.isUsingLasers = false;
                super.removeAllAffects(5);
                this.spr.get_anim().stopWithStateAnims();
                this.laserBeamSkill.startCooldown(null);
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
                        aTarget2 = this.aTarget;
                        if (aTarget2.spr != null) {
                            var58 = aTarget2.spr.x;
                        } else {
                            var58 = (aTarget2.cx + aTarget2.xr) * 24.0;
                        }
                        if (this.spr != null) {
                            var66 = this.spr.x;
                        } else {
                            var66 = (this.cx + this.xr) * 24.0;
                        }
                        var73 = (var58 - var66) / 300.0;
                        aTargetDx = this.aTarget.dx;
                        this.dx = var73 + aTargetDx;
                        var79 = this.aTarget.cy + 1;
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
                aTarget3 = this.aTarget;
                if (aTarget3 == null) {
                    dist = 99999.0;
                } else {
                    var109 = (this.cx + this.xr) * 24.0;
                    var117 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var123 = (aTarget3.cx + aTarget3.xr) * 24.0;
                    var131 = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5;
                    dist = Math.sqrt((var109 - var123) * (var109 - var123) + (var117 - var131) * (var117 - var131));
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                range = (cast(this._infos.props.range, Float) + 1.0) * 24.0;
                if (range < dist) {
                    min2 = Math.min((dist - range) / (range * 3.0), 1.0);
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var168 = 1.0 + min2 * cast(this._infos.props.maxSpeed, Float);
                } else {
                    var168 = 1.0;
                }
                super.get_mvFly().speed = var168;
                mvFly = super.get_mvFly();
                mvFly.speed *= super.getMoveSpeedMul();
            }
        }
    }

    public override function postUpdate(): Void {
        var var5: Float;
        var var50: Float;
        var cd2: tool.Cooldown;
        var var70: Float;
        var var15: Bool;
        var var77: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var93: Bool;
        var laserBeamArea2: tool.Area;
        var var96: Float;
        var relativeTo2: Entity;
        var laserBeamArea3: tool.Area;
        var var111: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var laserBeamArea4: tool.Area;
        var var152: Float;
        var relativeTo5: Entity;
        var laserBeamArea5: tool.Area;
        var var168: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var37: AnimManager;
        var var247: Bool;
        var anim2: AnimManager;
        var var262: Bool;
        super.postUpdate();
        if (this.isUsingLasers) {
            var fxLaserBeam2: HSprite = this.fxLaserBeam;
            fxLaserBeam2.posChanged = true;
            if (this.spr != null) {
                var5 = this.spr.x;
            } else {
                var5 = (this.cx + this.xr) * 24.0;
            }
            fxLaserBeam2.x = var5;
            fxLaserBeam2.posChanged = true;
            if (this.spr != null) {
                var50 = this.spr.y;
            } else {
                var50 = (this.cy + this.yr) * 24.0;
            }
            fxLaserBeam2.y = var50;
            var fxLaserBeam3: HSprite = this.fxLaserBeam;
            var alpha2: Float = fxLaserBeam3.alpha;
            var var58: Int = (this.spr.groupName == "laserLoad" ? 1 : 0);
            var fxLaserBeamAlpha: Float = this.fxLaserBeam.alpha;
            fxLaserBeam3.alpha = alpha2 + (var58 - fxLaserBeamAlpha) / 10.0;
            if (this.cd.fastCheck.exists(23068672)) {
                cd2 = this.cd;
                var70 = 0.03 * this.cd.baseFps;
                if (cd2.fastCheck.exists(2082471936)) {
                    var15 = true;
                } else {
                    var77 = Math.ffloor(var70 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(2082471936);
                    if (get2 == null || var77 >= get2.frames || !false) {
                        if (var77 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var77;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(2082471936, var77);
                                cd2.fastCheck.set(2082471936, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var15 = false;
                }
                var93 = !var15;
            } else {
                var93 = false;
            }
            if (var93) {
                laserBeamArea2 = this.laserBeamArea;
                if (laserBeamArea2.relativeTo == null) {
                    var96 = laserBeamArea2.x;
                } else {
                    relativeTo2 = laserBeamArea2.relativeTo;
                    var96 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                }
                laserBeamArea3 = this.laserBeamArea;
                if (laserBeamArea3.relativeTo == null) {
                    var111 = laserBeamArea3.y;
                } else {
                    if (laserBeamArea3.relativeTo.affects[0].length > 0) {
                        relativeTo3 = laserBeamArea3.relativeTo;
                        var111 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - laserBeamArea3.relativeTo.hei * 0.5 + laserBeamArea3.y;
                    } else {
                        relativeTo4 = laserBeamArea3.relativeTo;
                        var111 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + laserBeamArea3.y;
                    }
                }
                this._level.fx.collectorPreparingLaserBeam(var96, var111 - laserBeamArea3.heiPx * 0.5, 14477078, 16733440, this);
                laserBeamArea4 = this.laserBeamArea;
                if (laserBeamArea4.relativeTo == null) {
                    var152 = laserBeamArea4.x;
                } else {
                    relativeTo5 = laserBeamArea4.relativeTo;
                    var152 = (relativeTo5.cx + relativeTo5.xr) * 24.0 + laserBeamArea4.x * laserBeamArea4.relativeTo.dir;
                }
                laserBeamArea5 = this.laserBeamArea;
                if (laserBeamArea5.relativeTo == null) {
                    var168 = laserBeamArea5.y;
                } else {
                    if (laserBeamArea5.relativeTo.affects[0].length > 0) {
                        relativeTo6 = laserBeamArea5.relativeTo;
                        var168 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - laserBeamArea5.relativeTo.hei * 0.5 + laserBeamArea5.y;
                    } else {
                        relativeTo7 = laserBeamArea5.relativeTo;
                        var168 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + laserBeamArea5.y;
                    }
                }
                this._level.fx.collectorLaserBeam(this, var152, var168 - laserBeamArea5.heiPx * 0.5, (this.cx + this.xr) * 24.0, this.getGround() * 24, 14477078, 16733440);
            }
            var anim: AnimManager = this.spr.get_anim();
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
            if (var247) {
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
