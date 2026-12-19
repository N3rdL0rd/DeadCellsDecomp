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
        this.spr.get_anim().registerStateAnim("roll", 12, cast 3, () -> this.crawlX >= 0);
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
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("stun", 9, null, () -> this.cd.fastCheck.exists(555745280));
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
    });
        this.spr.get_anim().registerStateAnim("run", 4, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var anim5: AnimManager = this.spr.get_anim();
        var var104_src = ["land"];
        var var30: Array<String> = ["idle"];
        for (var104 in var104_src) {
            for (var108 in var30) {
                anim5.registerTransition(var104, var108, "rise", 1.0, false, null);
            }
        }
        anim5.registerTransition("stun", "idle", "stunIdle", null, null, null);
        anim5.onEnterFrame = function(f: Int) {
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
        this.sprScaleX = this.sprScaleY = 0.9 + Math.random() * 0.09999999999999998;
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
        if (this.crawlX >= 0) {
            dx = dy = 0.0;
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
            if (get2 == null || !(var81 < get2.frames) || !false) {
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
        if (get2 == null || !(var39 < get2.frames) || !false) {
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
        var s1: OldSkill = super.createOldSkill(inf4.id, (__lam0: Float) -> __anon_28368(__ClosureCtx_13563.Ctx(this, s), __lam0));
        s1.useSoundsFromMob(inf4);
        s1.setTimers(inf4.charge, inf4.coolDown, null);
        s1.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 9711313); };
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
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_tp_charge.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        super.onDamage(a);
        var var17: Bool;
        if (this.life > 0 && !this.destroyed && a.source != null && Std.is(a.source, en.Hero)) {
            var aSource2: Entity = a.source;
            var var9: Float;
            if (aSource2 == null) {
                var9 = 99999.0;
            } else {
                var var33: Float;
                if (aSource2 == null) {
                    var33 = 99999.0;
                } else {
                    var var40: Float;
                    var40 = this.cx + this.xr - (aSource2.cx + aSource2.xr);
                    var var53: Float;
                    var53 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aSource2.cy + aSource2.yr - 0.020833333333333332 * aSource2.hei);
                    var33 = var40 * var40 + var53 * var53;
                }
                var9 = Math.sqrt(var33);
            }
            var17 = var9 <= 9.0;
        } else {
            var17 = false;
        }
        var var18: Bool;
        if (var17) {
            var aSource3: Entity = a.source;
            var18 = aSource3.dir == ((this.cx + this.xr) * 24.0 < (aSource3.cx + aSource3.xr) * 24.0 ? -1 : 1);
        } else {
            var18 = false;
        }
        var var22: Bool;
        if (var18) {
            var aSource4: Entity = a.source;
            var aSource: Entity = a.source;
            var var75: Int;
            if (aSource == null) {
                var75 = this.dir;
            } else {
                var75 = ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var89: Float;
            if (aSource4.get_pf() == null) {
                var89 = 0.0;
            } else {
                var var93: Float;
                var93 = aSource4.cx + aSource4.xr;
                var var95: Int;
                if (var75 == -1) {
                    var95 = aSource4.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = aSource4.get_pf();
                    var95 = pf.left + pf.wid - 1 + 1;
                }
                var var103: Float;
                var103 = var93 - var95;
                var89 = (var103 < 0.0 ? -var103 : var103);
            }
            var22 = var89 >= 3.0;
        } else {
            var22 = false;
        }
        if (var22) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-2095054848, 2.0 * this.cd.baseFps, false);
        }
    }

    public override function behaviourAi(): Void {
        var var20: Bool;
        if (this._level != null) {
            var var4: LevelMap;
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            if (var4 != null) {
                var var70: LevelMap;
                if (this._level == null) {
                    var70 = null;
                } else {
                    var70 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var72: Int;
                var72 = this.cy + 1;
                var var95: LevelMap;
                var var97: Int;
                var var98: Int;
                if (cx2 < 0 || cx2 >= var70.wid || var72 < 0 || var72 >= var70.hei || var70.collisions[cx2 + var72 * var70.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var10: LevelMap;
                    if (this._level == null) {
                        var10 = null;
                    } else {
                        var10 = this._level.map;
                    }
                    var groundYr: Float;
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
                var var34: Bool;
                if (super.canTeleportNow() && this.aTarget.get_pf() != null && super.get_pf() != this.aTarget.get_pf()) {
                    var aTarget5: Entity;
                    aTarget5 = this.aTarget;
                    var var120: Float;
                    if (aTarget5 == null) {
                        var120 = 99999.0;
                    } else {
                        var var121: Float;
                        if (aTarget5 == null) {
                            var121 = 99999.0;
                        } else {
                            var var128: Float;
                            var128 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                            var var141: Float;
                            var141 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                            var121 = var128 * var128 + var141 * var141;
                        }
                        var120 = Math.sqrt(var121);
                    }
                    var34 = var120 <= 40.0;
                } else {
                    var34 = false;
                }
                if (var34 && super.getOldSkill("teleport").isReady() && !this.cd.fastCheck.exists(-2097152000) && !this.cd._hasSetS(-2092957696, 0.3, false) && !super.moveBlocked()) {
                    var pfCells: Array<Int>;
                    pfCells = ([] : Array<Int>);
                    var pf: Platform;
                    pf = this.aTarget.get_pf();
                    var x: { function hasNext(): Bool; function next(): Int; };
                    x = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
                    while (x.hasNext()) {
                        var x2: Int;
                        x2 = x.next();
                        pfCells.push(x2);
                    }
                    var dh: tool.DecisionHelper;
                    dh = new tool.DecisionHelper((cast pfCells : Array<Dynamic>));
                    var dhElementsCount: Int;
                    dhElementsCount = dh.elementsCount;
                    for (var198 in 0...dhElementsCount) {
                        if (!dh.all[var198].out) {
                            var var205: tool.DecisionHelper.DecisionElement;
                            var205 = dh.all[var198];
                            var205.score += (cast(dh.all[var198].item, Int) == this.aTarget.cx ? -10.0 : 0.0);
                        }
                    }
                    var dhElementsCount2: Int;
                    dhElementsCount2 = dh.elementsCount;
                    for (var221 in 0...dhElementsCount2) {
                        if (!dh.all[var221].out) {
                            var var237: Int;
                            var237 = (cast(dh.all[var221].item, Int) : Int) - this.aTarget.cx;
                            var var240: tool.DecisionHelper.DecisionElement;
                            var240 = dh.all[var221];
                            var240.score += ((var237 < 0 ? -var237 : var237) < 3 ? -5.0 : 0.0);
                        }
                    }
                    var dhElementsCount3: Int;
                    dhElementsCount3 = dh.elementsCount;
                    for (var251 in 0...dhElementsCount3) {
                        if (!dh.all[var251].out) {
                            var item2: Int;
                            item2 = cast(dh.all[var251].item, Int);
                            var var267: tool.DecisionHelper.DecisionElement;
                            var267 = dh.all[var251];
                            var267.score += (this.aTarget.dir == -1 && this.aTarget.cx < item2 || this.aTarget.dir == 1 && item2 < this.aTarget.cx ? 3.0 : 0.0);
                        }
                    }
                    var dhElementsCount4: Int;
                    dhElementsCount4 = dh.elementsCount;
                    for (var285 in 0...dhElementsCount4) {
                        if (!dh.all[var285].out) {
                            var var301: Int;
                            var301 = (cast(dh.all[var285].item, Int) : Int) - this.aTarget.cx;
                            var var304: tool.DecisionHelper.DecisionElement;
                            var304 = dh.all[var285];
                            var304.score += -(var301 < 0 ? -var301 : var301);
                        }
                    }
                    var x1: Null<Int>;
                    x1 = dh.getBest();
                    if (x1 != null) {
                        if (this.teleportTo == null) {
                            this.teleportTo = new tool.CPoint(0, 0);
                        }
                        var teleportTo2: tool.CPoint;
                        teleportTo2 = this.teleportTo;
                        var walkY2: Int;
                        walkY2 = this.aTarget.get_pf().walkY;
                        teleportTo2.cx = cast(x1, Int);
                        teleportTo2.cy = walkY2;
                        super.getOldSkill("teleport").prepare(null);
                    }
                }
                if (this.aTarget.get_pf() == super.get_pf()) {
                    if (!this.cd.fastCheck.exists(-2101346304) && !super.hasSkillCharging() && super.getOldSkill("crawl").isReady()) {
                        var aTarget6: Entity;
                        aTarget6 = this.aTarget;
                        var var338: Float;
                        if (aTarget6 == null) {
                            var338 = 99999.0;
                        } else {
                            var var340: Float;
                            if (aTarget6 == null) {
                                var340 = 99999.0;
                            } else {
                                var var350: Float;
                                var350 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                var var365: Float;
                                var365 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                                var340 = var350 * var350 + var365 * var365;
                            }
                            var338 = Math.sqrt(var340);
                        }
                        var var385: Bool;
                        if (var338 <= 9.0) {
                            var aTarget2: Entity;
                            aTarget2 = this.aTarget;
                            var385 = aTarget2.dir == ((this.cx + this.xr) * 24.0 < (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1);
                        } else {
                            var385 = false;
                        }
                        var var57: Bool;
                        if (var385) {
                            var aTarget7: Entity;
                            aTarget7 = this.aTarget;
                            var aTarget3: Entity;
                            aTarget3 = this.aTarget;
                            var var387: Int;
                            if (aTarget3 == null) {
                                var387 = this.dir;
                            } else {
                                var387 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            var var402: Float;
                            if (aTarget7.get_pf() == null) {
                                var402 = 0.0;
                            } else {
                                var var406: Float;
                                var406 = aTarget7.cx + aTarget7.xr;
                                var var409: Int;
                                if (var387 == -1) {
                                    var409 = aTarget7.get_pf().left;
                                } else {
                                    var pf2: Platform;
                                    pf2 = aTarget7.get_pf();
                                    var409 = pf2.left + pf2.wid - 1 + 1;
                                }
                                var var418: Float;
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
                                    var var60: Bool;
                                    if (e != this) {
                                        var var440: Float;
                                        if (e == null) {
                                            var440 = 99999.0;
                                        } else {
                                            var var442: Float;
                                            if (e == null) {
                                                var442 = 99999.0;
                                            } else {
                                                var var452: Float;
                                                var452 = this.cx + this.xr - (e.cx + e.xr);
                                                var var466: Float;
                                                var466 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                                var442 = var452 * var452 + var466 * var466;
                                            }
                                            var440 = Math.sqrt(var442);
                                        }
                                        var60 = var440 <= 6.0;
                                    } else {
                                        var60 = false;
                                    }
                                    var var61: Bool;
                                    if (var60) {
                                        var aTarget8: Entity;
                                        aTarget8 = this.aTarget;
                                        var aTarget9: Entity;
                                        aTarget9 = this.aTarget;
                                        var var474: Int;
                                        if (aTarget8 == null) {
                                            var474 = e.dir;
                                        } else {
                                            var474 = ((aTarget8.cx + aTarget8.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1);
                                        }
                                        var var487: Int;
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
                    var var544: Bool;
                    if (!this.cd.fastCheck.exists(538968064) && !super.hasSkillCharging()) {
                        var aTarget10: Entity;
                        aTarget10 = this.aTarget;
                        var var511: Float;
                        if (aTarget10 == null) {
                            var511 = 99999.0;
                        } else {
                            var var513: Float;
                            if (aTarget10 == null) {
                                var513 = 99999.0;
                            } else {
                                var var523: Float;
                                var523 = this.cx + this.xr - (aTarget10.cx + aTarget10.xr);
                                var var538: Float;
                                var538 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget10.cy + aTarget10.yr - 0.020833333333333332 * aTarget10.hei);
                                var513 = var523 * var523 + var538 * var538;
                            }
                            var511 = Math.sqrt(var513);
                        }
                        var544 = var511 <= 5.0;
                    } else {
                        var544 = false;
                    }
                    var var560: Bool;
                    if (var544) {
                        var aTarget11: Entity;
                        aTarget11 = this.aTarget;
                        var dir2: Int;
                        dir2 = this.dir;
                        var var547: Int;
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
                        var aTarget12: Entity;
                        aTarget12 = this.aTarget;
                        var var562: Int;
                        if (aTarget12 == null) {
                            var562 = this.dir;
                        } else {
                            var562 = ((aTarget12.cx + aTarget12.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        var var577: Float;
                        if (super.get_pf() == null) {
                            var577 = 0.0;
                        } else {
                            var var581: Float;
                            var581 = this.cx + this.xr;
                            var var585: Int;
                            if (-var562 == -1) {
                                var585 = super.get_pf().left;
                            } else {
                                var pf3: Platform;
                                pf3 = super.get_pf();
                                var585 = pf3.left + pf3.wid - 1 + 1;
                            }
                            var var594: Float;
                            var594 = var581 - var585;
                            var577 = (var594 < 0.0 ? -var594 : var594);
                        }
                        var var629: Bool;
                        if (var577 > 4.0 && super.getOldSkill("jumpBack").isReady()) {
                            if (Std.is(this.aTarget, en.Hero)) {
                                var aTarget4: en.Hero;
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
                                var var674: Bool;
                                if (e != this) {
                                    var var641: Float;
                                    if (e == null) {
                                        var641 = 99999.0;
                                    } else {
                                        var var643: Float;
                                        if (e == null) {
                                            var643 = 99999.0;
                                        } else {
                                            var var653: Float;
                                            var653 = this.cx + this.xr - (e.cx + e.xr);
                                            var var668: Float;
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
                                    var eCd: tool.Cooldown;
                                    eCd = e.cd;
                                    var var682: Float;
                                    var682 = Math.ffloor(e.cd.baseFps * 1000.0) / 1000.0;
                                    var get3: tool.Cooldown.CdInst;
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
                                            var cdInst2: tool.Cooldown.CdInst;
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
                    var var744: Bool;
                    if (!this.cd.fastCheck.exists(-2099249152)) {
                        var aTarget13: Entity;
                        aTarget13 = this.aTarget;
                        var var711: Float;
                        if (aTarget13 == null) {
                            var711 = 99999.0;
                        } else {
                            var var713: Float;
                            if (aTarget13 == null) {
                                var713 = 99999.0;
                            } else {
                                var var723: Float;
                                var723 = this.cx + this.xr - (aTarget13.cx + aTarget13.xr);
                                var var738: Float;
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
                    var var757: Float;
                    var757 = this.cx - this.aTarget.cx;
                    if ((var757 < 0.0 ? -var757 : var757) <= 4.0) {
                        this.move.stop();
                    } else {
                        var aTarget14: Entity;
                        aTarget14 = this.aTarget;
                        var var763: Int;
                        if (aTarget14 == null) {
                            var763 = this.dir;
                        } else {
                            var763 = ((aTarget14.cx + aTarget14.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        var var778: Float;
                        if (super.get_pf() == null) {
                            var778 = 0.0;
                        } else {
                            var var782: Float;
                            var782 = this.cx + this.xr;
                            var var785: Int;
                            if (var763 == -1) {
                                var785 = super.get_pf().left;
                            } else {
                                var pf4: Platform;
                                pf4 = super.get_pf();
                                var785 = pf4.left + pf4.wid - 1 + 1;
                            }
                            var var794: Float;
                            var794 = var782 - var785;
                            var778 = (var794 < 0.0 ? -var794 : var794);
                        }
                        if (var778 <= 1.0) {
                            super.lookAtDelayed(this.aTarget);
                            super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                        } else {
                            var move2: tool.AutoMove;
                            move2 = this.move;
                            var pf5: Platform;
                            pf5 = super.get_pf();
                            var aTarget15: Entity;
                            aTarget15 = this.aTarget;
                            var var810: Int;
                            if (aTarget15 == null) {
                                var810 = this.dir;
                            } else {
                                var810 = ((aTarget15.cx + aTarget15.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            var var824: Int;
                            if (var810 == -1) {
                                var824 = pf5.left;
                            } else {
                                var824 = pf5.left + pf5.wid - 1;
                            }
                            var pf6: Platform;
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
        var var8: Int = __ctx.input.get(__ctx.inPos++);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.crawlX = var8;
    }

    public static function __anon_28368(arg0: __ClosureCtx_13563, s: Float): Void {
        (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; })._level.fx.entityTeleport(((switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).hei * 0.5, ((switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).teleportTo.cx + 0.5) * 24.0, ((switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).teleportTo.cy + 0.5) * 24.0, 9711313);
        var teleportToCx: Int = (switch (arg0) { case __ClosureCtx_13563.Ctx(__param, _): __param; }).teleportTo.cx;
        var var66: Int;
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
