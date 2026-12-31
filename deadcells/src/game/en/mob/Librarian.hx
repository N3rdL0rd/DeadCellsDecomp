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
        var get2: SpriteLib = Assets.lib.get("atlas/Librarian.atlas");
        var dpForeground: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, dpForeground, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Librarian0_n.png", hxd.res.Image) : hxd.res.Image)));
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("laserBeam");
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
        this.laserBeamSkill.dynOnCharging = (this_) -> {
        var framesToSec: Float;
        var flag: Bool;
        var flag2: Bool;
        var cdInst: tool.Cooldown.ToolCdInst;
        var value: Float;
        var relativeTo2: Entity;
        var value2: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var announced2: Bool = announced;
        if (!announced2) {
            var laserBeamSkill2: OldSkill = this.laserBeamSkill;
            if (laserBeamSkill2.chargeF > 0.0) {
                framesToSec = laserBeamSkill2.framesToSec(laserBeamSkill2.chargeF);
            } else {
                framesToSec = 0.0;
            }
            flag = framesToSec <= 0.32;
        } else {
            flag = false;
        }
        if (flag) {
            announced = true;
            this._level.fx.attackAnnounce(this);
        }
        var cd2: tool.Cooldown = this.cd;
        var value3: Float = 0.01 * this.cd.baseFps;
        if (cd2.fastCheck.exists(2080374784)) {
            flag2 = true;
        } else {
            var frames: Float = Math.ffloor(value3 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(2080374784);
            if (get2 == null || !(frames < get2.frames) || !false) {
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(2080374784, frames);
                        cd2.fastCheck.set(2080374784, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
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
            var value4: Float = value2 - laserBeamArea3.heiPx * 0.5;
            var value5: Float = (this.cx + this.xr) * 24.0;
            var n: Int = this.getGround() * 24;
            fx2.collectorChargeLaserBeam(this, value, value4, value5, n, 14477078, 16733440);
        }
        return;
    };
        this.laserBeamSkill.dynOnAttackAnim = function() {
        var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxLibrarian, "fxLaserBeam", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.laserBeamSkill.getCastSpeed());
        this.spr.get_anim().play("atk", null, null);
        this._level.fx.attachToEntity(p, this, null, null);
    };
        this.laserBeamSkill.dynOnExecute = (this_) -> {
        var cdInst: tool.Cooldown.ToolCdInst;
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
        this.cd._setF(23068672, cast(inf.props.duration, Float) * this.cd.baseFps, false);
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
            var o1 = o.next();
            var laserBeamArea2: tool.Area = this.laserBeamArea;
            var flag3: Bool;
            if (o1.life <= 0 || o1.destroyed) { flag3 = false; } else {
                if (o1.useRectHitbox) {
                    if (laserBeamArea2.isCircle) {
                        if (laserBeamArea2.relativeTo == null) {
                            value6 = laserBeamArea2.x;
                        } else {
                            relativeTo2 = laserBeamArea2.relativeTo;
                            value6 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value6 >= (o1.cx + o1.xr) * 24.0 - o1.radius - laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (laserBeamArea2.relativeTo == null) {
                                value7 = laserBeamArea2.x;
                            } else {
                                relativeTo3 = laserBeamArea2.relativeTo;
                                value7 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            flag4 = value7 < (o1.cx + o1.xr) * 24.0 + o1.radius + laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                            flag5 = value8 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                            flag3 = value9 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                        if (value10 >= (o1.cx + o1.xr) * 24.0 - o1.radius - laserBeamArea2.widPx * 0.5) {
                            if (laserBeamArea2.relativeTo == null) {
                                value11 = laserBeamArea2.x;
                            } else {
                                relativeTo9 = laserBeamArea2.relativeTo;
                                value11 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            flag6 = value11 < (o1.cx + o1.xr) * 24.0 + o1.radius + laserBeamArea2.widPx * 0.5;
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
                            flag7 = value12 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - laserBeamArea2.heiPx * 0.5;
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
                            flag3 = value13 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + laserBeamArea2.heiPx * 0.5;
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
                        var value20 = (o1.cx + o1.xr) * 24.0;
                        var value21 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        flag3 = (value14 - value20) * (value14 - value20) + (value15 - value21) * (value15 - value21) <= (laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (laserBeamArea2.relativeTo == null) {
                            value16 = laserBeamArea2.x;
                        } else {
                            relativeTo17 = laserBeamArea2.relativeTo;
                            value16 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        var flag8: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= value16 - laserBeamArea2.widPx * 0.5 - o1.radius * 0.75) {
                            if (laserBeamArea2.relativeTo == null) {
                                value17 = laserBeamArea2.x;
                            } else {
                                relativeTo18 = laserBeamArea2.relativeTo;
                                value17 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            flag8 = (o1.cx + o1.xr) * 24.0 < value17 + laserBeamArea2.widPx * 0.5 + o1.radius * 0.75;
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
                            flag9 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value18 - laserBeamArea2.heiPx * 0.5 - o1.radius * 0.75;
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
                            flag3 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value19 + laserBeamArea2.heiPx * 0.5 + o1.radius * 0.75;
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
                tool.atk.AttackUtils.hit(ad, o1);
                if (ad.isSuccess()) {
                    o1.bumpAwayFrom(this, null, null);
                    o1.setAffectS(8, 0.5);
                }
            }
        }
        var laserBeamSkill2: OldSkill = this.laserBeamSkill;
        var value22: Float = 0.9 + Math.random() * 0.6;
        laserBeamSkill2.coolDownF *= value22;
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
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            if (!(levelMap.hasColl(cx2, cy))) {
                break;
            }
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            if (cy >= levelMap2.hei) {
                break;
            }
            cy++;
        }
        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
        return levelMap3.getGroundY(this.cx, cy) + 1;
    }

    public override function inDetectArea(e: Entity): Bool {
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var flag: Bool;
        var levelMap: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var tr0_var361_2: Bool;
        var n: Int;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var n5: Int;
        var n6: Int;
        var n7: Int;
        var n8: Int;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag2: Bool;
        var levelMap4: LevelMap;
        var n9: Int;
        var n10: Int;
        var flag3: Bool;
        var spotFlags: SpotFlags;
        var n11: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag4: Bool;
        var levelMap7: LevelMap;
        var n12: Int;
        var n13: Int;
        var flag5: Bool;
        var spotFlags2: SpotFlags;
        var n14: Int;
        var flag6: Bool;
        var n15: Int;
        var n16: Int;
        var n17: Int;
        var n18: Int;
        var flag7: Bool;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var n22: Int;
        var n23: Int;
        var n24: Int;
        var n25: Int;
        var n26: Int;
        var flag8: Bool;
        var n27: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag9: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var flag10: Bool;
        var levelMap10: LevelMap;
        var n28: Int;
        var wid4: Int;
        var n29: Int;
        var flag11: Bool;
        var spotFlags3: SpotFlags;
        var n30: Int;
        var n31: Int;
        var n32: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag12: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var flag13: Bool;
        var levelMap13: LevelMap;
        var n33: Int;
        var wid7: Int;
        var n34: Int;
        var flag14: Bool;
        var spotFlags4: SpotFlags;
        var n35: Int;
        var n36: Int;
        var n37: Int;
        var n38: Int;
        var n39: Int;
        var n40: Int;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var n41: Int;
        var n42: Int;
        var n43: Int;
        var n44: Int;
        var flag15: Bool;
        var n45: Int;
        var n46: Int;
        var n47: Int;
        var n48: Int;
        var n49: Int;
        var n50: Int;
        var n51: Int;
        var n52: Int;
        var flag16: Bool;
        var n53: Int;
        var n54: Int;
        var n55: Int;
        var n56: Int;
        var levelMap14: LevelMap;
        var flag17: Bool;
        var viewport: Viewport;
        var value5: Float;
        var value6: Float;
        if (e == null) {
            value = 99999.0;
        } else {
            if (e == null) {
                value2 = 99999.0;
            } else {
                value3 = this.cx + this.xr - (e.cx + e.xr);
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        if ((cast 7) >= value) {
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
                tr0_var361_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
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
                        tr0_var361_2 = false;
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
                        tr0_var361_2 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = tr0_var95;
                    var tr0_var599: Int = tr0_var106;
                    var tr0_var600: Int = tr0_var115;
                    var tr0_var601: Int = tr0_var126;
                    var tr0_var61: ((Int, Int) -> Bool) = (true ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                        tr0_var361_2 = false;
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
                        tr0_var361_2 = tr0_var626;
                    }
                }
            }
        } else {
            tr0_var361_2 = false;
        }
        if (tr0_var361_2) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
            var eCx2: Int = e.cx;
            var eCy2: Int = e.cy;
            flag17 = !(levelMap14.hasColl(eCx2, eCy2));
        } else {
            flag17 = false;
        }
        if (flag17) {
            viewport = this._level.viewport;
            var value7: Float = (this.cx + this.xr) * 24.0 - viewport.x;
            value5 = (value7 < 0.0 ? -value7 : value7);
        } else {
            return false;
        }
        if ((viewport.wid >> 1) + -50 >= value5) {
            var value8: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport.y;
            value6 = (value8 < 0.0 ? -value8 : value8);
        } else {
            return false;
        }
        return value6 <= (viewport.hei >> 1) + -50;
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
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        roomAt = levelMap.getRoomAt(this.cx, this.cy);
                    }
                    var aTarget3: Entity = this.aTarget;
                    var roomAt2: Room;
                    if (aTarget3._level == null) {
                        roomAt2 = null;
                    } else {
                        var levelMap2: LevelMap = (aTarget3._level == null ? null : aTarget3._level.map);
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
                    var n: Int;
                    if (this._level == null) {
                        n = -1;
                    } else {
                        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                        var cx2: Int = this.cx;
                        var cy2: Int = this.cy;
                        var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei ? levelMap3.cellToRoom[cx2 + cy2 * levelMap3.wid] : -1);
                        n = cellToRoom;
                    }
                    var dh: tool.DecisionHelper<Platform> = new tool.DecisionHelper<Platform>((cast this._level.map.getRoomPlatforms(n, false) : Array<Platform>));
                    dh.score(function(element1) {
                        var value: Float = Std.int(element1.left + element1.wid * 0.5);
                        var value2: Float = this.cx + this.xr;
                        var value3: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                        var value4: Float = value + 0.5;
                        var value5: Float = element1.walkY + 0.5;
                        return -Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5));
                    });
                    dh.score(function(element2) return element2.wid);
                    dh.score(function(element3) {
                        var n2: Int = this.cy - element3.walkY;
                        return -((n2 < 0 ? -n2 : n2) + (this.cy >= element3.walkY ? 5 : 0));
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
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var range: Float = (cast(this._infos.props.range, Float) + Math.random() * (Std.random(2) * 2 - 1)) * 24.0;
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
            if (!this.cd.fastCheck.exists(23068672)) {
                if (this.affects[8].length <= 0) {
                    if (this.affects[23].length <= 0) {
                        super.lookAt(this.aTarget);
                        var aTarget2: Entity;
                        aTarget2 = this.aTarget;
                        var value: Float = (aTarget2.spr != null ? aTarget2.spr.x : (aTarget2.cx + aTarget2.xr) * 24.0);
                        var value2: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                        var value3: Float;
                        value3 = (value - value2) / 300.0;
                        var aTargetDx: Float;
                        aTargetDx = this.aTarget.dx;
                        this.dx = value3 + aTargetDx;
                        var n: Int;
                        n = this.aTarget.cy + 1;
                        var value4: Float;
                        value4 = cast(super.getOldSkillInfos("laserBeam").props.height, Float) + 1.0;
                        this.dy = ((n - value4) * 24.0 + this.hei * 0.5 - (this.cy + this.yr) * 24.0) / 100.0;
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
                    var value5: Float;
                    value5 = (this.cx + this.xr) * 24.0;
                    var value6: Float;
                    value6 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value7: Float;
                    value7 = (aTarget3.cx + aTarget3.xr) * 24.0;
                    var value8: Float;
                    value8 = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5;
                    dist = Math.sqrt((value5 - value7) * (value5 - value7) + (value6 - value8) * (value6 - value8));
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
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    speed = 1.0 + min * cast(this._infos.props.maxSpeed, Float);
                } else {
                    speed = 1.0;
                }
                super.get_mvFly().speed = speed;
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
            fxLaserBeam2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            fxLaserBeam2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
            var fxLaserBeam3: HSprite = this.fxLaserBeam;
            var alpha2: Float = fxLaserBeam3.alpha;
            var n: Int = (this.spr.groupName == "laserLoad" ? 1 : 0);
            var fxLaserBeamAlpha: Float = this.fxLaserBeam.alpha;
            fxLaserBeam3.alpha = alpha2 + (n - fxLaserBeamAlpha) / 10.0;
            if (this.cd.fastCheck.exists(23068672) && !this.cd._hasSetF(2082471936, 0.03 * this.cd.baseFps, false)) {
                var laserBeamArea2: tool.Area;
                laserBeamArea2 = this.laserBeamArea;
                var value: Float;
                if (laserBeamArea2.relativeTo == null) {
                    value = laserBeamArea2.x;
                } else {
                    var relativeTo2: Entity;
                    relativeTo2 = laserBeamArea2.relativeTo;
                    value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                }
                var laserBeamArea3: tool.Area;
                laserBeamArea3 = this.laserBeamArea;
                var value2: Float;
                if (laserBeamArea3.relativeTo == null) {
                    value2 = laserBeamArea3.y;
                } else {
                    if (laserBeamArea3.relativeTo.affects[0].length > 0) {
                        var relativeTo3: Entity;
                        relativeTo3 = laserBeamArea3.relativeTo;
                        value2 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - laserBeamArea3.relativeTo.hei * 0.5 + laserBeamArea3.y;
                    } else {
                        var relativeTo4: Entity;
                        relativeTo4 = laserBeamArea3.relativeTo;
                        value2 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + laserBeamArea3.y;
                    }
                }
                this._level.fx.collectorPreparingLaserBeam(value, value2 - laserBeamArea3.heiPx * 0.5, 14477078, 16733440, this);
                var laserBeamArea4: tool.Area;
                laserBeamArea4 = this.laserBeamArea;
                var value3: Float;
                if (laserBeamArea4.relativeTo == null) {
                    value3 = laserBeamArea4.x;
                } else {
                    var relativeTo5: Entity;
                    relativeTo5 = laserBeamArea4.relativeTo;
                    value3 = (relativeTo5.cx + relativeTo5.xr) * 24.0 + laserBeamArea4.x * laserBeamArea4.relativeTo.dir;
                }
                var laserBeamArea5: tool.Area;
                laserBeamArea5 = this.laserBeamArea;
                var value4: Float;
                if (laserBeamArea5.relativeTo == null) {
                    value4 = laserBeamArea5.y;
                } else {
                    if (laserBeamArea5.relativeTo.affects[0].length > 0) {
                        var relativeTo6: Entity;
                        relativeTo6 = laserBeamArea5.relativeTo;
                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - laserBeamArea5.relativeTo.hei * 0.5 + laserBeamArea5.y;
                    } else {
                        var relativeTo7: Entity;
                        relativeTo7 = laserBeamArea5.relativeTo;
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
                var anim2: AnimManager;
                anim2 = this.spr.get_anim();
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
