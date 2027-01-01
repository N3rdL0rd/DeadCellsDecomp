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
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class Librarian extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Librarian {
        var e: en.mob.Librarian = new en.mob.Librarian(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [13049, 32068, 38538];

    @:s public var dest: tool.FPoint;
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

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Librarian.atlas");
        var dpForeground: Int = Const.DP_FOREGROUND;
        super.initSprite(lib, null, 0.5, 0.5, dpForeground, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Librarian0_n));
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
            var loop: AnimManager = this.fxLaserBeam.get_anim().play("fxLaserLoad", null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = 0.5;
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
        var inf: Data.Mob_skill = super.getOldSkillInfos("laserBeam");
        this.laserBeamArea = new tool.Area(48.0 * inf.radius, 24.0 * cast(inf.props.height, Float));
        this.laserBeamArea.setRelativePos(this, 0.0, (this.laserBeamArea.heiPx + this.hei) * 0.5 + 24.0);
        var announced = false;
        this.laserBeamSkill = super.createOldSkill("laserBeam", null);
        this.laserBeamSkill.useMobSkillInfos(inf, 1.0);
        this.laserBeamSkill.dynOnChargeStart = () -> {
        this.fxPentacle = this._level.fx.librarianPentacle(this.sbFx, this);
        this.laserBeamSkill.playChargeSfx(null, null);
        announced = false;
        var this2: en.mob.Librarian = this;
        this2.curLaser--;
        return;
    };
        this.laserBeamSkill.dynOnCharging = (r) -> {
        var framesToSec: Float;
        var value: Float;
        var relativeTo2: Entity;
        var value2: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var announced2: Bool = announced;
        var flag: Bool;
        if (!announced2) {
            var laserBeamSkill2: OldSkill = this.laserBeamSkill;
            if (laserBeamSkill2.chargeF > 0.0) {
                framesToSec = laserBeamSkill2.framesToSec(laserBeamSkill2.chargeF);
            } else {
                framesToSec = 0.0;
            }
            flag = framesToSec <= Const.value0("MobAttackAnnounce");
        } else {
            flag = false;
        }
        if (flag) {
            announced = true;
            this._level.fx.attackAnnounce(this);
        }
        var cd2: tool.Cooldown = this.cd;
        var value3: Float = 0.01 * this.cd.baseFps;
        var flag2: Bool;
        if (cd2.has("chargeLaserBeam")) {
            flag2 = true;
        } else {
            cd2.setF("chargeLaserBeam", value3, false);
            flag2 = false;
        }
        if (!flag2) {
            var fx2: Fx = this._level.fx;
            var laserBeamArea2: tool.Area = this.laserBeamArea;
            if (laserBeamArea2.relativeTo == null) {
                value = laserBeamArea2.x;
            } else {
                relativeTo2 = laserBeamArea2.relativeTo;
                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
            }
            var laserBeamArea3: tool.Area = this.laserBeamArea;
            if (laserBeamArea3.relativeTo == null) {
                value2 = laserBeamArea3.y;
            } else {
                if (laserBeamArea3.relativeTo.affects[0].length > 0) {
                    relativeTo3 = laserBeamArea3.relativeTo;
                    value2 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - laserBeamArea3.relativeTo.hei * 0.5 + laserBeamArea3.y;
                } else {
                    relativeTo4 = laserBeamArea3.relativeTo;
                    value2 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + laserBeamArea3.y;
                }
            }
            var fy: Float = value2 - laserBeamArea3.heiPx * 0.5;
            var xPx: Float = (this.cx + this.xr) * 24.0;
            var groundPx: Int = this.getGround() * 24;
            fx2.collectorChargeLaserBeam(this, value, fy, xPx, groundPx, 14477078, 16733440);
        }
        return;
    };
        this.laserBeamSkill.dynOnAttackAnim = function() {
        var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxLibrarian, "fxLaserBeam", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.laserBeamSkill.getCastSpeed());
        this.spr.get_anim().play("atk", null, null);
        this._level.fx.attachToEntity(p, this, null, null);
    };
        this.laserBeamSkill.dynOnExecute = (r) -> {
        var o: tool.Team.TeamIterator;

        var value6: Float;
        var relativeTo2: Entity;
        var value7: Float;
        var relativeTo3: Entity;

        var value8: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;

        var value9: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;

        var value10: Float;
        var relativeTo8: Entity;
        var value11: Float;
        var relativeTo9: Entity;

        var value12: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;

        var value13: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var value14: Float;
        var relativeTo14: Entity;
        var value15: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;

        var value16: Float;
        var relativeTo17: Entity;
        var value17: Float;
        var relativeTo18: Entity;

        var value18: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;

        var value19: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        if (this.fxPentacle != null) {
            this.fxPentacle.kill();
            this.fxPentacle = null;
        }
        this.laserBeamSkill.playReleaseSfx(null, null);
        this.cd.setF("laserBeam", cast(inf.props.duration, Float) * this.cd.baseFps, false);
        if (ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugArea(this.laserBeamArea, 16711680);
        }
        if (this._team == null) {
            o = null;
        } else {
            var team: tool.Team = this._team;
            o = team.opponentsIterator.reset(team);
        }
        while (o.hasNext()) {
            var o = o.next();
            var laserBeamArea2: tool.Area = this.laserBeamArea;
            var flag3: Bool;
            if (o.life <= 0 || o.destroyed) { flag3 = false; } else {
                if (o.useRectHitbox) {
                    if (laserBeamArea2.isCircle) {
                        if (laserBeamArea2.relativeTo == null) {
                            value6 = laserBeamArea2.x;
                        } else {
                            relativeTo2 = laserBeamArea2.relativeTo;
                            value6 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value6 >= (o.cx + o.xr) * 24.0 - o.radius - laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (laserBeamArea2.relativeTo == null) {
                                value7 = laserBeamArea2.x;
                            } else {
                                relativeTo3 = laserBeamArea2.relativeTo;
                                value7 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            flag4 = value7 < (o.cx + o.xr) * 24.0 + o.radius + laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            if (laserBeamArea2.relativeTo == null) {
                                value8 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = laserBeamArea2.relativeTo;
                                    value8 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo5 = laserBeamArea2.relativeTo;
                                    value8 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            flag5 = value8 >= (o.cy + o.yr) * 24.0 - o.hei * 0.5 - o.hei * 0.5 - laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            if (laserBeamArea2.relativeTo == null) {
                                value9 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = laserBeamArea2.relativeTo;
                                    value9 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo7 = laserBeamArea2.relativeTo;
                                    value9 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            flag3 = value9 < (o.cy + o.yr) * 24.0 - o.hei * 0.5 + o.hei * 0.5 + laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                    } else {
                        if (laserBeamArea2.relativeTo == null) {
                            value10 = laserBeamArea2.x;
                        } else {
                            relativeTo8 = laserBeamArea2.relativeTo;
                            value10 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if (value10 >= (o.cx + o.xr) * 24.0 - o.radius - laserBeamArea2.widPx * 0.5) {
                            if (laserBeamArea2.relativeTo == null) {
                                value11 = laserBeamArea2.x;
                            } else {
                                relativeTo9 = laserBeamArea2.relativeTo;
                                value11 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            flag6 = value11 < (o.cx + o.xr) * 24.0 + o.radius + laserBeamArea2.widPx * 0.5;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            if (laserBeamArea2.relativeTo == null) {
                                value12 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = laserBeamArea2.relativeTo;
                                    value12 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo11 = laserBeamArea2.relativeTo;
                                    value12 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            flag7 = value12 >= (o.cy + o.yr) * 24.0 - o.hei * 0.5 - o.hei * 0.5 - laserBeamArea2.heiPx * 0.5;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            if (laserBeamArea2.relativeTo == null) {
                                value13 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = laserBeamArea2.relativeTo;
                                    value13 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo13 = laserBeamArea2.relativeTo;
                                    value13 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            flag3 = value13 < (o.cy + o.yr) * 24.0 - o.hei * 0.5 + o.hei * 0.5 + laserBeamArea2.heiPx * 0.5;
                        } else {
                            flag3 = false;
                        }
                    }
                } else {
                    if (laserBeamArea2.isCircle) {
                        if (laserBeamArea2.relativeTo == null) {
                            value14 = laserBeamArea2.x;
                        } else {
                            relativeTo14 = laserBeamArea2.relativeTo;
                            value14 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        if (laserBeamArea2.relativeTo == null) {
                            value15 = laserBeamArea2.y;
                        } else {
                            if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = laserBeamArea2.relativeTo;
                                value15 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                            } else {
                                relativeTo16 = laserBeamArea2.relativeTo;
                                value15 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + laserBeamArea2.y;
                            }
                        }
                        var oX = (o.cx + o.xr) * 24.0;
                        var oCenterY = (o.cy + o.yr) * 24.0 - o.hei * 0.5;
                        flag3 = (value14 - oX) * (value14 - oX) + (value15 - oCenterY) * (value15 - oCenterY) <= (laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 + o.radius) * (laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 + o.radius);
                    } else {
                        if (laserBeamArea2.relativeTo == null) {
                            value16 = laserBeamArea2.x;
                        } else {
                            relativeTo17 = laserBeamArea2.relativeTo;
                            value16 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        var flag8: Bool;
                        if ((o.cx + o.xr) * 24.0 >= value16 - laserBeamArea2.widPx * 0.5 - o.radius * 0.75) {
                            if (laserBeamArea2.relativeTo == null) {
                                value17 = laserBeamArea2.x;
                            } else {
                                relativeTo18 = laserBeamArea2.relativeTo;
                                value17 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            flag8 = (o.cx + o.xr) * 24.0 < value17 + laserBeamArea2.widPx * 0.5 + o.radius * 0.75;
                        } else {
                            flag8 = false;
                        }
                        var flag9: Bool;
                        if (flag8) {
                            if (laserBeamArea2.relativeTo == null) {
                                value18 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = laserBeamArea2.relativeTo;
                                    value18 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo20 = laserBeamArea2.relativeTo;
                                    value18 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            flag9 = (o.cy + o.yr) * 24.0 - o.hei * 0.5 >= value18 - laserBeamArea2.heiPx * 0.5 - o.radius * 0.75;
                        } else {
                            flag9 = false;
                        }
                        if (flag9) {
                            if (laserBeamArea2.relativeTo == null) {
                                value19 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = laserBeamArea2.relativeTo;
                                    value19 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo22 = laserBeamArea2.relativeTo;
                                    value19 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            flag3 = (o.cy + o.yr) * 24.0 - o.hei * 0.5 < value19 + laserBeamArea2.heiPx * 0.5 + o.radius * 0.75;
                        } else {
                            flag3 = false;
                        }
                    }
                }
            }
            if (flag3) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                ad.addTag(14);
                ad.addTag(7);
                tool.atk.AttackUtils.hit(ad, o);
                if (ad.isSuccess()) {
                    o.bumpAwayFrom(this, null, null);
                    o.setAffectS(8, 0.5);
                }
            }
        }
        var laserBeamSkill2: OldSkill = this.laserBeamSkill;
        var rand: Float = 0.9 + Math.random() * 0.6;
        laserBeamSkill2.coolDownF *= rand;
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
            var levelMap: LevelMap = this.getLevelMap();
            var cx2: Int = this.cx;
            if (!(levelMap.hasColl(cx2, cy))) {
                break;
            }
            var levelMap2: LevelMap = this.getLevelMap();
            if (cy >= levelMap2.hei) {
                break;
            }
            cy++;
        }
        var levelMap3: LevelMap = this.getLevelMap();
        return levelMap3.getGroundY(this.cx, cy) + 1;
    }

    public override function inDetectArea(e: Entity): Bool {
        var dist: Float;
        var distSq: Float;
        var dx: Float;
        var centerY: Float;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var levelMap14: LevelMap;
        var viewport: Viewport;
        var absDx: Float;
        var absDy: Float;
        if (e == null) {
            dist = 99999.0;
        } else {
            if (e == null) {
                distSq = 99999.0;
            } else {
                dx = this.cx + this.xr - (e.cx + e.xr);
                centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var tr0_var361_2: Bool;
        if ((cast Const.value1("DetectRange")) >= dist) {

            tr0_var361_2 = this.sightCheck(e, true);
        } else {
            tr0_var361_2 = false;
        }
        var noColl: Bool;
        if (tr0_var361_2) {
            levelMap14 = this.getLevelMap();
            var eCx2: Int = e.cx;
            var eCy2: Int = e.cy;
            noColl = !(levelMap14.hasColl(eCx2, eCy2));
        } else {
            noColl = false;
        }
        if (noColl) {
            viewport = this._level.viewport;
            var dx: Float = (this.cx + this.xr) * 24.0 - viewport.x;
            absDx = (dx < 0.0 ? -dx : dx);
        } else {
            return false;
        }
        if ((viewport.wid >> 1) + -50 >= absDx) {
            var dy: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport.y;
            absDy = (dy < 0.0 ? -dy : dy);
        } else {
            return false;
        }
        return absDy <= (viewport.hei >> 1) + -50;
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
            var flag: Bool;
            if (!this.isUsingLasers && !(this.laserBeamSkill.coolDownF > 0.0) && this.aTarget != null) {
                if (this.aTarget.inSanctuaryRoom(null)) {
                    var roomAt: Room;
                    if (this._level == null) {
                        roomAt = null;
                    } else {
                        var levelMap: LevelMap = this.getLevelMap();
                        roomAt = levelMap.getRoomAt(this.cx, this.cy);
                    }
                    var aTarget3: Entity = this.aTarget;
                    var roomAt2: Room;
                    if (aTarget3._level == null) {
                        roomAt2 = null;
                    } else {
                        var levelMap2: LevelMap = aTarget3.getLevelMap();
                        roomAt2 = levelMap2.getRoomAt(aTarget3.cx, aTarget3.cy);
                    }
                    flag = roomAt2 == roomAt;
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            if (flag && this.aTarget.canBeDetected()) {
                this.isUsingLasers = true;
                this.curLaser = cast(super.getOldSkillInfos("laserBeam").props.count, Int);
                this.spr.get_anim().play("idleLoadAtk", null, null).play("loadAtk", 99999, true);
                this.laserBeamSkill.startCooldown(null);
            }
            if (this.aTarget == null) {
                if (this.flyOverPf == null) {
                    var cellToRoom2: Int;
                    if (this._level == null) {
                        cellToRoom2 = -1;
                    } else {
                        var levelMap3: LevelMap = this.getLevelMap();
                        var cx2: Int = this.cx;
                        var cy2: Int = this.cy;
                        var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei ? levelMap3.cellToRoom[cx2 + cy2 * levelMap3.wid] : -1);
                        cellToRoom2 = cellToRoom;
                    }
                    var dh: tool.DecisionHelper<Platform> = new tool.DecisionHelper<Platform>((cast this._level.map.getRoomPlatforms(cellToRoom2, false) : Array<Platform>));
                    dh.score(function(element1) {
                        var cellIdx: Float = Std.int(element1.left + element1.wid * 0.5);
                        var cellX: Float = this.cx + this.xr;
                        var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                        var value4: Float = cellIdx + 0.5;
                        var value5: Float = element1.walkY + 0.5;
                        return -Math.sqrt((cellX - value4) * (cellX - value4) + (centerY - value5) * (centerY - value5));
                    });
                    dh.score(function(element2) return element2.wid);
                    dh.score(function(element3) {
                        var dy: Int = this.cy - element3.walkY;
                        return -((dy < 0 ? -dy : dy) + (this.cy >= element3.walkY ? 5 : 0));
                    });
                    this.flyOverPf = dh.getBest();
                }
                if (this.flyOverPf != null) {
                    var dest2: tool.FPoint = this.dest;
                    var left: Int;
                    if (this.dir == 1) {
                        var flyOverPf: Platform = this.flyOverPf;
                        left = flyOverPf.left + flyOverPf.wid - 1;
                    } else {
                        left = this.flyOverPf.left;
                    }
                    dest2.x = left * 24;
                    dest2.y = (this.flyOverPf.walkY - 2) * 24;
                }
            } else {
                this.flyOverPf = null;
                super.lookAt(this.aTarget);
                var laserBeamSkill4: OldSkill = this.laserBeamSkill;
                var framesToSec: Float = laserBeamSkill4.framesToSec(laserBeamSkill4.coolDownF);
                var laserBeamSkill2: OldSkill = this.laserBeamSkill;
                var r: Float = framesToSec / (laserBeamSkill2.framesToSec(laserBeamSkill2.coolDownMaxF) * 4.0) * 6.28 - 1.57;
                var range: Float = (cast(this.infos.props.range, Float) + Math.random() * (Std.random(2) * 2 - 1)) * 24.0;
                var dest3: tool.FPoint = this.dest;
                var aTarget4: Entity = this.aTarget;
                var x: Float = (aTarget4.cx + aTarget4.xr) * 24.0 + range * Math.cos(r);
                var aTarget2: Entity = this.aTarget;
                var y: Float = (aTarget2.cy + aTarget2.yr) * 24.0 + range * Math.sin(r);
                dest3.x = x;
                dest3.y = y;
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
                var laserBeamSkill: OldSkill;
                laserBeamSkill = this.laserBeamSkill;
                laserBeamSkill.coolDownF *= 4.0;
                if (this.fxPentacle != null) {
                    this.fxPentacle.kill();
                    this.fxPentacle = null;
                }
                return;
            }
            if (!this.cd.has("laserBeam")) {
                if (this.affects[8].length <= 0) {
                    if (this.affects[23].length <= 0) {
                        super.lookAt(this.aTarget);
                        var aTarget2: Entity = this.aTarget;
                        var value: Float = (aTarget2.spr != null ? aTarget2.spr.x : (aTarget2.cx + aTarget2.xr) * 24.0);
                        var value2: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                        var value3: Float = (value - value2) / 300.0;
                        var aTargetDx: Float = this.aTarget.dx;
                        this.dx = value3 + aTargetDx;
                        var belowATargetCy: Int = this.aTarget.cy + 1;
                        var nextHeight: Float = cast(super.getOldSkillInfos("laserBeam").props.height, Float) + 1.0;
                        this.dy = ((belowATargetCy - nextHeight) * 24.0 + this.hei * 0.5 - (this.cy + this.yr) * 24.0) / 100.0;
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
                var aTarget3: Entity = this.aTarget;
                var dist: Float;
                if (aTarget3 == null) {
                    dist = 99999.0;
                } else {
                    var xPx: Float = (this.cx + this.xr) * 24.0;
                    var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var aTargetX: Float = (aTarget3.cx + aTarget3.xr) * 24.0;
                    var aTargetCenterY: Float = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5;
                    dist = Math.sqrt((xPx - aTargetX) * (xPx - aTargetX) + (centerY - aTargetCenterY) * (centerY - aTargetCenterY));
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var range: Float;
                range = (cast(this._infos.props.range, Float) + 1.0) * 24.0;
                var speed: Float;
                if (range < dist) {
                    var min: Float;
                    min = Math.min((dist - range) / (range * 3.0), 1.0);
                    speed = 1.0 + min * cast(this.infos.props.maxSpeed, Float);
                } else {
                    speed = 1.0;
                }
                super.get_mvFly().speed = speed;
                var mvFly: tool.mv.MvFly = super.get_mvFly();
                mvFly.speed *= super.getMoveSpeedMul();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.isUsingLasers) {
            var fxLaserBeam2: HSprite = this.fxLaserBeam;
            fxLaserBeam2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            fxLaserBeam2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
            var fxLaserBeam3: HSprite = this.fxLaserBeam;
            var alpha2: Float = fxLaserBeam3.alpha;
            var n: Int = (this.spr.groupName == "laserLoad" ? 1 : 0);
            var fxLaserBeamAlpha: Float = this.fxLaserBeam.alpha;
            fxLaserBeam3.alpha = alpha2 + (n - fxLaserBeamAlpha) / 10.0;
            if (this.cd.has("laserBeam") && !this.cd.hasSetS("tickLaser", 0.03, false)) {
                var laserBeamArea2: tool.Area = this.laserBeamArea;
                var value: Float;
                if (laserBeamArea2.relativeTo == null) {
                    value = laserBeamArea2.x;
                } else {
                    var relativeTo2: Entity = laserBeamArea2.relativeTo;
                    value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                }
                var laserBeamArea3: tool.Area = this.laserBeamArea;
                var value2: Float;
                if (laserBeamArea3.relativeTo == null) {
                    value2 = laserBeamArea3.y;
                } else {
                    if (laserBeamArea3.relativeTo.affects[0].length > 0) {
                        var relativeTo3: Entity = laserBeamArea3.relativeTo;
                        value2 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - laserBeamArea3.relativeTo.hei * 0.5 + laserBeamArea3.y;
                    } else {
                        var relativeTo4: Entity = laserBeamArea3.relativeTo;
                        value2 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + laserBeamArea3.y;
                    }
                }
                this._level.fx.collectorPreparingLaserBeam(value, value2 - laserBeamArea3.heiPx * 0.5, 14477078, 16733440, this);
                var laserBeamArea4: tool.Area = this.laserBeamArea;
                var value3: Float;
                if (laserBeamArea4.relativeTo == null) {
                    value3 = laserBeamArea4.x;
                } else {
                    var relativeTo5: Entity = laserBeamArea4.relativeTo;
                    value3 = (relativeTo5.cx + relativeTo5.xr) * 24.0 + laserBeamArea4.x * laserBeamArea4.relativeTo.dir;
                }
                var laserBeamArea5: tool.Area = this.laserBeamArea;
                var value4: Float;
                if (laserBeamArea5.relativeTo == null) {
                    value4 = laserBeamArea5.y;
                } else {
                    if (laserBeamArea5.relativeTo.affects[0].length > 0) {
                        var relativeTo6: Entity = laserBeamArea5.relativeTo;
                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - laserBeamArea5.relativeTo.hei * 0.5 + laserBeamArea5.y;
                    } else {
                        var relativeTo7: Entity = laserBeamArea5.relativeTo;
                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + laserBeamArea5.y;
                    }
                }
                this._level.fx.collectorLaserBeam(this, value3, value4 - laserBeamArea5.heiPx * 0.5, (this.cx + this.xr) * 24.0, this.getGround() * 24, 14477078, 16733440);
            }
            var anim: AnimManager = this.spr.get_anim();
            var anim3: AnimManager;
            var flag: Bool;
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group != "atk") {
                    anim3 = this.spr.get_anim();
                    flag = !(!anim3.destroyed && anim3.stack.length > 0 && anim3.stack[0].group == "idleLoadAtk");
                } else {
                    flag = false;
                }
            } else {
                anim3 = this.spr.get_anim();
                flag = !(!anim3.destroyed && anim3.stack.length > 0 && anim3.stack[0].group == "idleLoadAtk");
            }
            var flag2: Bool;
            if (flag) {
                var anim2: AnimManager = this.spr.get_anim();
                flag2 = !(!anim2.destroyed && anim2.stack.length > 0 && anim2.stack[0].group == "loadAtk");
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.spr.get_anim().play("loadAtk", null, null).loop(null);
            }
        } else {
            var fxLaserBeam4: HSprite = this.fxLaserBeam;
            var alpha3: Float = fxLaserBeam4.alpha;
            var value5: Float = 0.0 - this.fxLaserBeam.alpha;
            fxLaserBeam4.alpha = alpha3 + value5 / 10.0;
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
}
