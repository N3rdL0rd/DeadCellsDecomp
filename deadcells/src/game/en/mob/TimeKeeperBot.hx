// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import ui.LifeBar;

enum __ClosureCtx_14269 {
    Ctx(arg0: Array<Float>, arg1: en.mob.TimeKeeperBot);
}

class TimeKeeperBot extends en.Mob {
    public static var __eclids: Array<Int> = [62306, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.TimeKeeperBot);

    public var prevSprX: Float;
    public var dash: OldSkill;
    public var dashInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var isDashing: Bool;
    public var dashCount: Int;
    public var dashArea: tool.Area;
    public var smokebomb: OldSkill;
    public var smokebombInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var smokebombDest: tool.CPoint;
    public var wasStunned: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.dashCount = 0;
        this.prevSprX = 0.0;
        super(lvl, x, y, "TimeKeeperBot", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.hide(cast(this._infos.props.delay, Float));
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.TimeKeeperBot {
        var e: en.mob.TimeKeeperBot = new en.mob.TimeKeeperBot(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        super.setAffectResist(90, 1.0);
        super.setAffectResist(89, 1.0);
        if (super.get_pf() != null) {
            super.setPosCase(this.getPFDestX(super.get_pf()), this.cy, null, null);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/TimeKeeperBot.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/TimeKeeperBot0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0, true, null);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var distance: Array<Float> = [0.0];
        this.dashInf = super.getOldSkillInfos("dash");
        this.dashArea = new tool.Area(this.radius * 4.0, this.hei);
        this.dashArea.setRelativePos(this, this.radius * 2.0, 0.0);
        this.dash = super.createOldSkill("dash", null);
        this.dash.setTimers(this.dashInf.charge, this.dashInf.coolDown, null);
        this.dash.useSoundsFromMob(this.dashInf);
        this.dash.hitFrame = this.dashInf.hitFrame;
        this.dash.dynOnChargeStart = (__anon_28849).bind(__ClosureCtx_14269.Ctx(distance, this));
        this.dash.dynOnCharging = (this_) -> {
        var lMap2: LevelMap;
        var var51: Int;
        var walkY2: Int;
        var var16: Bool;
        var lMap3: LevelMap;
        var var72: Int;
        var walkY3: Int;
        var fx2: Fx = this._level.fx;
        var var25: Float = this.cx + this.xr;
        var var38: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var var40: Float = distance[0];
        if (this.get_pf() != null) {
            var pf: Platform = this.get_pf();
            var dir2: Int = this.dir;
            if (dir2 == -1) {
                lMap2 = pf.lMap;
                var51 = pf.left - 1;
                walkY2 = pf.walkY;
                var16 = var51 < 0 || var51 >= lMap2.wid || walkY2 < 0 || walkY2 >= lMap2.hei || lMap2.collisions[var51 + walkY2 * lMap2.wid] & 1 != 0;
            } else {
                lMap3 = pf.lMap;
                var72 = pf.left + pf.wid - 1 + 1;
                walkY3 = pf.walkY;
                var16 = var72 < 0 || var72 >= lMap3.wid || walkY3 < 0 || walkY3 >= lMap3.hei || lMap3.collisions[var72 + walkY3 * lMap3.wid] & 1 != 0;
            }
        } else {
            var16 = false;
        }
        fx2.timeKeeperDash(var25 * 24.0, var38, (var40 + (var16 ? 3 : 0)) * 24.0, this.dir, this_, 15637265);
        return;
    };
        this.dash.dynOnChargeComplete = () -> this.dash.playReleaseSfx(null, null, false, 0.0, null);
        this.dash.dynOnExecute = (__anon_28852).bind(__ClosureCtx_14269.Ctx(distance, this), _);
        this.dash.dynOnInterrupt = (_arg) -> this.endDash(true);
        this.smokebombInf = super.getOldSkillInfos("smokeBomb");
        this.smokebomb = super.createOldSkill("smokeBomb", null);
        this.smokebomb.setTimers(this.smokebombInf.charge, this.smokebombInf.coolDown, null);
        this.smokebomb.useSoundsFromMob(this.smokebombInf);
        this.smokebomb.dynOnChargeStart = function() {
        var var1: String = (this.wasStunned ? "riseVanish" : "slashStartVanish");
        var play2: AnimManager = this.spr.get_anim().play(var1, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.8;
        }
        play2.stopOnLastFrame();
    };
        this.smokebomb.dynOnExecute = function(_arg: Float) {
        this._level.fx.smokeBombOpaque((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 96.0, 15132390, null);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_tkb_smoke.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.hide(this.revealDurationS);
        en.loot.Ammo.dropFromEntity(this, null, null);
        this.setPosCase(this.smokebombDest.cx, this.smokebombDest.cy, null, null);
    };
    }

    public function prepareSmokebomb(): Void {
        var x: Int;
        var map2: LevelMap;
        var pf: Platform;
        var item2: Platform;
        var var31: Bool;
        var var86: tool.DecisionHelper.DecisionElement;
        var var118: Float;
        var var121: tool.DecisionHelper.DecisionElement;
        var item3: Platform;
        var var146: tool.DecisionHelper.DecisionElement;
        var var168: tool.DecisionHelper.DecisionElement;
        var var195: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var var210: Float;
        var var230: tool.DecisionHelper.DecisionElement;
        var smokebombDest2: tool.CPoint;
        var radius: Int = Std.int(this.smokebombInf.radius);
        var pfs: Array<Platform> = ([] : Array<Platform>);
        var var40: Int = this.cy + radius;
        for (y in this.cy - radius...var40) {
            x = Std.int(this.cx - radius / 2.0);
            while (true) {
                if (!(x < this.cx + radius / 2.0)) {
                    break;
                }
                map2 = this._level.map;
                pf = map2.platformGrid[x + y * map2.wid];
                if (pf != null) {
                    pfs.push(pf);
                    x += pf.wid;
                } else {
                    x++;
                }
            }
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pfs : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var12 in 0...dhElementsCount) {
            if (!dh.all[var12].out) {
                item2 = dh.all[var12].item;
                var31 = item2.wid <= 6 || item2.wid > 20;
            } else {
                var31 = false;
            }
            if (var31) {
                dh.all[var12].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var77 in 0...dhElementsCount2) {
            if (!dh.all[var77].out) {
                var86 = dh.all[var77];
                var86.score += (!(dh.all[var77].item : Platform).hasRoomType("Combat") ? -40.0 : 0.0);
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var101 in 0...dhElementsCount3) {
            if (!dh.all[var101].out) {
                var118 = this.cy - (dh.all[var101].item : Platform).walkY;
                var121 = dh.all[var101];
                var121.score += (var118 < 0.0 ? -var118 : var118);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var130 in 0...dhElementsCount4) {
            if (!dh.all[var130].out) {
                item3 = dh.all[var130].item;
                var146 = dh.all[var130];
                var146.score += (this.aTarget != null && this.aTarget.get_pf() != null && item3.walkY == this.aTarget.get_pf().walkY ? -20.0 : 0.0);
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var159 in 0...dhElementsCount5) {
            if (!dh.all[var159].out) {
                var168 = dh.all[var159];
                var168.score += (dh.all[var159].item : Platform).wid - 10;
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var186 in 0...dhElementsCount6) {
            if (!dh.all[var186].out) {
                var195 = dh.all[var186];
                score2 = var195.score;
                if (this.aTarget != null) {
                    var210 = ((dh.all[var186].item : Platform).walkY < this.aTarget.cy ? 5.0 : 0.0);
                } else {
                    var210 = 0.0;
                }
                var195.score = score2 + var210;
            }
        }
        var dhElementsCount7: Int = dh.elementsCount;
        for (var214 in 0...dhElementsCount7) {
            if (!dh.all[var214].out) {
                dh.all[var214].item;
                var230 = dh.all[var214];
                var230.score += Std.random(4);
            }
        }
        var best: Platform = dh.getBest();
        if (best != null) {
            if (this.smokebombDest == null) {
                this.smokebombDest = new tool.CPoint(this.getPFDestX(best), best.walkY);
            } else {
                smokebombDest2 = this.smokebombDest;
                smokebombDest2.cx = this.getPFDestX(best);
                smokebombDest2.cy = best.walkY;
            }
            this.smokebomb.prepare(null);
        }
    }

    public function getPFDestX(pf: Platform): Int {
        var var66: Int;
        var pfLMap: LevelMap = pf.lMap;
        var var14: Int = pf.left - 1;
        var pfWalkY: Int = pf.walkY;
        if (var14 < 0 || var14 >= pfLMap.wid || pfWalkY < 0 || pfWalkY >= pfLMap.hei || pfLMap.collisions[var14 + pfWalkY * pfLMap.wid] & 1 != 0) {
            return pf.left + 1;
        }
        var pfLMap2: LevelMap = pf.lMap;
        var var36: Int = pf.left + pf.wid - 1 + 1;
        var pfWalkY2: Int = pf.walkY;
        if (var36 < 0 || var36 >= pfLMap2.wid || pfWalkY2 < 0 || pfWalkY2 >= pfLMap2.hei || pfLMap2.collisions[var36 + pfWalkY2 * pfLMap2.wid] & 1 != 0) {
            return pf.left + pf.wid - 1 - 1;
        }
        var randomDir: Int = 2 * Std.random(2) - 1;
        if (randomDir == -1) {
            var66 = pf.left;
        } else {
            var66 = pf.left + pf.wid - 1;
        }
        return var66 - randomDir;
    }

    public function onDashing(): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var14: Float;
        var relativeTo2: Entity;
        var var79: Float;
        var relativeTo3: Entity;
        var var19: Bool;
        var var110: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var23: Bool;
        var var167: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var49: Bool;
        var var229: Float;
        var relativeTo8: Entity;
        var var255: Float;
        var relativeTo9: Entity;
        var var280: Bool;
        var var282: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var335: Bool;
        var var337: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var13: Float;
        var relativeTo14: Entity;
        var var410: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var452: Float;
        var var462: Float;
        var var490: Float;
        var relativeTo17: Entity;
        var var520: Float;
        var relativeTo18: Entity;
        var var548: Bool;
        var var551: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var606: Bool;
        var var609: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var674: Float;
        var var682: Float;
        var var693: Bool;
        var var696: Float;
        var var704: Float;
        var e1Cd: tool.Cooldown;
        var var720: Int;
        var var728: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var atk: tool.atk.AttackData;
        if (!this.isDashing) {
            return;
        }
        if (this._team == null) {
            e = null;
        } else {
            var var43: tool.Team = this._team;
            e = var43.opponentsIterator.reset(var43);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.isDodgingWithoutParry()) {
                continue;
            }
            var dashArea2: tool.Area = this.dashArea;
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.useRectHitbox) {
                    if (dashArea2.isCircle) {
                        if (dashArea2.relativeTo == null) {
                            var14 = dashArea2.x;
                        } else {
                            relativeTo2 = dashArea2.relativeTo;
                            var14 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + dashArea2.x * dashArea2.relativeTo.dir;
                        }
                        if (var14 >= (e1.cx + e1.xr) * 24.0 - e1.radius - dashArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (dashArea2.relativeTo == null) {
                                var79 = dashArea2.x;
                            } else {
                                relativeTo3 = dashArea2.relativeTo;
                                var79 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + dashArea2.x * dashArea2.relativeTo.dir;
                            }
                            var19 = var79 < (e1.cx + e1.xr) * 24.0 + e1.radius + dashArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var19 = false;
                        }
                        if (var19) {
                            if (dashArea2.relativeTo == null) {
                                var110 = dashArea2.y;
                            } else {
                                if (dashArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = dashArea2.relativeTo;
                                    var110 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - dashArea2.relativeTo.hei * 0.5 + dashArea2.y;
                                } else {
                                    relativeTo5 = dashArea2.relativeTo;
                                    var110 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + dashArea2.y;
                                }
                            }
                            var23 = var110 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - dashArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var23 = false;
                        }
                        if (var23) {
                            if (dashArea2.relativeTo == null) {
                                var167 = dashArea2.y;
                            } else {
                                if (dashArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = dashArea2.relativeTo;
                                    var167 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - dashArea2.relativeTo.hei * 0.5 + dashArea2.y;
                                } else {
                                    relativeTo7 = dashArea2.relativeTo;
                                    var167 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + dashArea2.y;
                                }
                            }
                            var49 = var167 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + dashArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var49 = false;
                        }
                    } else {
                        if (dashArea2.relativeTo == null) {
                            var229 = dashArea2.x;
                        } else {
                            relativeTo8 = dashArea2.relativeTo;
                            var229 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + dashArea2.x * dashArea2.relativeTo.dir;
                        }
                        if (var229 >= (e1.cx + e1.xr) * 24.0 - e1.radius - dashArea2.widPx * 0.5) {
                            if (dashArea2.relativeTo == null) {
                                var255 = dashArea2.x;
                            } else {
                                relativeTo9 = dashArea2.relativeTo;
                                var255 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + dashArea2.x * dashArea2.relativeTo.dir;
                            }
                            var280 = var255 < (e1.cx + e1.xr) * 24.0 + e1.radius + dashArea2.widPx * 0.5;
                        } else {
                            var280 = false;
                        }
                        if (var280) {
                            if (dashArea2.relativeTo == null) {
                                var282 = dashArea2.y;
                            } else {
                                if (dashArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = dashArea2.relativeTo;
                                    var282 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - dashArea2.relativeTo.hei * 0.5 + dashArea2.y;
                                } else {
                                    relativeTo11 = dashArea2.relativeTo;
                                    var282 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + dashArea2.y;
                                }
                            }
                            var335 = var282 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - dashArea2.heiPx * 0.5;
                        } else {
                            var335 = false;
                        }
                        if (var335) {
                            if (dashArea2.relativeTo == null) {
                                var337 = dashArea2.y;
                            } else {
                                if (dashArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = dashArea2.relativeTo;
                                    var337 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - dashArea2.relativeTo.hei * 0.5 + dashArea2.y;
                                } else {
                                    relativeTo13 = dashArea2.relativeTo;
                                    var337 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + dashArea2.y;
                                }
                            }
                            var49 = var337 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + dashArea2.heiPx * 0.5;
                        } else {
                            var49 = false;
                        }
                    }
                } else {
                    if (dashArea2.isCircle) {
                        if (dashArea2.relativeTo == null) {
                            var13 = dashArea2.x;
                        } else {
                            relativeTo14 = dashArea2.relativeTo;
                            var13 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + dashArea2.x * dashArea2.relativeTo.dir;
                        }
                        if (dashArea2.relativeTo == null) {
                            var410 = dashArea2.y;
                        } else {
                            if (dashArea2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = dashArea2.relativeTo;
                                var410 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - dashArea2.relativeTo.hei * 0.5 + dashArea2.y;
                            } else {
                                relativeTo16 = dashArea2.relativeTo;
                                var410 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + dashArea2.y;
                            }
                        }
                        var452 = (e1.cx + e1.xr) * 24.0;
                        var462 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                        var49 = (var13 - var452) * (var13 - var452) + (var410 - var462) * (var410 - var462) <= (dashArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (dashArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                    } else {
                        if (dashArea2.relativeTo == null) {
                            var490 = dashArea2.x;
                        } else {
                            relativeTo17 = dashArea2.relativeTo;
                            var490 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + dashArea2.x * dashArea2.relativeTo.dir;
                        }
                        if ((e1.cx + e1.xr) * 24.0 >= var490 - dashArea2.widPx * 0.5 - e1.radius * 0.75) {
                            if (dashArea2.relativeTo == null) {
                                var520 = dashArea2.x;
                            } else {
                                relativeTo18 = dashArea2.relativeTo;
                                var520 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + dashArea2.x * dashArea2.relativeTo.dir;
                            }
                            var548 = (e1.cx + e1.xr) * 24.0 < var520 + dashArea2.widPx * 0.5 + e1.radius * 0.75;
                        } else {
                            var548 = false;
                        }
                        if (var548) {
                            if (dashArea2.relativeTo == null) {
                                var551 = dashArea2.y;
                            } else {
                                if (dashArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = dashArea2.relativeTo;
                                    var551 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - dashArea2.relativeTo.hei * 0.5 + dashArea2.y;
                                } else {
                                    relativeTo20 = dashArea2.relativeTo;
                                    var551 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + dashArea2.y;
                                }
                            }
                            var606 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var551 - dashArea2.heiPx * 0.5 - e1.radius * 0.75;
                        } else {
                            var606 = false;
                        }
                        if (var606) {
                            if (dashArea2.relativeTo == null) {
                                var609 = dashArea2.y;
                            } else {
                                if (dashArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = dashArea2.relativeTo;
                                    var609 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - dashArea2.relativeTo.hei * 0.5 + dashArea2.y;
                                } else {
                                    relativeTo22 = dashArea2.relativeTo;
                                    var609 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + dashArea2.y;
                                }
                            }
                            var49 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var609 + dashArea2.heiPx * 0.5 + e1.radius * 0.75;
                        } else {
                            var49 = false;
                        }
                    }
                }
            } else {
                var49 = false;
            }
            if (var49 && !e1.cd.fastCheck.exists(1772093440 | (this.__uid & 2097151))) {
                if (this.dir == 1) {
                    if (e1.spr != null) {
                        var674 = e1.spr.x;
                    } else {
                        var674 = (e1.cx + e1.xr) * 24.0;
                    }
                    if (this.spr != null) {
                        var682 = this.spr.x;
                    } else {
                        var682 = (this.cx + this.xr) * 24.0;
                    }
                    var693 = var674 > var682 + this.dir * 5;
                } else {
                    if (e1.spr != null) {
                        var696 = e1.spr.x;
                    } else {
                        var696 = (e1.cx + e1.xr) * 24.0;
                    }
                    if (this.spr != null) {
                        var704 = this.spr.x;
                    } else {
                        var704 = (this.cx + this.xr) * 24.0;
                    }
                    var693 = var696 < var704 + this.dir * 5;
                }
                if (var693) {
                    e1Cd = e1.cd;
                    var720 = 1772093440 | (this.__uid & 2097151);
                    var728 = Math.ffloor(0.5 * e1.cd.baseFps * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(var720);
                    if (get2 == null || var728 >= get2.frames || !false) {
                        if (var728 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var728;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var720, var728);
                                e1Cd.fastCheck.set(var720, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    e1.cancelVelocities();
                    atk = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("dash").power, this.brutalityTier);
                    tool.atk.AttackUtils.hit(atk, e1);
                    if (atk.hitResult == HitResult.Block) {
                        super.get_mvWalk().cancelJump();
                        this.bdx = this.dx = 0.0;
                        this.endDash(true);
                        super.bump(-this.dir * 0.1, -0.2, null);
                        super.setPosCase(e1.cx + e1.dir * 2, e1.cy, null, null);
                    }
                }
            }
        }
    }

    public function prepareDashAttk(): Void {
        var var14: Int;
        this.dashCount = 1 + Std.random(2);
        var nemesisTarget2: Entity = this.nemesisTarget;
        if (nemesisTarget2 == null) {
            var14 = this.dir;
        } else {
            var14 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var25: Int = (var14 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var25) {
            this.onDirChange(var25);
        }
        this.dir = var25;
        this.dash.prepare(null);
    }

    public function endDash(forceEnd: Bool): Void {
        this.dashCount--;
        this.isDashing = false;
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        if (!forceEnd && this.dashCount != 0) {
            var var23: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var23) {
                this.onDirChange(var23);
            }
            this.dir = var23;
            this.dash.prepare(null);
            this.spr.get_anim().play("slashStart", null, null).setPlayRatio(1.0).stopOnLastFrame();
        } else {
            super.unlockAi();
            this.move.stop();
            super.cancelVelocities();
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
    }

    public override function fixedUpdate(): Void {
        var pf3: Platform;
        var cx2: Int;
        var var44: Int;
        var var16: Bool;
        super.fixedUpdate();
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        if (super.get_pf() != null && this.hidden) {
            var pf2: Platform = super.get_pf();
            var var19: Int = this.cx - pf2.left;
            var pf: Platform = super.get_pf();
            var var27: Int = ((pf.left + pf.wid - 1 - this.cx < var19 ? -1 : 1) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var27) {
                this.onDirChange(var27);
            }
            this.dir = var27;
        }
        this.wasStunned = this.wasStunned || this.affects[8].length > 0;
        if (!this.isDashing) {
            return;
        }
        if (this.dx != 0.0) {
            if (super.get_pf() != null) {
                pf3 = super.get_pf();
                cx2 = this.cx;
                if (this.dir == -1) {
                    var44 = cx2 - pf3.left;
                } else {
                    var44 = pf3.left + pf3.wid - 1 - cx2;
                }
                var16 = var44 <= 1;
            } else {
                var16 = false;
            }
        } else {
            var16 = true;
        }
        if (var16 || super.isUnconscious()) {
            this.dx *= 0.3;
            this.endDash(false);
        }
    }

    public override function postUpdate(): Void {
        var var15: Bool;
        var var39: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var58: Float;
        var var73: Bool;
        var var78: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var lifeBar2: LifeBar;
        super.postUpdate();
        if (this.isDashing && this.dx != 0.0) {
            this._level.fx.tailLine(this, 15637265, 1.0, 4.0, 0.5);
            var cd2: tool.Cooldown = this.cd;
            var var33: Float = 0.01 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1795162112)) {
                var15 = true;
            } else {
                var39 = Math.ffloor(var33 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1795162112);
                if (get2 == null || var39 >= get2.frames || !false) {
                    if (var39 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var39;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1795162112, var39);
                            cd2.fastCheck.set(1795162112, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var15 = false;
            }
            if (!var15) {
                this._level.fx.timeKeeperDashSpark(this);
                if (this.spr != null) {
                    var58 = this.spr.x;
                } else {
                    var58 = (this.cx + this.xr) * 24.0;
                }
                this.prevSprX = var58;
            }
        }
        if (this.hidden) {
            var cd3: tool.Cooldown = this.cd;
            var var69: Float = 0.1 * this.cd.baseFps;
            if (cd3.fastCheck.exists(211812352)) {
                var73 = true;
            } else {
                var78 = Math.ffloor(var69 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(211812352);
                if (get3 == null || var78 >= get3.frames || !false) {
                    if (var78 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var78;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(211812352, var78);
                            cd3.fastCheck.set(211812352, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var73 = false;
            }
            if (!var73) {
                this._level.fx.invisibility(this);
            }
            if (this.lifeBar != null) {
                lifeBar2 = this.lifeBar;
                lifeBar2.visible = false;
                lifeBar2.outline.visible = lifeBar2.lastMax.visible = lifeBar2.bar.visible = lifeBar2.bg.visible = lifeBar2.visible;
                for (var106 in lifeBar2.lines) {
                    var106.visible = lifeBar2.visible;
                }
            }
        }
    }

    public override function onStep(): Void {
        super.onStep();
        this.onDashing();
    }

    public override function reveal(): Void {
        super.reveal();
        if (!super.isUnconscious()) {
            this.spr.get_anim().play("slashStart", null, null).stopOnLastFrame();
            this._level.fx.smokeBombOpaque((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 96.0, 15132390, null);
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_grenade_flash.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, "enm_rise");
        }
        this.wasStunned = false;
        this.prepareDashAttk();
    }

    public override function preRevealAnim(r: Float): Void {
    }

    public override function behaviourAi(): Void {
        if (!this.isDashing && !this.hidden) {
            this.prepareSmokebomb();
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.source != null && Std.is(a.source, en.Hero)) {
            super.setAffectS(8, 0.45 * super.getDiminishingFactor(57, 3, 10, null), 0.0, null);
        }
        if (this.hidden) {
            this.reveal();
        }
    }

    public override function hide(revealDurationS: Float): Void {
        super.hide(revealDurationS);
        super.enableRepelling();
    }

    public override function canBeHitBy(by: Entity): Bool {
        var h: Bool = this.hidden;
        this.hidden = false;
        var ret: Bool = super.canBeHitBy(by);
        this.hidden = h;
        return ret;
    }

    public override function inDetectArea(e: Entity): Bool {
        var d: Float;
        var var12: Bool;
        var var20: Bool;
        var var17: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var detected: Bool;
        var var108: Int;
        var var120: Int;
        var var129: Int;
        var var140: Int;
        var var141: Int;
        var var33: Int;
        var var34: Int;
        var var35: Int;
        var var143: LevelMap;
        var var23: LevelMap;
        var var41: Bool;
        var var229: LevelMap;
        var var231: Int;
        var var234: Int;
        var var44: Bool;
        var var45: SpotFlags;
        var var239: Int;
        var var245: LevelMap;
        var var39: LevelMap;
        var var48: Bool;
        var var336: LevelMap;
        var var338: Int;
        var var341: Int;
        var var49: Bool;
        var var346: SpotFlags;
        var var350: Int;
        var var355: Bool;
        var var358: Int;
        var var359: Int;
        var var361: Int;
        var var363: Int;
        var var364: Bool;
        var var365: Int;
        var var366: Int;
        var var367: Int;
        var var368: Int;
        var var370: Int;
        var var374: Int;
        var var53: Int;
        var var54: Int;
        var var375: Bool;
        var var56: Int;
        var var378: LevelMap;
        var wid2: Int;
        var var397: Bool;
        var wid3: Int;
        var var411: LevelMap;
        var var62: Bool;
        var var465: LevelMap;
        var var467: Int;
        var wid4: Int;
        var var470: Int;
        var var64: Bool;
        var var475: SpotFlags;
        var var479: Int;
        var var485: Int;
        var var491: Int;
        var var494: LevelMap;
        var wid5: Int;
        var var516: Bool;
        var wid6: Int;
        var var530: LevelMap;
        var var585: Bool;
        var var587: LevelMap;
        var var589: Int;
        var wid7: Int;
        var var592: Int;
        var var595: Bool;
        var var598: SpotFlags;
        var var602: Int;
        var var608: Int;
        var var612: Int;
        var var613: Int;
        var var614: Int;
        var var615: Int;
        var var65: ((Int, Int) -> Bool);
        var var619: Int;
        var var620: Int;
        var var622: Int;
        var var624: Int;
        var var625: Bool;
        var var626: Int;
        var var627: Int;
        var var628: Int;
        var var629: Int;
        var var633: Int;
        var var637: Int;
        var var638: Int;
        var var639: Int;
        var var640: Bool;
        var var643: Int;
        var var647: Int;
        var var653: Int;
        var var657: Int;
        if (super.isFacing(e)) {
            d = this.dashInf.radius;
        } else {
            d = 0.0;
        }
        if (e.get_pf() == super.get_pf()) {
            var var70: Float = e.cx + e.xr - (this.cx + this.xr);
            var12 = (var70 < 0.0 ? -var70 : var70) <= d;
        } else {
            var12 = false;
        }
        if (var12) {
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var20 = false;
            } else {
                if (this._level == null) {
                    var17 = null;
                } else {
                    var17 = this._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                var20 = eCx < 0 || eCx >= var17.wid || eCy < 0 || eCy >= var17.hei || var17.collisions[eCx + eCy * var17.wid] & 1 != 0;
            }
            if (var20) {
                detected = super.sightCheckCase(e.cx - 1, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var108 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var120 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var129 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var140 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var141 = var108;
                    var33 = var120;
                    var34 = var129;
                    var35 = var140;
                    if (this._level == null) {
                        var143 = null;
                    } else {
                        var143 = this._level.map;
                    }
                    if (var108 >= 0 && var108 < var143.wid && var120 >= 0 && var120 < var143.hei) {
                        if (var108 < 0 || var108 >= var143.wid || var120 < 0 || var120 >= var143.hei || var143.collisions[var108 + var120 * var143.wid] & 1 != 0 && var143.collisions[var108 + var120 * var143.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var23 = null;
                                } else {
                                    var23 = this._level.map;
                                }
                                if (var108 >= 0 && var108 < var23.wid && var120 >= 0 && var120 < var23.hei) {
                                    if (var23.collisions[var108 + var120 * var23.wid] & 8 != 0) {
                                        if (var108 < 0 || var108 >= var23.wid || var120 + 1 < 0 || var120 + 1 >= var23.hei || var23.collisions[var108 + (var120 + 1) * var23.wid] & 1 != 0) {
                                            var41 = var108 >= 0 && var108 < var23.wid && var120 - 1 >= 0 && var120 - 1 < var23.hei && var23.collisions[var108 + (var120 - 1) * var23.wid] & 512 != 0;
                                        } else {
                                            var41 = true;
                                        }
                                    } else {
                                        var41 = false;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var23 = null;
                            } else {
                                var23 = this._level.map;
                            }
                            if (var108 >= 0 && var108 < var23.wid && var120 >= 0 && var120 < var23.hei) {
                                if (var23.collisions[var108 + var120 * var23.wid] & 8 != 0) {
                                    if (var108 < 0 || var108 >= var23.wid || var120 + 1 < 0 || var120 + 1 >= var23.hei || var23.collisions[var108 + (var120 + 1) * var23.wid] & 1 != 0) {
                                        var41 = var108 >= 0 && var108 < var23.wid && var120 - 1 >= 0 && var120 - 1 < var23.hei && var23.collisions[var108 + (var120 - 1) * var23.wid] & 512 != 0;
                                    } else {
                                        var41 = true;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = false;
                        }
                    }
                    if (!var41) {
                        if (this._level == null) {
                            var229 = null;
                        } else {
                            var229 = this._level.map;
                        }
                        var231 = cast(null, Int);
                        var234 = var108 + var120 * var229.wid;
                        if (var234 >= var229.fastSpots.length) {
                            var44 = false;
                        } else {
                            var45 = var229.fastSpots[var234];
                            if (var45 != null) {
                                if (var231 > 31) {
                                    var239 = var45.high;
                                } else {
                                    var239 = var45.low;
                                }
                                var44 = var239 & 1 << var231 != 0;
                            } else {
                                var44 = false;
                            }
                        }
                    } else {
                        var44 = true;
                    }
                    if (var44) {
                        if (this._level == null) {
                            var245 = null;
                        } else {
                            var245 = this._level.map;
                        }
                        if (var129 >= 0 && var129 < var245.wid && var140 >= 0 && var140 < var245.hei) {
                            if (var129 < 0 || var129 >= var245.wid || var140 < 0 || var140 >= var245.hei || var245.collisions[var129 + var140 * var245.wid] & 1 != 0 && var245.collisions[var129 + var140 * var245.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var39 = null;
                                    } else {
                                        var39 = this._level.map;
                                    }
                                    if (var129 >= 0 && var129 < var39.wid && var140 >= 0 && var140 < var39.hei) {
                                        if (var39.collisions[var129 + var140 * var39.wid] & 8 != 0) {
                                            if (var129 < 0 || var129 >= var39.wid || var140 + 1 < 0 || var140 + 1 >= var39.hei || var39.collisions[var129 + (var140 + 1) * var39.wid] & 1 != 0) {
                                                var48 = var129 >= 0 && var129 < var39.wid && var140 - 1 >= 0 && var140 - 1 < var39.hei && var39.collisions[var129 + (var140 - 1) * var39.wid] & 512 != 0;
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = this._level.map;
                                }
                                if (var129 >= 0 && var129 < var39.wid && var140 >= 0 && var140 < var39.hei) {
                                    if (var39.collisions[var129 + var140 * var39.wid] & 8 != 0) {
                                        if (var129 < 0 || var129 >= var39.wid || var140 + 1 < 0 || var140 + 1 >= var39.hei || var39.collisions[var129 + (var140 + 1) * var39.wid] & 1 != 0) {
                                            var48 = var129 >= 0 && var129 < var39.wid && var140 - 1 >= 0 && var140 - 1 < var39.hei && var39.collisions[var129 + (var140 - 1) * var39.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        }
                        if (!var48) {
                            if (this._level == null) {
                                var336 = null;
                            } else {
                                var336 = this._level.map;
                            }
                            var338 = cast(null, Int);
                            var341 = var129 + var140 * var336.wid;
                            if (var341 >= var336.fastSpots.length) {
                                var49 = false;
                            } else {
                                var346 = var336.fastSpots[var341];
                                if (var346 != null) {
                                    if (var338 > 31) {
                                        var350 = var346.high;
                                    } else {
                                        var350 = var346.low;
                                    }
                                    var49 = var350 & 1 << var338 != 0;
                                } else {
                                    var49 = false;
                                }
                            }
                        } else {
                            var49 = true;
                        }
                        var355 = !var49;
                    } else {
                        var355 = true;
                    }
                    if (var355) {
                        detected = false;
                    } else {
                        var358 = var140 - var120;
                        var359 = var129 - var108;
                        var361 = (var358 < 0 ? -var358 : var358);
                        var363 = (var359 < 0 ? -var359 : var359);
                        var364 = var361 > var363;
                        if (var361 > var363) {
                            var141 = var120;
                            var33 = var108;
                            var34 = var140;
                            var35 = var129;
                        }
                        if (var34 < var141) {
                            var365 = var141;
                            var141 = var34;
                            var34 = var365;
                            var366 = var33;
                            var33 = var35;
                            var35 = var366;
                        }
                        var367 = var34 - var141;
                        var368 = var35 - var33;
                        var370 = Math.floor((var35 - var33 < 0 ? -var368 : var368));
                        var374 = Math.floor(var367 / 2.0);
                        var53 = var33;
                        var54 = (var33 < var35 ? 1 : -1);
                        var375 = true;
                        if (var364) {
                            var56 = var34 + 1;
                            for (var376 in var141...var56) {
                                if (this._level == null) {
                                    var378 = null;
                                } else {
                                    var378 = this._level.map;
                                }
                                if (var53 >= 0 && var53 < var378.wid && var376 >= 0 && var376 < var378.hei) {
                                    if (var53 >= 0 && var53 < var378.wid && var376 >= 0 && var376 < var378.hei) {
                                        wid2 = var378.wid;
                                        var397 = var378.collisions[var53 + var376 * var378.wid] & 1 != 0;
                                    } else {
                                        var397 = true;
                                    }
                                    if (var397) {
                                        wid3 = var378.wid;
                                        if (var378.collisions[var53 + var376 * var378.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var411 = null;
                                                } else {
                                                    var411 = this._level.map;
                                                }
                                                if (var53 >= 0 && var53 < var411.wid && var376 >= 0 && var376 < var411.hei) {
                                                    if (var411.collisions[var53 + var376 * var411.wid] & 8 != 0) {
                                                        if (var53 < 0 || var53 >= var411.wid || var376 + 1 < 0 || var376 + 1 >= var411.hei || var411.collisions[var53 + (var376 + 1) * var411.wid] & 1 != 0) {
                                                            var62 = var53 >= 0 && var53 < var411.wid && var376 - 1 >= 0 && var376 - 1 < var411.hei && var411.collisions[var53 + (var376 - 1) * var411.wid] & 512 != 0;
                                                        } else {
                                                            var62 = true;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var411 = null;
                                        } else {
                                            var411 = this._level.map;
                                        }
                                        if (var53 >= 0 && var53 < var411.wid && var376 >= 0 && var376 < var411.hei) {
                                            if (var411.collisions[var53 + var376 * var411.wid] & 8 != 0) {
                                                if (var53 < 0 || var53 >= var411.wid || var376 + 1 < 0 || var376 + 1 >= var411.hei || var411.collisions[var53 + (var376 + 1) * var411.wid] & 1 != 0) {
                                                    var62 = var53 >= 0 && var53 < var411.wid && var376 - 1 >= 0 && var376 - 1 < var411.hei && var411.collisions[var53 + (var376 - 1) * var411.wid] & 512 != 0;
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                }
                                if (!var62) {
                                    if (this._level == null) {
                                        var465 = null;
                                    } else {
                                        var465 = this._level.map;
                                    }
                                    var467 = cast(null, Int);
                                    wid4 = var465.wid;
                                    var470 = var53 + var376 * var465.wid;
                                    if (var470 >= var465.fastSpots.length) {
                                        var64 = false;
                                    } else {
                                        var475 = var465.fastSpots[var470];
                                        if (var475 != null) {
                                            if (var467 > 31) {
                                                var479 = var475.high;
                                            } else {
                                                var479 = var475.low;
                                            }
                                            var64 = var479 & 1 << var467 != 0;
                                        } else {
                                            var64 = false;
                                        }
                                    }
                                } else {
                                    var64 = true;
                                }
                                if (!var64) {
                                    var375 = false;
                                    break;
                                }
                                var485 = var374 - var370;
                                var374 = var485;
                                if (var485 < 0) {
                                    var53 += var54;
                                    var374 += var367;
                                }
                            }
                        } else {
                            var491 = var34 + 1;
                            for (var492 in var141...var491) {
                                if (this._level == null) {
                                    var494 = null;
                                } else {
                                    var494 = this._level.map;
                                }
                                if (var492 >= 0 && var492 < var494.wid && var53 >= 0 && var53 < var494.hei) {
                                    if (var492 >= 0 && var492 < var494.wid && var53 >= 0 && var53 < var494.hei) {
                                        wid5 = var494.wid;
                                        var516 = var494.collisions[var492 + var53 * var494.wid] & 1 != 0;
                                    } else {
                                        var516 = true;
                                    }
                                    if (var516) {
                                        wid6 = var494.wid;
                                        if (var494.collisions[var492 + var53 * var494.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var530 = null;
                                                } else {
                                                    var530 = this._level.map;
                                                }
                                                if (var492 >= 0 && var492 < var530.wid && var53 >= 0 && var53 < var530.hei) {
                                                    if (var530.collisions[var492 + var53 * var530.wid] & 8 != 0) {
                                                        if (var492 < 0 || var492 >= var530.wid || var53 + 1 < 0 || var53 + 1 >= var530.hei || var530.collisions[var492 + (var53 + 1) * var530.wid] & 1 != 0) {
                                                            var585 = var492 >= 0 && var492 < var530.wid && var53 - 1 >= 0 && var53 - 1 < var530.hei && var530.collisions[var492 + (var53 - 1) * var530.wid] & 512 != 0;
                                                        } else {
                                                            var585 = true;
                                                        }
                                                    } else {
                                                        var585 = false;
                                                    }
                                                } else {
                                                    var585 = false;
                                                }
                                            } else {
                                                var585 = false;
                                            }
                                        } else {
                                            var585 = true;
                                        }
                                    } else {
                                        var585 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var530 = null;
                                        } else {
                                            var530 = this._level.map;
                                        }
                                        if (var492 >= 0 && var492 < var530.wid && var53 >= 0 && var53 < var530.hei) {
                                            if (var530.collisions[var492 + var53 * var530.wid] & 8 != 0) {
                                                if (var492 < 0 || var492 >= var530.wid || var53 + 1 < 0 || var53 + 1 >= var530.hei || var530.collisions[var492 + (var53 + 1) * var530.wid] & 1 != 0) {
                                                    var585 = var492 >= 0 && var492 < var530.wid && var53 - 1 >= 0 && var53 - 1 < var530.hei && var530.collisions[var492 + (var53 - 1) * var530.wid] & 512 != 0;
                                                } else {
                                                    var585 = true;
                                                }
                                            } else {
                                                var585 = false;
                                            }
                                        } else {
                                            var585 = false;
                                        }
                                    } else {
                                        var585 = false;
                                    }
                                }
                                if (!var585) {
                                    if (this._level == null) {
                                        var587 = null;
                                    } else {
                                        var587 = this._level.map;
                                    }
                                    var589 = cast(null, Int);
                                    wid7 = var587.wid;
                                    var592 = var492 + var53 * var587.wid;
                                    if (var592 >= var587.fastSpots.length) {
                                        var595 = false;
                                    } else {
                                        var598 = var587.fastSpots[var592];
                                        if (var598 != null) {
                                            if (var589 > 31) {
                                                var602 = var598.high;
                                            } else {
                                                var602 = var598.low;
                                            }
                                            var595 = var602 & 1 << var589 != 0;
                                        } else {
                                            var595 = false;
                                        }
                                    }
                                } else {
                                    var595 = true;
                                }
                                if (!var595) {
                                    var375 = false;
                                    break;
                                }
                                var608 = var374 - var370;
                                var374 = var608;
                                if (var608 < 0) {
                                    var53 += var54;
                                    var374 += var367;
                                }
                            }
                        }
                        detected = var375;
                    }
                } else {
                    var612 = var108;
                    var613 = var120;
                    var614 = var129;
                    var615 = var140;
                    if (false) {
                        var65 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var65 = this.isPositionEmpty;
                    }
                    if (var65(var108, var120) && var65(var129, var140)) {
                        var619 = var140 - var120;
                        var620 = var129 - var108;
                        var622 = (var619 < 0 ? -var619 : var619);
                        var624 = (var620 < 0 ? -var620 : var620);
                        var625 = var622 > var624;
                        if (var622 > var624) {
                            var612 = var120;
                            var613 = var108;
                            var614 = var140;
                            var615 = var129;
                        }
                        if (var614 < var612) {
                            var626 = var612;
                            var612 = var614;
                            var614 = var626;
                            var627 = var613;
                            var613 = var615;
                            var615 = var627;
                        }
                        var628 = var614 - var612;
                        var629 = var615 - var613;
                        var633 = Math.floor((var615 - var613 < 0 ? -var629 : var629));
                        var637 = Math.floor(var628 / 2.0);
                        var638 = var613;
                        var639 = (var613 < var615 ? 1 : -1);
                        var640 = true;
                        if (var625) {
                            var643 = var614 + 1;
                            for (var644 in var612...var643) {
                                if (!var65(var638, var644)) {
                                    var640 = false;
                                    break;
                                }
                                var647 = var637 - var633;
                                var637 = var647;
                                if (var647 < 0) {
                                    var638 += var639;
                                    var637 += var628;
                                }
                            }
                        } else {
                            var653 = var614 + 1;
                            for (var654 in var612...var653) {
                                if (!var65(var654, var638)) {
                                    var640 = false;
                                    break;
                                }
                                var657 = var637 - var633;
                                var637 = var657;
                                if (var657 < 0) {
                                    var638 += var639;
                                    var637 += var628;
                                }
                            }
                        }
                        detected = var640;
                    } else {
                        detected = false;
                    }
                }
            }
        } else {
            detected = false;
        }
        return detected;
    }

    public override function canBeRevealedBy(h: en.Hero): Bool {
        var var19: Float;
        if (super.isFacing(h) && h.canBeDetected() && h.get_pf() == super.get_pf()) {
            var var17: Float = h.cx + h.xr - (this.cx + this.xr);
            var19 = (var17 < 0.0 ? -var17 : var17);
        } else {
            return false;
        }
        return var19 <= cast(this.dashInf.props.distance, Float);
    }

    public override function onDetectRevealer(h: en.Hero): Void {
        var var2: Int;
        if (h == null) {
            var2 = this.dir;
        } else {
            var2 = ((h.cx + h.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var18: Int = (var2 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var18) {
            this.onDirChange(var18);
        }
        this.dir = var18;
        this.reveal();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.TimeKeeperBot.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.TimeKeeperBot.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.prevSprX = 0.0;
        this.dashCount = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public static function __anon_28849(distance: __ClosureCtx_14269): Void {
        var var4: Room;
        var var6: LevelMap;
        var var10: Array<Float>;
        var pf2: Platform;
        var var53: Room;
        var var56: LevelMap;
        var id2: Int;
        var lMap3: LevelMap;
        var left2: Int;
        var walkY2: Int;
        var var71: Int;
        var lMap2: LevelMap;
        var var79: Int;
        var walkY3: Int;
        var var88: Int;
        var var20: Bool;
        var pfRoom1: Room;
        var var95: Float;
        var propsDistance: Float;
        var pfRoom: Room;
        var pfRoomId: Int;
        var var27: Room;
        var var126: LevelMap;
        var var134: Array<Float>;
        var pf3: Platform;
        var cx2: Int;
        var dir2: Int;
        var var151: Int;
        var pf: Platform;
        var dir3: Int;
        var lMap4: LevelMap;
        var var164: Int;
        var walkY4: Int;
        var var29: Bool;
        var lMap5: LevelMap;
        var var187: Int;
        var walkY5: Int;
        var var205: Int;
        var propsDistance2: Float;
        var min2: Float;
        var var214: Array<Float>;
        var var223: Float;
        if ((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).get_pf() != null) {
            if ((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; })._level == null) {
                var4 = null;
            } else {
                if ((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; })._level == null) {
                    var6 = null;
                } else {
                    var6 = (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; })._level.map;
                }
                var4 = var6.getRoomAt((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).cx, (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).cy);
            }
            if (var4 != null) {
                var10 = (switch (distance) { case __ClosureCtx_14269.Ctx(__param, _): __param; });
                var10[0] = 0.0;
                pf2 = (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).get_pf();
                if ((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; })._level == null) {
                    var53 = null;
                } else {
                    if ((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; })._level == null) {
                        var56 = null;
                    } else {
                        var56 = (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; })._level.map;
                    }
                    var53 = var56.getRoomAt((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).cx, (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).cy);
                }
                id2 = var53.id;
                lMap3 = pf2.lMap;
                left2 = pf2.left;
                walkY2 = pf2.walkY;
                if (left2 >= 0 && left2 < lMap3.wid && walkY2 >= 0 && walkY2 < lMap3.hei) {
                    var71 = lMap3.cellToRoom[left2 + walkY2 * lMap3.wid];
                } else {
                    var71 = -1;
                }
                if (var71 == id2) {
                    lMap2 = pf2.lMap;
                    var79 = pf2.left + pf2.wid - 1;
                    walkY3 = pf2.walkY;
                    if (var79 >= 0 && var79 < lMap2.wid && walkY3 >= 0 && walkY3 < lMap2.hei) {
                        var88 = lMap2.cellToRoom[var79 + walkY3 * lMap2.wid];
                    } else {
                        var88 = -1;
                    }
                    var20 = var88 == id2;
                } else {
                    var20 = false;
                }
                if (!var20) {
                    pfRoom1 = null;
                    while (true) {
                        var95 = (switch (distance) { case __ClosureCtx_14269.Ctx(__param, _): __param; })[0];
                        propsDistance = cast((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).dashInf.props.distance, Float);
                        if (!(var95 < propsDistance)) {
                            break;
                        }
                        pfRoom = (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; })._level.map.getRoomAt((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).cx + (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).dir * Std.int((switch (distance) { case __ClosureCtx_14269.Ctx(__param, _): __param; })[0] + 1.0), (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).get_pf().walkY);
                        if (pfRoom != null) {
                            pfRoomId = pfRoom.id;
                            if ((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; })._level == null) {
                                var27 = null;
                            } else {
                                if ((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; })._level == null) {
                                    var126 = null;
                                } else {
                                    var126 = (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; })._level.map;
                                }
                                var27 = var126.getRoomAt((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).cx, (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).cy);
                            }
                            if (pfRoomId != var27.id) {
                                break;
                            }
                            var134 = (switch (distance) { case __ClosureCtx_14269.Ctx(__param, _): __param; });
                            var134[0] = var134[0] + 1.0;
                        } else {
                            break;
                        }
                    }
                } else {
                    pf3 = (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).get_pf();
                    cx2 = (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).cx;
                    dir2 = (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).dir;
                    if (dir2 == -1) {
                        var151 = cx2 - pf3.left;
                    } else {
                        var151 = pf3.left + pf3.wid - 1 - cx2;
                    }
                    pf = (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).get_pf();
                    dir3 = (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).dir;
                    if (dir3 == -1) {
                        lMap4 = pf.lMap;
                        var164 = pf.left - 1;
                        walkY4 = pf.walkY;
                        var29 = var164 < 0 || var164 >= lMap4.wid || walkY4 < 0 || walkY4 >= lMap4.hei || lMap4.collisions[var164 + walkY4 * lMap4.wid] & 1 != 0;
                    } else {
                        lMap5 = pf.lMap;
                        var187 = pf.left + pf.wid - 1 + 1;
                        walkY5 = pf.walkY;
                        var29 = var187 < 0 || var187 >= lMap5.wid || walkY5 < 0 || walkY5 >= lMap5.hei || lMap5.collisions[var187 + walkY5 * lMap5.wid] & 1 != 0;
                    }
                    var205 = (var29 ? 3 : 0);
                    propsDistance2 = cast((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).dashInf.props.distance, Float);
                    min2 = Math.min(var151 - var205, propsDistance2);
                    var214 = (switch (distance) { case __ClosureCtx_14269.Ctx(__param, _): __param; });
                    var214[0] = min2;
                }
                var223 = (switch (distance) { case __ClosureCtx_14269.Ctx(__param, _): __param; })[0];
                if (var223 < 3.0) {
                    (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).dash.interrupt();
                    return;
                }
                if ((switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).delayedVolte != null) {
                    (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).onDelayedVolteCancel();
                    (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).delayedVolte = null;
                }
                (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).dash.playChargeSfx(null, null, false, 0.0, null);
                return;
            }
        }
        (switch (distance) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).dash.interrupt();
    }

    public static function __anon_28852(_arg: __ClosureCtx_14269, distance: Float): Void {
        (switch (_arg) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).isDashing = true;
        (switch (_arg) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).get_mvWalk().hJump((switch (_arg) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).dir * (switch (_arg) { case __ClosureCtx_14269.Ctx(__param, _): __param; })[0], 0.0, cast((switch (_arg) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).dashInf.props.speed, Float), false);
        (switch (_arg) { case __ClosureCtx_14269.Ctx(_, __param): __param; }).spr.get_anim().play("slash", null, null).loop(null);
        (switch (_arg) { case __ClosureCtx_14269.Ctx(_, __param): __param; })._level.fx.playTimeKeeperAttack((switch (_arg) { case __ClosureCtx_14269.Ctx(_, __param): __param; }), "kingsBladeFxDash", 1, 16773535, 16530435);
    }
}
