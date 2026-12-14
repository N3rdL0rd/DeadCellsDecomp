// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

enum __ClosureCtx_13563 {
    Ctx(arg0: en.mob.Ninja, arg1: OldSkill);
}

class Ninja extends en.Mob {
    public static var __eclids: Array<Int> = [11511, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Ninja);

    public var crawlX: Int;
    public var teleportTo: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Ninja", dmgTier, lifeTier);
        if (Main.GAME_VERSION < 2) {
            throw 'Resource error #${Std.string(Main.GAME_VERSION)}${Std.string(Std.random(9999))}';
        }
        this.hei = 52.800000000000004;
        this.radius = 18.240000000000002;
        this.crawlX = -1;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Ninja {
        var e: en.mob.Ninja = new en.mob.Ninja(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/ninja.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/ninja_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("roll", 12, cast 3, () -> this.crawlX >= 0, true, null);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var var2: LevelMap;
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
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("stun", 9, null, () -> this.cd.fastCheck.exists(555745280), true, null);
        this.spr.get_anim().registerStateAnim("land", 8, null, function(): Bool {
        var var2: LevelMap;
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
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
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
        this.spr.get_anim().registerStateAnim("run", 4, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        var anim5: AnimManager = this.spr.get_anim();
        var var30: Array<String> = ["idle"];
        var var104_src = ["land"];
        for (var104 in var104_src) {
            for (var108 in var30) {
                anim5.registerTransition(var104, var108, "rise", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().onEnterFrame = function(f: Int) {
        var fx2: Fx;
        var anim2: AnimManager;
        var var20: Null<Float>;
        var genSpeed2: Float;
        var var22: Float;
        var fx3: Fx;
        var anim3: AnimManager;
        var var66: Null<Float>;
        var genSpeed3: Float;
        var var81: Float;
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "atkA" && f == 7) {
                fx2 = this._level.fx;
                anim2 = this.spr.get_anim();
                var20 = 1.0;
                genSpeed2 = anim2.genSpeed;
                if (!anim2.destroyed && anim2.stack.length > 0) {
                    var22 = anim2.stack[anim2.stack.length - 1].speed;
                } else {
                    var22 = 1.0;
                }
                fx2.playMobAttackAnim(this, "ninjaFxAtkA", null, var20, genSpeed2 * var22);
            }
        }
        var anim4: AnimManager = this.spr.get_anim();
        if (!anim4.destroyed && anim4.stack.length > 0) {
            if (anim4.stack[0].group == "atkB" && f == 1) {
                fx3 = this._level.fx;
                anim3 = this.spr.get_anim();
                var66 = 1.0;
                genSpeed3 = anim3.genSpeed;
                if (!anim3.destroyed && anim3.stack.length > 0) {
                    var81 = anim3.stack[anim3.stack.length - 1].speed;
                } else {
                    var81 = 1.0;
                }
                fx3.playMobAttackAnim(this, "ninjaFxAtkB", null, var66, genSpeed3 * var81);
            }
        }
    };
        var var126: Float = Math.random() * 0.09999999999999998;
        this.sprScaleX = this.sprScaleY = 0.9 + var126;
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
        if (this.crawlX >= 0) {
            dy = 0.0;
            dx = 0.0;
        }
        super.bump(dx, dy, ignoreResist);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function onAttackTargetChange(old: Entity): Void {
        super.onAttackTargetChange(old);
        if (this.aTarget != null) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 11511) : Array<en.mob.Ninja>)) {
                if (e != this && e.get_pf() == super.get_pf() && e.aTarget == null) {
                    e.addThreat(this.aTarget, 100.0);
                }
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var a: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        a.addFrontCircle(inf.radius, null, null);
        a.canUse = () -> !this.cd.fastCheck.exists(-2103443456);
        a.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoadA", null, null).loop(null);
        a.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        a.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atkA", null, null);
        a.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        a.dynOnTouchEntity = (this_) -> {
        var power2: Dynamic = inf.power;
        var var18: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power2, var18);
        tool.atk.AttackUtils.hit(a, this_);
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("heavy");
        var a1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        var w: Float = inf1.radius * 24.0;
        var h: Float = 36.0;
        var area: tool.Area = new tool.Area(w, h);
        area.setRelativePos(this, w * 0.5, this.hei / 2.0 - h / 2.0);
        a1.areas.push(area);
        a1.canUse = () -> this.cd.fastCheck.exists(-2103443456);
        a1.dynOnChargeStart = () -> {
        this.cancelVelocities();
        this.spr.get_anim().play("atkLoadB", null, null).loop(null);
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 21, (this.cy + this.yr) * 24.0 - 53.0, inf1.charge, 11836390);
        a1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        a1.dynOnAttackAnim = () -> {
        var fx2: Fx = this._level.fx;
        var castSpeed: Float = a1.getCastSpeed();
        fx2.playMobAttackAnim(this, "ninjaFxAtkB", null, 1.0, castSpeed);
        this.spr.get_anim().play("atkB", null, null);
        a1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        a1.dynOnExecute = function(_arg: Float) {
        var arg0Cd: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(-2103443456);
        if (get2 != null) {
            arg0Cd.cdList.remove(get2);
            get2.frames = 0.0;
            arg0Cd.fastCheck.remove(get2.k);
        }
    };
        a1.dynOnTouchEntity = (inf) -> {
        var power2: Dynamic = inf1.power;
        var var18: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power2, var18);
        tool.atk.AttackUtils.hit(a, inf);
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("crawl");
        var s: OldSkill = super.createOldSkill(inf2.id, null);
        s.dynOnChargeStart = function() {
        var eCd: tool.Cooldown;
        var var26: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 11511) : Array<en.mob.Ninja>)) {
            eCd = e.cd;
            var26 = Math.ffloor(1.2 * e.cd.baseFps * 1000.0) / 1000.0;
            fastCheck2 = eCd.fastCheck;
            get2 = eCd.fastCheck.get(-2101346304);
            if (get2 != null && var26 < get2.frames && false) {
                continue;
            }
            if (var26 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    eCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    eCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var26;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-2101346304, var26);
                    eCd.fastCheck.set(-2101346304, cdInst);
                    eCd.cdList.push(cdInst);
                }
            }
        }
    };
        s.setTimers(inf2.charge, inf2.coolDown, null);
        s.dynOnExecute = function(_arg: Float) {
        var var7: Int;
        var var12: LevelMap;
        var var58: Int;
        var cdInst: tool.Cooldown.CdInst;
        if (this.aTarget == null) {
            return;
        }
        var arg0ATarget: Entity = this.aTarget;
        var aTargetCx: Int = this.aTarget.cx;
        if (arg0ATarget == null) {
            var7 = this.dir;
        } else {
            var7 = ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var tcx: Int = aTargetCx + var7 * 3;
        if (this._level == null) {
            var12 = null;
        } else {
            var12 = this._level.map;
        }
        var arg0Cy: Int = this.cy;
        if (!(tcx < 0 || tcx >= var12.wid || arg0Cy < 0 || arg0Cy >= var12.hei || var12.collisions[tcx + arg0Cy * var12.wid] & 1 != 0)) {
            this.spr.get_anim().stopWithStateAnims();
            this.disableRepellingForS(99999.0, true);
            this.cancelVelocities();
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            this.unlockAi();
            var arg0ATarget2: Entity = this.aTarget;
            if (arg0ATarget2 == null) {
                var58 = this.dir;
            } else {
                var58 = ((arg0ATarget2.cx + arg0ATarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            this.dx = var58 * 1.2;
            this.crawlX = tcx;
            var arg0Cd: tool.Cooldown = this.cd;
            var var81: Float = Math.ffloor(1.33 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(-2103443456);
            if (get2 == null || var81 >= get2.frames || !false) {
                if (var81 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var81;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2103443456, var81);
                        arg0Cd.fastCheck.set(-2103443456, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
        }
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jumpBack");
        s = super.createOldSkill(inf3.id, null);
        s.useSoundsFromMob(inf3);
        s.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.CdInst;
        this.spr.get_anim().play("stun", null, null).loop(null);
        s.playChargeSfx(null, null, false, 0.0, null);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var var39: Float = Math.ffloor((0.8 + Math.random() * 0.5999999999999999) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2099249152);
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
                    cdInst = new tool.Cooldown.CdInst(-2099249152, var39);
                    cd2.fastCheck.set(-2099249152, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        s.dynOnExecute = (this_) -> {
        this.spr.get_anim().stopWithStateAnims();
        this.get_mvWalk().hJump(-this.dir * cast(inf3.props.distance, Float), 0.6, 1.4, false);
        a1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        s.setTimers(inf3.charge, inf3.coolDown, null);
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var s1: OldSkill = super.createOldSkill(inf4.id, (__anon_28368).bind(__ClosureCtx_13563.Ctx(this, s), _));
        s1.useSoundsFromMob(inf4);
        s1.setTimers(inf4.charge, inf4.coolDown, null);
        s1.dynOnCharging = (r) -> this._level.fx.chargeCaster(this, r, 9711313);
        s1.dynOnChargeStart = () -> {
        var var61: Float;
        var var63: Float;
        var var72: Float;
        var var88: Float;
        var var31: Bool;
        var eCd: tool.Cooldown;
        var var108: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_tp_charge.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 11511) : Array<en.mob.Ninja>)) {
            if (e != this) {
                if (e == null) {
                    var61 = 99999.0;
                } else {
                    if (e == null) {
                        var63 = 99999.0;
                    } else {
                        var72 = this.cx + this.xr - (e.cx + e.xr);
                        var88 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var63 = var72 * var72 + var88 * var88;
                    }
                    var61 = Math.sqrt(var63);
                }
                var31 = var61 <= 5.0;
            } else {
                var31 = false;
            }
            if (var31) {
                eCd = e.cd;
                var108 = Math.ffloor(cast(inf4.props.stunTime, Float) * (0.8 + Math.random() * 0.3999999999999999) * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(-2097152000);
                if (get2 != null && var108 < get2.frames && false) {
                    continue;
                }
                if (var108 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var108;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2097152000, var108);
                        eCd.fastCheck.set(-2097152000, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
        return;
    };
    }

    public function cancelCrawl(): Void {
        this.crawlX = -1;
        super.enableRepelling();
    }

    public override function aiLocked(): Bool {
        return super.aiLocked() || this.crawlX >= 0;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var var9: Float;
        var var33: Float;
        var var40: Float;
        var var53: Float;
        var var17: Bool;
        var var18: Bool;
        var var75: Int;
        var var89: Float;
        var var93: Float;
        var var95: Int;
        var pf: Platform;
        var var103: Float;
        var var22: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.onDamage(a);
        if (this.life > 0 && !this.destroyed && a.source != null && Std.is(a.source, en.Hero)) {
            var aSource2: Entity = a.source;
            if (aSource2 == null) {
                var9 = 99999.0;
            } else {
                if (aSource2 == null) {
                    var33 = 99999.0;
                } else {
                    var40 = this.cx + this.xr - (aSource2.cx + aSource2.xr);
                    var53 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aSource2.cy + aSource2.yr - 0.020833333333333332 * aSource2.hei);
                    var33 = var40 * var40 + var53 * var53;
                }
                var9 = Math.sqrt(var33);
            }
            var17 = var9 <= 9.0;
        } else {
            var17 = false;
        }
        if (var17) {
            var aSource3: Entity = a.source;
            var18 = aSource3.dir == ((this.cx + this.xr) * 24.0 < (aSource3.cx + aSource3.xr) * 24.0 ? -1 : 1);
        } else {
            var18 = false;
        }
        if (var18) {
            var aSource4: Entity = a.source;
            var aSource: Entity = a.source;
            if (aSource == null) {
                var75 = this.dir;
            } else {
                var75 = ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (aSource4.get_pf() == null) {
                var89 = 0.0;
            } else {
                var93 = aSource4.cx + aSource4.xr;
                if (var75 == -1) {
                    var95 = aSource4.get_pf().left;
                } else {
                    pf = aSource4.get_pf();
                    var95 = pf.left + pf.wid - 1 + 1;
                }
                var103 = var93 - var95;
                var89 = (var103 < 0.0 ? -var103 : var103);
            }
            var22 = var89 >= 3.0;
        } else {
            var22 = false;
        }
        if (var22) {
            var cd2: tool.Cooldown = this.cd;
            var var114: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2095054848);
            if (get2 == null || var114 >= get2.frames || !false) {
                if (var114 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var114;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2095054848, var114);
                        cd2.fastCheck.set(-2095054848, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        var var4: LevelMap;
        var var70: LevelMap;
        var cx2: Int;
        var var72: Int;
        var yr2: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var95: LevelMap;
        var var97: Int;
        var var98: Int;
        var aTarget5: Entity;
        var var120: Float;
        var var121: Float;
        var var128: Float;
        var var141: Float;
        var var34: Bool;
        var cd2: tool.Cooldown;
        var var153: Float;
        var var40: Bool;
        var var161: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var177: Bool;
        var pfCells: Array<Int>;
        var pf: Platform;
        var x: { function hasNext(): Bool; function next(): Int; };
        var x2: Int;
        var dh: tool.DecisionHelper;
        var dhElementsCount: Int;
        var var205: tool.DecisionHelper.DecisionElement;
        var dhElementsCount2: Int;
        var var237: Int;
        var var240: tool.DecisionHelper.DecisionElement;
        var dhElementsCount3: Int;
        var item2: Int;
        var var267: tool.DecisionHelper.DecisionElement;
        var dhElementsCount4: Int;
        var var301: Int;
        var var304: tool.DecisionHelper.DecisionElement;
        var x1: Null<Int>;
        var teleportTo2: tool.CPoint;
        var walkY2: Int;
        var aTarget6: Entity;
        var var338: Float;
        var var340: Float;
        var var350: Float;
        var var365: Float;
        var aTarget2: Entity;
        var var385: Bool;
        var aTarget7: Entity;
        var aTarget3: Entity;
        var var387: Int;
        var var402: Float;
        var var406: Float;
        var var409: Int;
        var pf2: Platform;
        var var418: Float;
        var var57: Bool;
        var var440: Float;
        var var442: Float;
        var var452: Float;
        var var466: Float;
        var var60: Bool;
        var aTarget8: Entity;
        var aTarget9: Entity;
        var var474: Int;
        var var487: Int;
        var var61: Bool;
        var aTarget10: Entity;
        var var511: Float;
        var var513: Float;
        var var523: Float;
        var var538: Float;
        var var544: Bool;
        var aTarget11: Entity;
        var dir2: Int;
        var var547: Int;
        var var560: Bool;
        var aTarget12: Entity;
        var var562: Int;
        var var577: Float;
        var var581: Float;
        var var585: Int;
        var pf3: Platform;
        var var594: Float;
        var aTarget4: en.Hero;
        var var629: Bool;
        var var641: Float;
        var var643: Float;
        var var653: Float;
        var var668: Float;
        var var674: Bool;
        var eCd: tool.Cooldown;
        var var682: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var aTarget13: Entity;
        var var711: Float;
        var var713: Float;
        var var723: Float;
        var var738: Float;
        var var744: Bool;
        var var757: Float;
        var aTarget14: Entity;
        var var763: Int;
        var var778: Float;
        var var782: Float;
        var var785: Int;
        var pf4: Platform;
        var var794: Float;
        var move2: tool.AutoMove;
        var pf5: Platform;
        var aTarget15: Entity;
        var var810: Int;
        var var824: Int;
        var pf6: Platform;
        if (this._level != null) {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            if (var4 != null) {
                if (this._level == null) {
                    var70 = null;
                } else {
                    var70 = this._level.map;
                }
                cx2 = this.cx;
                var72 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var70.wid || var72 < 0 || var72 >= var70.hei || var70.collisions[cx2 + var72 * var70.wid] & 1 != 0) {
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
                                var95 = null;
                            } else {
                                var95 = this._level.map;
                            }
                            var97 = this.cx;
                            var98 = this.cy;
                            var20 = var97 >= 0 && var97 < var95.wid && var98 >= 0 && var98 < var95.hei && var95.collisions[var97 + var98 * var95.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var95 = null;
                        } else {
                            var95 = this._level.map;
                        }
                        var97 = this.cx;
                        var98 = this.cy;
                        var20 = var97 >= 0 && var97 < var95.wid && var98 >= 0 && var98 < var95.hei && var95.collisions[var97 + var98 * var95.wid] & 512 != 0;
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
        if (var20 && super.get_pf() != null) {
            if (this.aTarget == null) {
                super.behaviour_platformPatrol();
            } else {
                if (super.canTeleportNow() && this.aTarget.get_pf() != null && super.get_pf() != this.aTarget.get_pf()) {
                    aTarget5 = this.aTarget;
                    if (aTarget5 == null) {
                        var120 = 99999.0;
                    } else {
                        if (aTarget5 == null) {
                            var121 = 99999.0;
                        } else {
                            var128 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                            var141 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                            var121 = var128 * var128 + var141 * var141;
                        }
                        var120 = Math.sqrt(var121);
                    }
                    var34 = var120 <= 40.0;
                } else {
                    var34 = false;
                }
                if (var34 && super.getOldSkill("teleport").isReady() && !this.cd.fastCheck.exists(-2097152000)) {
                    cd2 = this.cd;
                    var153 = 0.3 * this.cd.baseFps;
                    if (cd2.fastCheck.exists(-2092957696)) {
                        var40 = true;
                    } else {
                        var161 = Math.ffloor(var153 * 1000.0) / 1000.0;
                        get2 = cd2.fastCheck.get(-2092957696);
                        if (get2 == null || var161 >= get2.frames || !false) {
                            if (var161 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    cd2.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    cd2.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var161;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(-2092957696, var161);
                                    cd2.fastCheck.set(-2092957696, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        var40 = false;
                    }
                    var177 = !var40;
                } else {
                    var177 = false;
                }
                if (var177 && !super.moveBlocked()) {
                    pfCells = ([] : Array<Int>);
                    pf = this.aTarget.get_pf();
                    x = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
                    while (x.hasNext()) {
                        x2 = x.next();
                        pfCells.push(x2);
                    }
                    dh = new tool.DecisionHelper((cast pfCells : Array<Dynamic>));
                    dhElementsCount = dh.elementsCount;
                    for (var198 in 0...dhElementsCount) {
                        if (!dh.all[var198].out) {
                            var205 = dh.all[var198];
                            var205.score += (cast(dh.all[var198].item, Int) == this.aTarget.cx ? -10.0 : 0.0);
                        }
                    }
                    dhElementsCount2 = dh.elementsCount;
                    for (var221 in 0...dhElementsCount2) {
                        if (!dh.all[var221].out) {
                            var237 = (cast(dh.all[var221].item, Int) : Int) - this.aTarget.cx;
                            var240 = dh.all[var221];
                            var240.score += ((var237 < 0 ? -var237 : var237) < 3 ? -5.0 : 0.0);
                        }
                    }
                    dhElementsCount3 = dh.elementsCount;
                    for (var251 in 0...dhElementsCount3) {
                        if (!dh.all[var251].out) {
                            item2 = cast(dh.all[var251].item, Int);
                            var267 = dh.all[var251];
                            var267.score += (this.aTarget.dir == -1 && this.aTarget.cx < item2 || this.aTarget.dir == 1 && item2 < this.aTarget.cx ? 3.0 : 0.0);
                        }
                    }
                    dhElementsCount4 = dh.elementsCount;
                    for (var285 in 0...dhElementsCount4) {
                        if (!dh.all[var285].out) {
                            var301 = (cast(dh.all[var285].item, Int) : Int) - this.aTarget.cx;
                            var304 = dh.all[var285];
                            var304.score += -(var301 < 0 ? -var301 : var301);
                        }
                    }
                    x1 = dh.getBest();
                    if (x1 != null) {
                        if (this.teleportTo == null) {
                            this.teleportTo = new tool.CPoint(0, 0);
                        }
                        teleportTo2 = this.teleportTo;
                        walkY2 = this.aTarget.get_pf().walkY;
                        teleportTo2.cx = cast(x1, Int);
                        teleportTo2.cy = walkY2;
                        super.getOldSkill("teleport").prepare(null);
                    }
                }
                if (this.aTarget.get_pf() == super.get_pf()) {
                    if (!this.cd.fastCheck.exists(-2101346304) && !super.hasSkillCharging() && super.getOldSkill("crawl").isReady()) {
                        aTarget6 = this.aTarget;
                        if (aTarget6 == null) {
                            var338 = 99999.0;
                        } else {
                            if (aTarget6 == null) {
                                var340 = 99999.0;
                            } else {
                                var350 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                var365 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                                var340 = var350 * var350 + var365 * var365;
                            }
                            var338 = Math.sqrt(var340);
                        }
                        if (var338 <= 9.0) {
                            aTarget2 = this.aTarget;
                            var385 = aTarget2.dir == ((this.cx + this.xr) * 24.0 < (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1);
                        } else {
                            var385 = false;
                        }
                        if (var385) {
                            aTarget7 = this.aTarget;
                            aTarget3 = this.aTarget;
                            if (aTarget3 == null) {
                                var387 = this.dir;
                            } else {
                                var387 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (aTarget7.get_pf() == null) {
                                var402 = 0.0;
                            } else {
                                var406 = aTarget7.cx + aTarget7.xr;
                                if (var387 == -1) {
                                    var409 = aTarget7.get_pf().left;
                                } else {
                                    pf2 = aTarget7.get_pf();
                                    var409 = pf2.left + pf2.wid - 1 + 1;
                                }
                                var418 = var406 - var409;
                                var402 = (var418 < 0.0 ? -var418 : var418);
                            }
                            var57 = var402 >= 3.0;
                        } else {
                            var57 = false;
                        }
                        if (var57) {
                            if (this.cd.fastCheck.exists(-2095054848)) {
                                super.getOldSkill("crawl").prepare(null);
                            } else {
                                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 11511) : Array<en.mob.Ninja>)) {
                                    if (e != this) {
                                        if (e == null) {
                                            var440 = 99999.0;
                                        } else {
                                            if (e == null) {
                                                var442 = 99999.0;
                                            } else {
                                                var452 = this.cx + this.xr - (e.cx + e.xr);
                                                var466 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                                var442 = var452 * var452 + var466 * var466;
                                            }
                                            var440 = Math.sqrt(var442);
                                        }
                                        var60 = var440 <= 6.0;
                                    } else {
                                        var60 = false;
                                    }
                                    if (var60) {
                                        aTarget8 = this.aTarget;
                                        aTarget9 = this.aTarget;
                                        if (aTarget8 == null) {
                                            var474 = e.dir;
                                        } else {
                                            var474 = ((aTarget8.cx + aTarget8.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1);
                                        }
                                        if (aTarget9 == null) {
                                            var487 = this.dir;
                                        } else {
                                            var487 = ((aTarget9.cx + aTarget9.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                        }
                                        var61 = var474 == var487;
                                    } else {
                                        var61 = false;
                                    }
                                    if (var61) {
                                        super.getOldSkill("crawl").prepare(null);
                                        return;
                                    }
                                }
                            }
                        }
                    }
                    if (!this.cd.fastCheck.exists(538968064) && !super.hasSkillCharging()) {
                        aTarget10 = this.aTarget;
                        if (aTarget10 == null) {
                            var511 = 99999.0;
                        } else {
                            if (aTarget10 == null) {
                                var513 = 99999.0;
                            } else {
                                var523 = this.cx + this.xr - (aTarget10.cx + aTarget10.xr);
                                var538 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget10.cy + aTarget10.yr - 0.020833333333333332 * aTarget10.hei);
                                var513 = var523 * var523 + var538 * var538;
                            }
                            var511 = Math.sqrt(var513);
                        }
                        var544 = var511 <= 5.0;
                    } else {
                        var544 = false;
                    }
                    if (var544) {
                        aTarget11 = this.aTarget;
                        dir2 = this.dir;
                        if (aTarget11 == null) {
                            var547 = this.dir;
                        } else {
                            var547 = ((aTarget11.cx + aTarget11.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        var560 = dir2 == var547;
                    } else {
                        var560 = false;
                    }
                    if (var560) {
                        aTarget12 = this.aTarget;
                        if (aTarget12 == null) {
                            var562 = this.dir;
                        } else {
                            var562 = ((aTarget12.cx + aTarget12.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        if (super.get_pf() == null) {
                            var577 = 0.0;
                        } else {
                            var581 = this.cx + this.xr;
                            if (-var562 == -1) {
                                var585 = super.get_pf().left;
                            } else {
                                pf3 = super.get_pf();
                                var585 = pf3.left + pf3.wid - 1 + 1;
                            }
                            var594 = var581 - var585;
                            var577 = (var594 < 0.0 ? -var594 : var594);
                        }
                        if (var577 > 4.0 && super.getOldSkill("jumpBack").isReady()) {
                            if (Std.is(this.aTarget, en.Hero)) {
                                aTarget4 = (cast this.aTarget : en.Hero);
                                if (en.Hero.MAX_NEARBY_DIST < 5) {
                                    throw 'Cannot count nearby mobs at dist ${5} (max=${en.Hero.MAX_NEARBY_DIST})';
                                }
                                var629 = aTarget4.nearbyMobCounts[5] >= 3;
                            } else {
                                var629 = true;
                            }
                        } else {
                            var629 = false;
                        }
                        if (var629) {
                            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 11511) : Array<en.mob.Ninja>)) {
                                if (e != this) {
                                    if (e == null) {
                                        var641 = 99999.0;
                                    } else {
                                        if (e == null) {
                                            var643 = 99999.0;
                                        } else {
                                            var653 = this.cx + this.xr - (e.cx + e.xr);
                                            var668 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                            var643 = var653 * var653 + var668 * var668;
                                        }
                                        var641 = Math.sqrt(var643);
                                    }
                                    var674 = var641 <= 3.0;
                                } else {
                                    var674 = false;
                                }
                                if (var674) {
                                    eCd = e.cd;
                                    var682 = Math.ffloor(e.cd.baseFps * 1000.0) / 1000.0;
                                    get3 = eCd.fastCheck.get(538968064);
                                    if (get3 != null && var682 < get3.frames && false) {
                                        continue;
                                    }
                                    if (var682 <= 0.0 && get3 != null) {
                                        if (get3 != null) {
                                            eCd.cdList.remove(get3);
                                            get3.frames = 0.0;
                                            eCd.fastCheck.remove(get3.k);
                                        }
                                    } else {
                                        if (get3 != null) {
                                            get3.frames = var682;
                                        } else {
                                            cdInst2 = new tool.Cooldown.CdInst(538968064, var682);
                                            eCd.fastCheck.set(538968064, cdInst2);
                                            eCd.cdList.push(cdInst2);
                                        }
                                    }
                                }
                            }
                            super.getOldSkill("jumpBack").prepare(null);
                        }
                    }
                    if (!this.cd.fastCheck.exists(-2099249152)) {
                        aTarget13 = this.aTarget;
                        if (aTarget13 == null) {
                            var711 = 99999.0;
                        } else {
                            if (aTarget13 == null) {
                                var713 = 99999.0;
                            } else {
                                var723 = this.cx + this.xr - (aTarget13.cx + aTarget13.xr);
                                var738 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget13.cy + aTarget13.yr - 0.020833333333333332 * aTarget13.hei);
                                var713 = var723 * var723 + var738 * var738;
                            }
                            var711 = Math.sqrt(var713);
                        }
                        var744 = var711 <= 3.0;
                    } else {
                        var744 = true;
                    }
                    if (var744) {
                        super.lookAtDelayed(this.aTarget);
                        this.move.stop();
                    } else {
                        this.move.goto(this.aTarget.cx, this.aTarget.cy);
                    }
                } else {
                    var757 = this.cx - this.aTarget.cx;
                    if ((var757 < 0.0 ? -var757 : var757) <= 4.0) {
                        this.move.stop();
                    } else {
                        aTarget14 = this.aTarget;
                        if (aTarget14 == null) {
                            var763 = this.dir;
                        } else {
                            var763 = ((aTarget14.cx + aTarget14.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        if (super.get_pf() == null) {
                            var778 = 0.0;
                        } else {
                            var782 = this.cx + this.xr;
                            if (var763 == -1) {
                                var785 = super.get_pf().left;
                            } else {
                                pf4 = super.get_pf();
                                var785 = pf4.left + pf4.wid - 1 + 1;
                            }
                            var794 = var782 - var785;
                            var778 = (var794 < 0.0 ? -var794 : var794);
                        }
                        if (var778 <= 1.0) {
                            super.lookAtDelayed(this.aTarget);
                            super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                        } else {
                            move2 = this.move;
                            pf5 = super.get_pf();
                            aTarget15 = this.aTarget;
                            if (aTarget15 == null) {
                                var810 = this.dir;
                            } else {
                                var810 = ((aTarget15.cx + aTarget15.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (var810 == -1) {
                                var824 = pf5.left;
                            } else {
                                var824 = pf5.left + pf5.wid - 1;
                            }
                            pf6 = super.get_pf();
                            move2.goto(var824, pf6.walkY);
                        }
                    }
                }
            }
            return;
        }
    }

    public override function fixedUpdate(): Void {
        if (this.crawlX >= 0) {
            this.bdx = this.bdy = 0.0;
        }
        super.fixedUpdate();
        if (this.crawlX >= 0 && (super.moveBlocked() || super.isUnconscious())) {
            this.cancelCrawl();
        }
        if (this.crawlX >= 0) {
            if (this.cx == this.crawlX) {
                this.dx *= 0.5;
                super.lookAt(this.aTarget);
                this.cancelCrawl();
            } else {
                this.dx += 0.45 * (this.crawlX < this.cx ? -1 : 1);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Ninja.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Ninja.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var crawlX2: Int = this.crawlX;
        if (crawlX2 >= 0 && crawlX2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = crawlX2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), crawlX2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("crawlX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Ninja.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.crawlX = var8;
    }

    public static function __anon_28368(arg0: __ClosureCtx_13563, s: Float): Void {
        var var66: Int;
        (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; })._level.fx.entityTeleport(((switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).hei * 0.5, ((switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).teleportTo.cx + 0.5) * 24.0, ((switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).teleportTo.cy + 0.5) * 24.0, 9711313);
        var teleportToCx: Int = (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).teleportTo.cx;
        if ((switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).cx < teleportToCx) {
            var66 = 1;
        } else {
            var teleportToCx2: Int = (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).teleportTo.cx;
            if (teleportToCx2 < (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).cx) {
                var66 = -1;
            } else {
                var66 = (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).dir;
            }
        }
        var var74: Int = (var66 >= 0 ? 1 : -1);
        if ((switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).dir != var74) {
            (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).onDirChange(var74);
        }
        (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).dir = var74;
        (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).setPosCase((switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).teleportTo.cx, (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).teleportTo.cy, null, null);
        (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; })._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_tp.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).hei * 0.5, null, null, null);
        (switch (arg0) { case __ClosureCtx_13563.Ctx(_, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).interruptRunningEliteSkills();
    }
}
