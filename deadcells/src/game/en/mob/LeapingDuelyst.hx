// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_13367;
class LeapingDuelyst extends en.Mob {
    public static var __eclids: Array<Int> = [15405, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.LeapingDuelyst);

    public var longJumpHitArea: tool.Area;
    public var curLongJumpPower: Dynamic;
    public var dodge: OldSkill;
    public var dodgeDist: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "LeapingDuelyst", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        super.setAffectResist(23, 0.5);
        super.setAffectResist(46, 0.5);
        super.setAffectResist(133, 0.15);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.LeapingDuelyst {
        var e: en.mob.LeapingDuelyst = new en.mob.LeapingDuelyst(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/leapingDuelyst.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/leapingDuelyst_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("jumpAtk", 11, null, () -> this.cd.fastCheck.exists(1226833920), true, null);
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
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
        this.spr.get_anim().registerStateAnim("land", 2, null, () -> this.dodge != null && this.dodge.chargeF > 0.0, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, 1.5, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump1");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast(inf.props.distance, Float) + 3.0, 3.0, null, null, null);
        atk.canUseOn = (e) -> this.get_pf() != null && e.get_pf() == this.get_pf();
        atk.dynOnExecute = (__anon_28206).bind(__ClosureCtx_13367.Ctx(inf, atk, this), _);
        atk.dynOnChargeStart = () -> {
        atk.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("jumpAtkLoad", null, null).loop(null);
        return;
    };
        this.longJumpHitArea = new tool.Area(24.0, null);
        this.longJumpHitArea.setRelativePos(this, this.longJumpHitArea.widPx / 24.0 * 24.0 * 0.5, 0.0);
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump2");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontCircle(inf1.radius, false, null);
        atk1.dynOnChargeStart = () -> {
        var var28: pr.Game;
        var curLevel2: pr.Level;
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk1.playChargeSfx(null, null, false, 0.0, null);
        if (ui.Console.ME.flags.exists("area")) {
            var var35: Null<Bool> = true;
            if (var35 == null) {
                var35 = false;
            }
            if (cast(var35, Bool)) {
                for (var23 in atk1.areas) {
                    var28 = pr.Game.ME;
                    curLevel2 = var28.curLevel;
                    var28.curLevel.fx.debugArea(var23, 16711680);
                }
            } else {
                if (atk1.chargeArea != null) {
                    pr.Game.ME.curLevel.fx.debugArea(atk1.chargeArea, 16711680);
                }
            }
        }
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var var18: Float;
        var var41: Int;
        var pf: Platform;
        var var53: Float;
        var var59: Float;
        var var65: Float;
        var var69: Int;
        var pf2: Platform;
        var var77: Float;
        this.cancelVelocities();
        this.spr.get_anim().play("atk", null, null);
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        var propsBump: Null<Float> = inf1.props.bump;
        var dir2: Int = this.dir;
        if (this.get_pf() == null) {
            var18 = 0.0;
        } else {
            var var38: Float = this.cx + this.xr;
            if (dir2 == -1) {
                var41 = this.get_pf().left;
            } else {
                pf = this.get_pf();
                var41 = pf.left + pf.wid - 1 + 1;
            }
            var var49: Float = var38 - var41;
            var18 = (var49 < 0.0 ? -var49 : var49);
        }
        if (var18 <= 1.0) {
            var53 = 0.0;
        } else {
            var dir3: Int = this.dir;
            if (this.get_pf() == null) {
                var59 = 0.0;
            } else {
                var65 = this.cx + this.xr;
                if (dir3 == -1) {
                    var69 = this.get_pf().left;
                } else {
                    pf2 = this.get_pf();
                    var69 = pf2.left + pf2.wid - 1 + 1;
                }
                var77 = var65 - var69;
                var59 = (var77 < 0.0 ? -var77 : var77);
            }
            var53 = (var59 <= 2.0 ? 0.5 : 1.0);
        }
        cast(propsBump, Float) * var53;
        this.shortCautiousJump(this.dir, cast(inf1.props.distance, Float), null);
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        var var20: pr.Game;
        var curLevel2: pr.Level;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var a: tool.atk.AttackData;
        var var79: Float;
        var cdInst: tool.Cooldown.CdInst;
        if (ui.Console.ME.flags.exists("area")) {
            var var8: Null<Bool> = true;
            if (var8 == null) {
                var8 = false;
            }
            if (cast(var8, Bool)) {
                for (var15 in atk1.areas) {
                    var20 = pr.Game.ME;
                    curLevel2 = var20.curLevel;
                    var20.curLevel.fx.debugArea(var15, 16711680);
                }
            } else {
                if (atk1.chargeArea != null) {
                    pr.Game.ME.curLevel.fx.debugArea(atk1.chargeArea, 16711680);
                }
            }
        }
        if (this._team == null) {
            e = null;
        } else {
            var var61: tool.Team = this._team;
            e = var61.opponentsIterator.reset(var61);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.life > 0 && !e1.destroyed) {
                var var68: en.mob.LeapingDuelyst = this;
                if (e1.canBeHitBy(var68) && atk1.getTouchingAreaFor(e1) != null) {
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, e1);
                    if (a.isSuccess()) {
                        var79 = cast(inf1.props.bump, Float) * this.dir;
                        e1.bump(var79, 0.0, null);
                    }
                }
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var var90: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2103443456);
        if (get2 == null || var90 >= get2.frames || !false) {
            if (var90 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var90;
                } else {
                    cdInst = new tool.Cooldown.CdInst(2103443456, var90);
                    cd2.fastCheck.set(2103443456, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this._level.fx.playEnmAnim("fxAtkLeapingDuelyst", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), null);
        var oldSkill: OldSkill = this.getOldSkill("jump3");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "jump3";
        }
        var var142: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var142, false, null);
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump3");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontCircle(inf2.radius, false, null);
        atk2.dynOnChargeStart = () -> {
        var var30: pr.Game;
        var curLevel2: pr.Level;
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        if (!this.moveBlocked()) {
            this.lookAt(this.aTarget);
        }
        atk2.playChargeSfx(null, null, false, 0.0, null);
        if (ui.Console.ME.flags.exists("area")) {
            var var40: Null<Bool> = true;
            if (var40 == null) {
                var40 = false;
            }
            if (cast(var40, Bool)) {
                for (var25 in atk2.areas) {
                    var30 = pr.Game.ME;
                    curLevel2 = var30.curLevel;
                    var30.curLevel.fx.debugArea(var25, 16711680);
                }
            } else {
                if (atk2.chargeArea != null) {
                    pr.Game.ME.curLevel.fx.debugArea(atk2.chargeArea, 16711680);
                }
            }
        }
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var var18: Float;
        var var41: Int;
        var pf: Platform;
        var var53: Float;
        var var59: Float;
        var var65: Float;
        var var69: Int;
        var pf2: Platform;
        var var77: Float;
        this.cancelVelocities();
        this.spr.get_anim().play("atk", null, null);
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        var propsBump: Null<Float> = inf2.props.bump;
        var dir2: Int = this.dir;
        if (this.get_pf() == null) {
            var18 = 0.0;
        } else {
            var var38: Float = this.cx + this.xr;
            if (dir2 == -1) {
                var41 = this.get_pf().left;
            } else {
                pf = this.get_pf();
                var41 = pf.left + pf.wid - 1 + 1;
            }
            var var49: Float = var38 - var41;
            var18 = (var49 < 0.0 ? -var49 : var49);
        }
        if (var18 <= 1.0) {
            var53 = 0.0;
        } else {
            var dir3: Int = this.dir;
            if (this.get_pf() == null) {
                var59 = 0.0;
            } else {
                var65 = this.cx + this.xr;
                if (dir3 == -1) {
                    var69 = this.get_pf().left;
                } else {
                    pf2 = this.get_pf();
                    var69 = pf2.left + pf2.wid - 1 + 1;
                }
                var77 = var65 - var69;
                var59 = (var77 < 0.0 ? -var77 : var77);
            }
            var53 = (var59 <= 2.0 ? 0.5 : 1.0);
        }
        cast(propsBump, Float) * var53;
        this.shortCautiousJump(this.dir, cast(inf2.props.distance, Float), null);
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        var var20: pr.Game;
        var curLevel2: pr.Level;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var a: tool.atk.AttackData;
        var var98: Float;
        if (ui.Console.ME.flags.exists("area")) {
            var var8: Null<Bool> = true;
            if (var8 == null) {
                var8 = false;
            }
            if (cast(var8, Bool)) {
                for (var15 in atk2.areas) {
                    var20 = pr.Game.ME;
                    curLevel2 = var20.curLevel;
                    var20.curLevel.fx.debugArea(var15, 16711680);
                }
            } else {
                if (atk2.chargeArea != null) {
                    pr.Game.ME.curLevel.fx.debugArea(atk2.chargeArea, 16711680);
                }
            }
        }
        this._level.fx.playEnmAnim("fxAtkLeapingDuelyst", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), null);
        if (this._team == null) {
            e = null;
        } else {
            var var77: tool.Team = this._team;
            e = var77.opponentsIterator.reset(var77);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.life > 0 && !e1.destroyed) {
                var var84: en.mob.LeapingDuelyst = this;
                if (e1.canBeHitBy(var84) && atk2.getTouchingAreaFor(e1) != null) {
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, e1);
                    if (a.isSuccess()) {
                        var98 = cast(inf2.props.bump, Float) * this.dir;
                        e1.bump(var98, 0.0, null);
                    }
                }
            }
        }
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("dodge");
        this.dodgeDist = cast(inf3.props.distance, Float);
        this.dodge = super.createOldSkill(inf3.id, null);
        this.dodge.setTimers(inf3.charge, inf3.coolDown, null);
        this.dodge.useSoundsFromMob(inf3);
        this.dodge.dynOnExecute = function(_arg: Float) {
        var cdInst: tool.Cooldown.CdInst;
        if (!this.moveBlocked()) {
            var var26: Int = (-cast(this.dodge.data, Int) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var26) {
                this.onDirChange(var26);
            }
            this.dir = var26;
        }
        this.disableRepellingForS(1.0, true);
        this.shortCautiousJump(cast(this.dodge.data, Int), this.dodgeDist, null);
        var arg0Cd: tool.Cooldown = this.cd;
        var var39: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(2105540608);
        if (get2 == null || var39 >= get2.frames || !false) {
            if (var39 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var39;
                } else {
                    cdInst = new tool.Cooldown.CdInst(2105540608, var39);
                    arg0Cd.fastCheck.set(2105540608, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        this.leaveGrenade();
        this.dodge.playReleaseSfx(null, null, false, 0.0, null);
    };
    }

    public function leaveGrenade(): Void {
        var pivot2: SpritePivot;
        var var19: LibGroup;
        var var71: LibGroup;
        var var24: FrameData;
        var cdInst: tool.Cooldown.CdInst;
        var bdir: Int = this.dir;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("grenade");
        var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade(this);
        g.init();
        var gSpr: HSprite = g.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (gSpr.allocated && gSpr.lib != null) {
                gSpr.lib.removeChild(gSpr);
            }
            gSpr.lib = null;
            if (gSpr.allocated) {
                gSpr.lib.addChild(gSpr);
            }
            if (gSpr.pivot.isUndefined) {
                pivot2 = gSpr.pivot;
                pivot2.centerFactorX = gSpr.lib.defaultCenterX;
                pivot2.centerFactorY = gSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (gSpr.groupName != "duelystBomb") {
            gSpr.groupName = "duelystBomb";
        }
        if (!gSpr.destroyed && gSpr.lib != null && gSpr.groupName != null) {
            var lib3: SpriteLib = gSpr.lib;
            var groupName2: String = gSpr.groupName;
            if (groupName2 == null) {
                var19 = lib3.currentGroup;
            } else {
                var19 = lib3.groups.get(groupName2);
            }
            gSpr.group = var19;
            var lib2: SpriteLib = gSpr.lib;
            var groupName3: String = gSpr.groupName;
            if (groupName3 == null) {
                var71 = lib2.currentGroup;
            } else {
                var71 = lib2.groups.get(groupName3);
            }
            if (var71 == null) {
                var24 = null;
            } else {
                var24 = var71.frames[0];
            }
            gSpr.frameData = var24;
            if (gSpr.frameData == null) {
                throw 'Unknown frame: ${gSpr.groupName}(${0})';
            }
            if (gSpr.rawTile == null) {
                gSpr.rawTile = gSpr.lib.pages[gSpr.frameData.page].clone();
            } else {
                gSpr.rawTile.setTexture(gSpr.lib.pages[gSpr.frameData.page].innerTex);
            }
            if (gSpr.lastPage != gSpr.frameData.page && gSpr.onPageChange != null) {
                gSpr.onPageChange();
            }
            gSpr.lastPage = gSpr.frameData.page;
            gSpr.setFrame(0);
        } else {
            gSpr.setEmptyTexture();
        }
        var gCd: tool.Cooldown = g.cd;
        var var113: Float = Math.ffloor(cast(inf.props.triggerDelay, Float) * g.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = gCd.fastCheck.get(369098752);
        if (get2 == null || var113 >= get2.frames || !false) {
            if (var113 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    gCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    gCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var113;
                } else {
                    cdInst = new tool.Cooldown.CdInst(369098752, var113);
                    gCd.fastCheck.set(369098752, cdInst);
                    gCd.cdList.push(cdInst);
                }
            }
        }
        g.throwFree(this.dir * 0.1, -0.3);
        this._level.lAudio.playEventAt(hxd.Res.load(inf.sfxRelease).toSound(), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        g.onTrigger = () -> {
        var e: tool.Team.TeamIterator;
        var var26: Bool;
        var var25: LevelMap;
        var e1Cx: Int;
        var e1Cy: Int;
        var wid2: Int;
        var var137: en.gr.EnemyGrenade;
        var e1Cx2: Int;
        var var140: Int;
        var e1Cy2: Int;
        var sightCheckCase2: Bool;
        var var143: en.gr.EnemyGrenade;
        var e1Cx3: Int;
        var var146: Int;
        var e1Cy3: Int;
        var var151: Bool;
        var var152: Bool;
        var var153: en.gr.EnemyGrenade;
        var cx2: Int;
        var cx3: Float;
        var var156: en.gr.EnemyGrenade;
        var xr2: Float;
        var var163: Int;
        var var164: en.gr.EnemyGrenade;
        var cy2: Int;
        var cy3: Float;
        var var167: en.gr.EnemyGrenade;
        var yr2: Float;
        var var171: Float;
        var var172: en.gr.EnemyGrenade;
        var hei4: Float;
        var var179: Int;
        var e1Cx4: Int;
        var e1Cx5: Float;
        var e1Xr: Float;
        var var188: Int;
        var e1Cy4: Int;
        var e1Cy5: Float;
        var e1Yr: Float;
        var var193: Float;
        var e1Hei: Float;
        var var199: Int;
        var var200: Int;
        var var37: Int;
        var var38: Int;
        var var39: Int;
        var var202: LevelMap;
        var wid3: Int;
        var var221: Bool;
        var wid5: Int;
        var var29: LevelMap;
        var var45: Bool;
        var var288: LevelMap;
        var var290: Int;
        var wid6: Int;
        var var293: Int;
        var var48: Bool;
        var fastSpots2: Array<Dynamic>;
        var var49: SpotFlags;
        var var298: Int;
        var var304: LevelMap;
        var wid7: Int;
        var var326: Bool;
        var wid8: Int;
        var var43: LevelMap;
        var var52: Bool;
        var var395: LevelMap;
        var var397: Int;
        var wid9: Int;
        var var400: Int;
        var var53: Bool;
        var fastSpots3: Array<Dynamic>;
        var var405: SpotFlags;
        var var409: Int;
        var var414: Bool;
        var var417: Int;
        var var418: Int;
        var var420: Int;
        var var422: Int;
        var var423: Bool;
        var var424: Int;
        var var425: Int;
        var var426: Int;
        var var427: Int;
        var var429: Int;
        var var433: Int;
        var pivot2: Int;
        var var58: Int;
        var var434: Bool;
        var var60: Int;
        var var437: LevelMap;
        var wid4: Int;
        var var456: Bool;
        var wid10: Int;
        var var470: LevelMap;
        var var66: Bool;
        var var524: LevelMap;
        var var526: Int;
        var wid11: Int;
        var var529: Int;
        var lib3: Bool;
        var fastSpots4: Array<Dynamic>;
        var var534: SpotFlags;
        var var538: Int;
        var var544: Int;
        var var550: Int;
        var var553: LevelMap;
        var wid12: Int;
        var var575: Bool;
        var wid13: Int;
        var var589: LevelMap;
        var var644: Bool;
        var var646: LevelMap;
        var var648: Int;
        var wid14: Int;
        var var651: Int;
        var var654: Bool;
        var fastSpots5: Array<Dynamic>;
        var var657: SpotFlags;
        var var661: Int;
        var var667: Int;
        var var671: Int;
        var var672: Int;
        var var673: Int;
        var var674: Int;
        var groupName2: ((Int, Int) -> Bool);
        var var680: Int;
        var var681: Int;
        var var683: Int;
        var var685: Int;
        var var686: Bool;
        var var687: Int;
        var var688: Int;
        var var689: Int;
        var var690: Int;
        var var694: Int;
        var var698: Int;
        var var699: Int;
        var var700: Int;
        var var701: Bool;
        var var704: Int;
        var var708: Int;
        var var714: Int;
        var var718: Int;
        var var724: Float;
        var var725: en.gr.EnemyGrenade;
        var cx4: Int;
        var cx5: Float;
        var var728: en.gr.EnemyGrenade;
        var xr3: Float;
        var var732: Float;
        var var733: en.gr.EnemyGrenade;
        var cy4: Int;
        var cy5: Float;
        var var736: en.gr.EnemyGrenade;
        var yr3: Float;
        var var740: Float;
        var var741: en.gr.EnemyGrenade;
        var hei5: Float;
        var var745: Float;
        var e1Cx6: Int;
        var e1Cx7: Float;
        var e1Xr2: Float;
        var var751: Float;
        var e1Cy6: Int;
        var e1Cy7: Float;
        var e1Yr2: Float;
        var var757: Float;
        var e1Hei2: Float;
        var var759: Float;
        var var774: Bool;
        var var780: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var var787: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var var799: Float;
        var var88: String;
        var var84: Array<Float>;
        var var818: Float;
        var var827: Float;
        var var832: Float;
        var var845: Float;
        var var858: Float;
        var var876: Float;
        var var892: Float;
        var var900: Float;
        var var938: Float;
        var var940: Float;
        var var942: en.gr.EnemyGrenade;
        var cx6: Int;
        var cx7: Float;
        var var945: en.gr.EnemyGrenade;
        var xr4: Float;
        var var947: Float;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var952: Float;
        var var953: en.gr.EnemyGrenade;
        var cy6: Int;
        var cy7: Float;
        var var956: en.gr.EnemyGrenade;
        var yr4: Float;
        var var958: Float;
        var var959: en.gr.EnemyGrenade;
        var hei2: Float;
        var var961: Float;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var965: Float;
        var hei3: Float;
        var var967: Float;
        var intensityFromDist: Float;
        var var975: Float;
        var var977: Bool;
        var var980: en.gr.EnemyGrenade;
        var parent2: Entity;
        this._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, inf.radius * 24.0, 16711680, 2154421);
        if (this._team == null) {
            e = null;
        } else {
            var var112: tool.Team = this._team;
            e = var112.opponentsIterator.reset(var112);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.canBeHitBy(g)) {
                var lib2: Entity = g;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var26 = false;
                } else {
                    if (g._level == null) {
                        var25 = null;
                    } else {
                        var25 = g._level.map;
                    }
                    e1Cx = e1.cx;
                    e1Cy = e1.cy;
                    if (e1Cx >= 0 && e1Cx < var25.wid && e1Cy >= 0 && e1Cy < var25.hei) {
                        wid2 = var25.wid;
                        var26 = var25.collisions[e1Cx + e1Cy * var25.wid] & 1 != 0;
                    } else {
                        var26 = true;
                    }
                }
                if (var26) {
                    var137 = g;
                    e1Cx2 = e1.cx;
                    var140 = e1.cx - 1;
                    e1Cy2 = e1.cy;
                    sightCheckCase2 = var137.sightCheckCase(var140, e1.cy, false, null);
                    if (!sightCheckCase2) {
                        var143 = g;
                        e1Cx3 = e1.cx;
                        var146 = e1.cx + 1;
                        e1Cy3 = e1.cy;
                        var151 = var143.sightCheckCase(var146, e1.cy, false, null);
                    } else {
                        var151 = true;
                    }
                    var152 = var151;
                } else {
                    var153 = g;
                    cx2 = var153.cx;
                    cx3 = var153.cx;
                    var156 = g;
                    xr2 = var156.xr;
                    var163 = Std.int((cx3 + var156.xr) * 24.0 / 24.0);
                    var164 = g;
                    cy2 = var164.cy;
                    cy3 = var164.cy;
                    var167 = g;
                    yr2 = var167.yr;
                    var171 = (cy3 + var167.yr) * 24.0;
                    var172 = g;
                    hei4 = var172.hei;
                    var179 = Std.int((var171 - var172.hei * 0.5) / 24.0);
                    e1Cx4 = e1.cx;
                    e1Cx5 = e1.cx;
                    e1Xr = e1.xr;
                    var188 = Std.int((e1Cx5 + e1.xr) * 24.0 / 24.0);
                    e1Cy4 = e1.cy;
                    e1Cy5 = e1.cy;
                    e1Yr = e1.yr;
                    var193 = (e1Cy5 + e1.yr) * 24.0;
                    e1Hei = e1.hei;
                    var199 = Std.int((var193 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var200 = var163;
                        var37 = var179;
                        var38 = var188;
                        var39 = var199;
                        if (lib2._level == null) {
                            var202 = null;
                        } else {
                            var202 = lib2._level.map;
                        }
                        if (var163 >= 0 && var163 < var202.wid && var179 >= 0 && var179 < var202.hei) {
                            if (var163 >= 0 && var163 < var202.wid && var179 >= 0 && var179 < var202.hei) {
                                wid3 = var202.wid;
                                var221 = var202.collisions[var163 + var179 * var202.wid] & 1 != 0;
                            } else {
                                var221 = true;
                            }
                            if (var221) {
                                wid5 = var202.wid;
                                if (var202.collisions[var163 + var179 * var202.wid] & 4 == 0) {
                                    if (false) {
                                        if (lib2._level == null) {
                                            var29 = null;
                                        } else {
                                            var29 = lib2._level.map;
                                        }
                                        if (var163 >= 0 && var163 < var29.wid && var179 >= 0 && var179 < var29.hei) {
                                            if (var29.collisions[var163 + var179 * var29.wid] & 8 != 0) {
                                                if (var163 < 0 || var163 >= var29.wid || var179 + 1 < 0 || var179 + 1 >= var29.hei || var29.collisions[var163 + (var179 + 1) * var29.wid] & 1 != 0) {
                                                    var45 = var163 >= 0 && var163 < var29.wid && var179 - 1 >= 0 && var179 - 1 < var29.hei && var29.collisions[var163 + (var179 - 1) * var29.wid] & 512 != 0;
                                                } else {
                                                    var45 = true;
                                                }
                                            } else {
                                                var45 = false;
                                            }
                                        } else {
                                            var45 = false;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = true;
                                }
                            } else {
                                var45 = true;
                            }
                        } else {
                            if (false) {
                                if (lib2._level == null) {
                                    var29 = null;
                                } else {
                                    var29 = lib2._level.map;
                                }
                                if (var163 >= 0 && var163 < var29.wid && var179 >= 0 && var179 < var29.hei) {
                                    if (var29.collisions[var163 + var179 * var29.wid] & 8 != 0) {
                                        if (var163 < 0 || var163 >= var29.wid || var179 + 1 < 0 || var179 + 1 >= var29.hei || var29.collisions[var163 + (var179 + 1) * var29.wid] & 1 != 0) {
                                            var45 = var163 >= 0 && var163 < var29.wid && var179 - 1 >= 0 && var179 - 1 < var29.hei && var29.collisions[var163 + (var179 - 1) * var29.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        }
                        if (!var45) {
                            if (lib2._level == null) {
                                var288 = null;
                            } else {
                                var288 = lib2._level.map;
                            }
                            var290 = cast(null, Int);
                            wid6 = var288.wid;
                            var293 = var163 + var179 * var288.wid;
                            if (var293 >= var288.fastSpots.length) {
                                var48 = false;
                            } else {
                                fastSpots2 = var288.fastSpots;
                                var49 = var288.fastSpots[var293];
                                if (var49 != null) {
                                    if (var290 > 31) {
                                        var298 = var49.high;
                                    } else {
                                        var298 = var49.low;
                                    }
                                    var48 = var298 & 1 << var290 != 0;
                                } else {
                                    var48 = false;
                                }
                            }
                        } else {
                            var48 = true;
                        }
                        if (var48) {
                            if (lib2._level == null) {
                                var304 = null;
                            } else {
                                var304 = lib2._level.map;
                            }
                            if (var188 >= 0 && var188 < var304.wid && var199 >= 0 && var199 < var304.hei) {
                                if (var188 >= 0 && var188 < var304.wid && var199 >= 0 && var199 < var304.hei) {
                                    wid7 = var304.wid;
                                    var326 = var304.collisions[var188 + var199 * var304.wid] & 1 != 0;
                                } else {
                                    var326 = true;
                                }
                                if (var326) {
                                    wid8 = var304.wid;
                                    if (var304.collisions[var188 + var199 * var304.wid] & 4 == 0) {
                                        if (false) {
                                            if (lib2._level == null) {
                                                var43 = null;
                                            } else {
                                                var43 = lib2._level.map;
                                            }
                                            if (var188 >= 0 && var188 < var43.wid && var199 >= 0 && var199 < var43.hei) {
                                                if (var43.collisions[var188 + var199 * var43.wid] & 8 != 0) {
                                                    if (var188 < 0 || var188 >= var43.wid || var199 + 1 < 0 || var199 + 1 >= var43.hei || var43.collisions[var188 + (var199 + 1) * var43.wid] & 1 != 0) {
                                                        var52 = var188 >= 0 && var188 < var43.wid && var199 - 1 >= 0 && var199 - 1 < var43.hei && var43.collisions[var188 + (var199 - 1) * var43.wid] & 512 != 0;
                                                    } else {
                                                        var52 = true;
                                                    }
                                                } else {
                                                    var52 = false;
                                                }
                                            } else {
                                                var52 = false;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = true;
                                    }
                                } else {
                                    var52 = true;
                                }
                            } else {
                                if (false) {
                                    if (lib2._level == null) {
                                        var43 = null;
                                    } else {
                                        var43 = lib2._level.map;
                                    }
                                    if (var188 >= 0 && var188 < var43.wid && var199 >= 0 && var199 < var43.hei) {
                                        if (var43.collisions[var188 + var199 * var43.wid] & 8 != 0) {
                                            if (var188 < 0 || var188 >= var43.wid || var199 + 1 < 0 || var199 + 1 >= var43.hei || var43.collisions[var188 + (var199 + 1) * var43.wid] & 1 != 0) {
                                                var52 = var188 >= 0 && var188 < var43.wid && var199 - 1 >= 0 && var199 - 1 < var43.hei && var43.collisions[var188 + (var199 - 1) * var43.wid] & 512 != 0;
                                            } else {
                                                var52 = true;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                } else {
                                    var52 = false;
                                }
                            }
                            if (!var52) {
                                if (lib2._level == null) {
                                    var395 = null;
                                } else {
                                    var395 = lib2._level.map;
                                }
                                var397 = cast(null, Int);
                                wid9 = var395.wid;
                                var400 = var188 + var199 * var395.wid;
                                if (var400 >= var395.fastSpots.length) {
                                    var53 = false;
                                } else {
                                    fastSpots3 = var395.fastSpots;
                                    var405 = var395.fastSpots[var400];
                                    if (var405 != null) {
                                        if (var397 > 31) {
                                            var409 = var405.high;
                                        } else {
                                            var409 = var405.low;
                                        }
                                        var53 = var409 & 1 << var397 != 0;
                                    } else {
                                        var53 = false;
                                    }
                                }
                            } else {
                                var53 = true;
                            }
                            var414 = !var53;
                        } else {
                            var414 = true;
                        }
                        if (var414) {
                            var152 = false;
                        } else {
                            var417 = var199 - var179;
                            var418 = var188 - var163;
                            var420 = (var417 < 0 ? -var417 : var417);
                            var422 = (var418 < 0 ? -var418 : var418);
                            var423 = var420 > var422;
                            if (var420 > var422) {
                                var200 = var179;
                                var37 = var163;
                                var38 = var199;
                                var39 = var188;
                            }
                            if (var38 < var200) {
                                var424 = var200;
                                var200 = var38;
                                var38 = var424;
                                var425 = var37;
                                var37 = var39;
                                var39 = var425;
                            }
                            var426 = var38 - var200;
                            var427 = var39 - var37;
                            var429 = Math.floor((var39 - var37 < 0 ? -var427 : var427));
                            var433 = Math.floor(var426 / 2.0);
                            pivot2 = var37;
                            var58 = (var37 < var39 ? 1 : -1);
                            var434 = true;
                            if (var423) {
                                var60 = var38 + 1;
                                for (var435 in var200...var60) {
                                    if (lib2._level == null) {
                                        var437 = null;
                                    } else {
                                        var437 = lib2._level.map;
                                    }
                                    if (pivot2 >= 0 && pivot2 < var437.wid && var435 >= 0 && var435 < var437.hei) {
                                        if (pivot2 >= 0 && pivot2 < var437.wid && var435 >= 0 && var435 < var437.hei) {
                                            wid4 = var437.wid;
                                            var456 = var437.collisions[pivot2 + var435 * var437.wid] & 1 != 0;
                                        } else {
                                            var456 = true;
                                        }
                                        if (var456) {
                                            wid10 = var437.wid;
                                            if (var437.collisions[pivot2 + var435 * var437.wid] & 4 == 0) {
                                                if (false) {
                                                    if (lib2._level == null) {
                                                        var470 = null;
                                                    } else {
                                                        var470 = lib2._level.map;
                                                    }
                                                    if (pivot2 >= 0 && pivot2 < var470.wid && var435 >= 0 && var435 < var470.hei) {
                                                        if (var470.collisions[pivot2 + var435 * var470.wid] & 8 != 0) {
                                                            if (pivot2 < 0 || pivot2 >= var470.wid || var435 + 1 < 0 || var435 + 1 >= var470.hei || var470.collisions[pivot2 + (var435 + 1) * var470.wid] & 1 != 0) {
                                                                var66 = pivot2 >= 0 && pivot2 < var470.wid && var435 - 1 >= 0 && var435 - 1 < var470.hei && var470.collisions[pivot2 + (var435 - 1) * var470.wid] & 512 != 0;
                                                            } else {
                                                                var66 = true;
                                                            }
                                                        } else {
                                                            var66 = false;
                                                        }
                                                    } else {
                                                        var66 = false;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            } else {
                                                var66 = true;
                                            }
                                        } else {
                                            var66 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (lib2._level == null) {
                                                var470 = null;
                                            } else {
                                                var470 = lib2._level.map;
                                            }
                                            if (pivot2 >= 0 && pivot2 < var470.wid && var435 >= 0 && var435 < var470.hei) {
                                                if (var470.collisions[pivot2 + var435 * var470.wid] & 8 != 0) {
                                                    if (pivot2 < 0 || pivot2 >= var470.wid || var435 + 1 < 0 || var435 + 1 >= var470.hei || var470.collisions[pivot2 + (var435 + 1) * var470.wid] & 1 != 0) {
                                                        var66 = pivot2 >= 0 && pivot2 < var470.wid && var435 - 1 >= 0 && var435 - 1 < var470.hei && var470.collisions[pivot2 + (var435 - 1) * var470.wid] & 512 != 0;
                                                    } else {
                                                        var66 = true;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            } else {
                                                var66 = false;
                                            }
                                        } else {
                                            var66 = false;
                                        }
                                    }
                                    if (!var66) {
                                        if (lib2._level == null) {
                                            var524 = null;
                                        } else {
                                            var524 = lib2._level.map;
                                        }
                                        var526 = cast(null, Int);
                                        wid11 = var524.wid;
                                        var529 = pivot2 + var435 * var524.wid;
                                        if (var529 >= var524.fastSpots.length) {
                                            lib3 = false;
                                        } else {
                                            fastSpots4 = var524.fastSpots;
                                            var534 = var524.fastSpots[var529];
                                            if (var534 != null) {
                                                if (var526 > 31) {
                                                    var538 = var534.high;
                                                } else {
                                                    var538 = var534.low;
                                                }
                                                lib3 = var538 & 1 << var526 != 0;
                                            } else {
                                                lib3 = false;
                                            }
                                        }
                                    } else {
                                        lib3 = true;
                                    }
                                    if (!lib3) {
                                        var434 = false;
                                        break;
                                    }
                                    var544 = var433 - var429;
                                    var433 = var544;
                                    if (var544 < 0) {
                                        pivot2 += var58;
                                        var433 += var426;
                                    }
                                }
                            } else {
                                var550 = var38 + 1;
                                for (var551 in var200...var550) {
                                    if (lib2._level == null) {
                                        var553 = null;
                                    } else {
                                        var553 = lib2._level.map;
                                    }
                                    if (var551 >= 0 && var551 < var553.wid && pivot2 >= 0 && pivot2 < var553.hei) {
                                        if (var551 >= 0 && var551 < var553.wid && pivot2 >= 0 && pivot2 < var553.hei) {
                                            wid12 = var553.wid;
                                            var575 = var553.collisions[var551 + pivot2 * var553.wid] & 1 != 0;
                                        } else {
                                            var575 = true;
                                        }
                                        if (var575) {
                                            wid13 = var553.wid;
                                            if (var553.collisions[var551 + pivot2 * var553.wid] & 4 == 0) {
                                                if (false) {
                                                    if (lib2._level == null) {
                                                        var589 = null;
                                                    } else {
                                                        var589 = lib2._level.map;
                                                    }
                                                    if (var551 >= 0 && var551 < var589.wid && pivot2 >= 0 && pivot2 < var589.hei) {
                                                        if (var589.collisions[var551 + pivot2 * var589.wid] & 8 != 0) {
                                                            if (var551 < 0 || var551 >= var589.wid || pivot2 + 1 < 0 || pivot2 + 1 >= var589.hei || var589.collisions[var551 + (pivot2 + 1) * var589.wid] & 1 != 0) {
                                                                var644 = var551 >= 0 && var551 < var589.wid && pivot2 - 1 >= 0 && pivot2 - 1 < var589.hei && var589.collisions[var551 + (pivot2 - 1) * var589.wid] & 512 != 0;
                                                            } else {
                                                                var644 = true;
                                                            }
                                                        } else {
                                                            var644 = false;
                                                        }
                                                    } else {
                                                        var644 = false;
                                                    }
                                                } else {
                                                    var644 = false;
                                                }
                                            } else {
                                                var644 = true;
                                            }
                                        } else {
                                            var644 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (lib2._level == null) {
                                                var589 = null;
                                            } else {
                                                var589 = lib2._level.map;
                                            }
                                            if (var551 >= 0 && var551 < var589.wid && pivot2 >= 0 && pivot2 < var589.hei) {
                                                if (var589.collisions[var551 + pivot2 * var589.wid] & 8 != 0) {
                                                    if (var551 < 0 || var551 >= var589.wid || pivot2 + 1 < 0 || pivot2 + 1 >= var589.hei || var589.collisions[var551 + (pivot2 + 1) * var589.wid] & 1 != 0) {
                                                        var644 = var551 >= 0 && var551 < var589.wid && pivot2 - 1 >= 0 && pivot2 - 1 < var589.hei && var589.collisions[var551 + (pivot2 - 1) * var589.wid] & 512 != 0;
                                                    } else {
                                                        var644 = true;
                                                    }
                                                } else {
                                                    var644 = false;
                                                }
                                            } else {
                                                var644 = false;
                                            }
                                        } else {
                                            var644 = false;
                                        }
                                    }
                                    if (!var644) {
                                        if (lib2._level == null) {
                                            var646 = null;
                                        } else {
                                            var646 = lib2._level.map;
                                        }
                                        var648 = cast(null, Int);
                                        wid14 = var646.wid;
                                        var651 = var551 + pivot2 * var646.wid;
                                        if (var651 >= var646.fastSpots.length) {
                                            var654 = false;
                                        } else {
                                            fastSpots5 = var646.fastSpots;
                                            var657 = var646.fastSpots[var651];
                                            if (var657 != null) {
                                                if (var648 > 31) {
                                                    var661 = var657.high;
                                                } else {
                                                    var661 = var657.low;
                                                }
                                                var654 = var661 & 1 << var648 != 0;
                                            } else {
                                                var654 = false;
                                            }
                                        }
                                    } else {
                                        var654 = true;
                                    }
                                    if (!var654) {
                                        var434 = false;
                                        break;
                                    }
                                    var667 = var433 - var429;
                                    var433 = var667;
                                    if (var667 < 0) {
                                        pivot2 += var58;
                                        var433 += var426;
                                    }
                                }
                            }
                            var152 = var434;
                        }
                    } else {
                        var671 = var163;
                        var672 = var179;
                        var673 = var188;
                        var674 = var199;
                        if (false) {
                            groupName2 = g.isPositionEmptyWithoutOneWay;
                        } else {
                            groupName2 = g.isPositionEmpty;
                        }
                        if (groupName2(var163, var179) && groupName2(var188, var199)) {
                            var680 = var199 - var179;
                            var681 = var188 - var163;
                            var683 = (var680 < 0 ? -var680 : var680);
                            var685 = (var681 < 0 ? -var681 : var681);
                            var686 = var683 > var685;
                            if (var683 > var685) {
                                var671 = var179;
                                var672 = var163;
                                var673 = var199;
                                var674 = var188;
                            }
                            if (var673 < var671) {
                                var687 = var671;
                                var671 = var673;
                                var673 = var687;
                                var688 = var672;
                                var672 = var674;
                                var674 = var688;
                            }
                            var689 = var673 - var671;
                            var690 = var674 - var672;
                            var694 = Math.floor((var674 - var672 < 0 ? -var690 : var690));
                            var698 = Math.floor(var689 / 2.0);
                            var699 = var672;
                            var700 = (var672 < var674 ? 1 : -1);
                            var701 = true;
                            if (var686) {
                                var704 = var673 + 1;
                                for (var705 in var671...var704) {
                                    if (!groupName2(var699, var705)) {
                                        var701 = false;
                                        break;
                                    }
                                    var708 = var698 - var694;
                                    var698 = var708;
                                    if (var708 < 0) {
                                        var699 += var700;
                                        var698 += var689;
                                    }
                                }
                            } else {
                                var714 = var673 + 1;
                                for (var715 in var671...var714) {
                                    if (!groupName2(var715, var699)) {
                                        var701 = false;
                                        break;
                                    }
                                    var718 = var698 - var694;
                                    var698 = var718;
                                    if (var718 < 0) {
                                        var699 += var700;
                                        var698 += var689;
                                    }
                                }
                            }
                            var152 = var701;
                        } else {
                            var152 = false;
                        }
                    }
                }
            } else {
                var152 = false;
            }
            if (var152) {
                if (e1 == null) {
                    var724 = 99999.0;
                } else {
                    var725 = g;
                    cx4 = var725.cx;
                    cx5 = var725.cx;
                    var728 = g;
                    xr3 = var728.xr;
                    var732 = (cx5 + var728.xr) * 24.0;
                    var733 = g;
                    cy4 = var733.cy;
                    cy5 = var733.cy;
                    var736 = g;
                    yr3 = var736.yr;
                    var740 = (cy5 + var736.yr) * 24.0;
                    var741 = g;
                    hei5 = var741.hei;
                    var745 = var740 - var741.hei * 0.5;
                    e1Cx6 = e1.cx;
                    e1Cx7 = e1.cx;
                    e1Xr2 = e1.xr;
                    var751 = (e1Cx7 + e1.xr) * 24.0;
                    e1Cy6 = e1.cy;
                    e1Cy7 = e1.cy;
                    e1Yr2 = e1.yr;
                    var757 = (e1Cy7 + e1.yr) * 24.0;
                    e1Hei2 = e1.hei;
                    var759 = e1.hei * 0.5;
                    var724 = Math.sqrt((var732 - var751) * (var732 - var751) + (var745 - (var757 - var759)) * (var745 - (var757 - var759)));
                }
                var e1Radius: Float = e1.radius;
                var var769: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf;
                var radius2: Float = var769.radius;
                var774 = var724 <= e1Radius + var769.radius * 24.0;
            } else {
                var774 = false;
            }
            if (var774) {
                var var775: en.mob.LeapingDuelyst = this;
                var var776: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf;
                var power3: Dynamic = var776.power;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(var775, var776.power, null);
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    var780 = inf;
                    props2 = var780.props;
                    e1.bump(cast(var780.props.bump, Float) * bdir, -0.2, null);
                    var787 = inf;
                    props3 = var787.props;
                    e1.setAffectS(8, cast(var787.props.duration, Float), 0.0, null);
                }
            }
        }
        var radius3: Float = inf.radius;
        var power4: Dynamic = inf.power;
        if (power4 == null) {
            var799 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power4);
            switch (typeof2) {
                case TInt, TFloat:
                    var799 = cast(power4, Float);
                case TBool:
                    var799 = (cast(power4, Bool) == true ? 1.0 : 0.0);
                case TClass(var81):
                    if (var81 != hl.types.ArrayBase) {
                        if (var81 != String) {
                            var799 = 0.0;
                        } else {
                            if (power4 == null) {
                                var88 = null;
                            } else {
                                var88 = Std.string(power4);
                            }
                            var799 = cast(Std.parseInt("0x" + var88.substr(1, 999)), Int);
                        }
                    } else {
                        var84 = power4;
                        if (var84.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var818 = var84[0];
                                if (null == null) {
                                    var827 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var832 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var832;
                                    var827 = 0.9 + ((Std.int(var832) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var845 = var818 * var827;
                                if (Type.typeof(var84[0]) == Type.ValueType.TInt) {
                                    var858 = Std.int((var845 > 0.0 ? var845 + 0.5 : (var845 < 0.0 ? var845 - 0.5 : 0.0)));
                                } else {
                                    var858 = var845;
                                }
                                var799 = var858;
                            } else {
                                var799 = var84[0];
                            }
                        } else {
                            if (false) {
                                var799 = (var84[0] + var84[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var876 = var84[0];
                                    var799 = var876 + Math.random() * (var84[1] - var876);
                                } else {
                                    var892 = var84[0];
                                    var900 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var900;
                                    var799 = var892 + ((Std.int(var900) & 1073741823) : Int) % 10007 / 10007.0 * (var84[1] - var892);
                                }
                            }
                        }
                    }
                default:
                    var799 = 0.0;
            }
        }
        if (!(0.0 >= var799) && g._level != null) {
            for (var19 in g._level.listCurrentQuadElements) {
                if (var19 == null) {
                    var938 = 99999.0;
                } else {
                    if (var19 == null) {
                        var940 = 99999.0;
                    } else {
                        var942 = g;
                        cx6 = var942.cx;
                        cx7 = var942.cx;
                        var945 = g;
                        xr4 = var945.xr;
                        var947 = cx7 + var945.xr;
                        cx8 = var19.cx;
                        cx9 = var19.cx;
                        xr5 = var19.xr;
                        var952 = var947 - (cx9 + var19.xr);
                        var953 = g;
                        cy6 = var953.cy;
                        cy7 = var953.cy;
                        var956 = g;
                        yr4 = var956.yr;
                        var958 = cy7 + var956.yr;
                        var959 = g;
                        hei2 = var959.hei;
                        var961 = var958 - 0.020833333333333332 * var959.hei;
                        cy8 = var19.cy;
                        cy9 = var19.cy;
                        yr5 = var19.yr;
                        var965 = cy9 + var19.yr;
                        hei3 = var19.hei;
                        var967 = var965 - 0.020833333333333332 * var19.hei;
                        var940 = var952 * var952 + (var961 - var967) * (var961 - var967);
                    }
                    var938 = Math.sqrt(var940);
                }
                if (var938 < radius3) {
                    intensityFromDist = g.getIntensityFromDist(var19, radius3);
                    var975 = var799 * intensityFromDist;
                    if (var799 * intensityFromDist <= 0.0) {
                        continue;
                    }
                    var977 = true;
                    if (g.parent != null) {
                        var980 = g;
                        parent2 = var980.parent;
                        var977 = Std.is(var980.parent, en.Hero);
                    }
                    if (var977) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var975, null, var19);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, var975, null, var19);
                    }
                }
            }
        }
        return;
    };
    }

    public override function onLand(floors: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onLand(floors);
        if (this.cd.fastCheck.exists(1226833920)) {
            this.spr.get_anim().play("land", null, null);
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            super.cancelVelocities();
        }
        if (this.cd.fastCheck.exists(2107637760)) {
            var oldSkill: OldSkill = super.getOldSkill("jump2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "jump2";
            }
            super.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(2107637760);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
        }
        if (this.cd.fastCheck.exists(2105540608)) {
            var cd4: tool.Cooldown = this.cd;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(2105540608);
            if (get4 != null) {
                cd4.cdList.remove(get4);
                get4.frames = 0.0;
                cd4.fastCheck.remove(get4.k);
            }
            var d: Float = super.getOldSkillInfos("dodge").lockAiAfter;
            var cd5: tool.Cooldown = this.cd;
            var var77: Float = Math.ffloor(d * this.cd.baseFps * 1000.0) / 1000.0;
            var get5: tool.Cooldown.CdInst = cd5.fastCheck.get(65011712);
            if (get5 == null || var77 >= get5.frames || !false) {
                if (var77 <= 0.0 && get5 != null) {
                    if (get5 != null) {
                        cd5.cdList.remove(get5);
                        get5.frames = 0.0;
                        cd5.fastCheck.remove(get5.k);
                    }
                } else {
                    if (get5 != null) {
                        get5.frames = var77;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(65011712, var77);
                        cd5.fastCheck.set(65011712, cdInst);
                        cd5.cdList.push(cdInst);
                    }
                }
            }
            super.lockAiS(d);
        }
    }

    public override function behaviourAi(): Void {
        var var3: Bool;
        var aTarget2: Entity;
        var var8: Int;
        var var40: Float;
        var var43: Float;
        var var46: Int;
        var pf: Platform;
        var var53: Float;
        var var18: Bool;
        var aTarget3: Entity;
        var var58: Float;
        var var60: Float;
        var var69: Float;
        var var82: Float;
        var var22: Bool;
        var aTarget4: Entity;
        var dodge2: OldSkill;
        var var92: Int;
        var aTarget5: Entity;
        var var111: Int;
        var var126: Float;
        var var130: Float;
        var var134: Int;
        var pf2: Platform;
        var var143: Float;
        var var24: Bool;
        var aTarget6: Entity;
        var var148: Int;
        var var163: Float;
        var var167: Float;
        var var170: Int;
        var pf3: Platform;
        var var179: Float;
        var var25: Bool;
        var aTarget7: Entity;
        var var185: Float;
        var var187: Float;
        var var197: Float;
        var var212: Float;
        var var26: Bool;
        var aTarget8: Entity;
        var dodge3: OldSkill;
        var var222: Int;
        super.behaviourAi();
        if (this.queuedOldSkill == null) {
            var3 = false;
        } else {
            var3 = null == null || this.queuedOldSkill.a == null;
        }
        if (!var3) {
            if (this.aTarget != null && this.dodge.isReady()) {
                aTarget2 = this.aTarget;
                if (aTarget2 == null) {
                    var8 = this.dir;
                } else {
                    var8 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (super.get_pf() == null) {
                    var40 = 0.0;
                } else {
                    var43 = this.cx + this.xr;
                    if (-var8 == -1) {
                        var46 = super.get_pf().left;
                    } else {
                        pf = super.get_pf();
                        var46 = pf.left + pf.wid - 1 + 1;
                    }
                    var53 = var43 - var46;
                    var40 = (var53 < 0.0 ? -var53 : var53);
                }
                var18 = var40 >= 3.0;
            } else {
                var18 = false;
            }
            if (var18) {
                aTarget3 = this.aTarget;
                if (aTarget3 == null) {
                    var58 = 99999.0;
                } else {
                    if (aTarget3 == null) {
                        var60 = 99999.0;
                    } else {
                        var69 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var82 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        var60 = var69 * var69 + var82 * var82;
                    }
                    var58 = Math.sqrt(var60);
                }
                var22 = var58 <= this.dodgeDist * 0.4;
            } else {
                var22 = false;
            }
            if (var22) {
                aTarget4 = this.aTarget;
                dodge2 = this.dodge;
                if (aTarget4 == null) {
                    var92 = this.dir;
                } else {
                    var92 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                dodge2.prepare(-var92);
            }
            if (this.aTarget != null && this.dodge.isReady()) {
                aTarget5 = this.aTarget;
                if (aTarget5 == null) {
                    var111 = this.dir;
                } else {
                    var111 = ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (super.get_pf() == null) {
                    var126 = 0.0;
                } else {
                    var130 = this.cx + this.xr;
                    if (-var111 == -1) {
                        var134 = super.get_pf().left;
                    } else {
                        pf2 = super.get_pf();
                        var134 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var143 = var130 - var134;
                    var126 = (var143 < 0.0 ? -var143 : var143);
                }
                var24 = var126 <= 3.0;
            } else {
                var24 = false;
            }
            if (var24) {
                aTarget6 = this.aTarget;
                if (aTarget6 == null) {
                    var148 = this.dir;
                } else {
                    var148 = ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (super.get_pf() == null) {
                    var163 = 0.0;
                } else {
                    var167 = this.cx + this.xr;
                    if (var148 == -1) {
                        var170 = super.get_pf().left;
                    } else {
                        pf3 = super.get_pf();
                        var170 = pf3.left + pf3.wid - 1 + 1;
                    }
                    var179 = var167 - var170;
                    var163 = (var179 < 0.0 ? -var179 : var179);
                }
                var25 = var163 >= this.dodgeDist;
            } else {
                var25 = false;
            }
            if (var25) {
                aTarget7 = this.aTarget;
                if (aTarget7 == null) {
                    var185 = 99999.0;
                } else {
                    if (aTarget7 == null) {
                        var187 = 99999.0;
                    } else {
                        var197 = this.cx + this.xr - (aTarget7.cx + aTarget7.xr);
                        var212 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget7.cy + aTarget7.yr - 0.020833333333333332 * aTarget7.hei);
                        var187 = var197 * var197 + var212 * var212;
                    }
                    var185 = Math.sqrt(var187);
                }
                var26 = var185 <= this.dodgeDist * 0.4;
            } else {
                var26 = false;
            }
            if (var26) {
                aTarget8 = this.aTarget;
                dodge3 = this.dodge;
                if (aTarget8 == null) {
                    var222 = this.dir;
                } else {
                    var222 = ((aTarget8.cx + aTarget8.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                dodge3.prepare(var222);
            }
        }
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var var33: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var49: Bool;
        var var64: Bool;
        var var69: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var89: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(2105540608)) {
            var cd2: tool.Cooldown = this.cd;
            var var27: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(2109734912)) {
                var9 = true;
            } else {
                var33 = Math.ffloor(var27 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(2109734912);
                if (get2 == null || var33 >= get2.frames || !false) {
                    if (var33 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var33;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(2109734912, var33);
                            cd2.fastCheck.set(2109734912, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var49 = !var9;
        } else {
            var49 = false;
        }
        if (var49) {
            tool.OnionSkin.fromEntity(this, null, 7131810);
        }
        if (this.cd.fastCheck.exists(1226833920)) {
            var cd3: tool.Cooldown = this.cd;
            var var60: Float = 0.06 * this.cd.baseFps;
            if (cd3.fastCheck.exists(2111832064)) {
                var64 = true;
            } else {
                var69 = Math.ffloor(var60 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(2111832064);
                if (get3 == null || var69 >= get3.frames || !false) {
                    if (var69 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var69;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(2111832064, var69);
                            cd3.fastCheck.set(2111832064, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var64 = false;
            }
            var89 = !var64;
        } else {
            var89 = false;
        }
        if (var89) {
            tool.OnionSkin.fromEntity(this, null, 16711680);
        }
    }

    public override function fixedUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var16: LevelMap;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var var93: tool.Team;
        var e1: Entity;
        var longJumpHitArea2: tool.Area;
        var var106: Float;
        var relativeTo2: Entity;
        var var135: Float;
        var relativeTo3: Entity;
        var var33: Bool;
        var var166: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var36: Bool;
        var var225: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var103: Bool;
        var var287: Float;
        var relativeTo8: Entity;
        var var313: Float;
        var relativeTo9: Entity;
        var var338: Bool;
        var var340: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var393: Bool;
        var var395: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var453: Float;
        var relativeTo14: Entity;
        var var469: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var511: Float;
        var var521: Float;
        var var549: Float;
        var relativeTo17: Entity;
        var var579: Float;
        var relativeTo18: Entity;
        var var607: Bool;
        var var610: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var665: Bool;
        var var668: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var cd4: tool.Cooldown;
        var var731: Int;
        var cdBaseFps: Float;
        var var736: Bool;
        var var741: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var759: Bool;
        var a: tool.atk.AttackData;
        var cd5: tool.Cooldown;
        var get5: tool.Cooldown.CdInst;
        var var779: Float;
        var cd6: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1226833920)) {
            var cd2: tool.Cooldown = this.cd;
            var var57: Float = Math.ffloor(0.15 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2107637760);
            if (get2 == null || var57 >= get2.frames || !false) {
                if (var57 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var57;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2107637760, var57);
                        cd2.fastCheck.set(2107637760, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var lastStablePt2: tool.CPoint = this.lastStablePt;
            var cx2: Int = this.cx;
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.map;
            }
            var groundY: Int = var16.getGroundY(this.cx, this.cy);
            lastStablePt2.cx = cx2;
            lastStablePt2.cy = groundY;
            this._level.fx.tailLine(this, 16711680, 0.7, 3.0, null);
            if (super.isUnconscious() || super.moveBlocked()) {
                cd3 = this.cd;
                get3 = cd3.fastCheck.get(1226833920);
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            }
            if (this._team == null) {
                e = null;
            } else {
                var93 = this._team;
                e = var93.opponentsIterator.reset(var93);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1.life > 0 && !e1.destroyed) {
                    longJumpHitArea2 = this.longJumpHitArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (longJumpHitArea2.isCircle) {
                                if (longJumpHitArea2.relativeTo == null) {
                                    var106 = longJumpHitArea2.x;
                                } else {
                                    relativeTo2 = longJumpHitArea2.relativeTo;
                                    var106 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                }
                                if (var106 >= (e1.cx + e1.xr) * 24.0 - e1.radius - longJumpHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var135 = longJumpHitArea2.x;
                                    } else {
                                        relativeTo3 = longJumpHitArea2.relativeTo;
                                        var135 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                    }
                                    var33 = var135 < (e1.cx + e1.xr) * 24.0 + e1.radius + longJumpHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var33 = false;
                                }
                                if (var33) {
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var166 = longJumpHitArea2.y;
                                    } else {
                                        if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo4 = longJumpHitArea2.relativeTo;
                                            var166 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                        } else {
                                            relativeTo5 = longJumpHitArea2.relativeTo;
                                            var166 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + longJumpHitArea2.y;
                                        }
                                    }
                                    var36 = var166 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - longJumpHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var36 = false;
                                }
                                if (var36) {
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var225 = longJumpHitArea2.y;
                                    } else {
                                        if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo6 = longJumpHitArea2.relativeTo;
                                            var225 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                        } else {
                                            relativeTo7 = longJumpHitArea2.relativeTo;
                                            var225 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + longJumpHitArea2.y;
                                        }
                                    }
                                    var103 = var225 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + longJumpHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var103 = false;
                                }
                            } else {
                                if (longJumpHitArea2.relativeTo == null) {
                                    var287 = longJumpHitArea2.x;
                                } else {
                                    relativeTo8 = longJumpHitArea2.relativeTo;
                                    var287 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                }
                                if (var287 >= (e1.cx + e1.xr) * 24.0 - e1.radius - longJumpHitArea2.widPx * 0.5) {
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var313 = longJumpHitArea2.x;
                                    } else {
                                        relativeTo9 = longJumpHitArea2.relativeTo;
                                        var313 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                    }
                                    var338 = var313 < (e1.cx + e1.xr) * 24.0 + e1.radius + longJumpHitArea2.widPx * 0.5;
                                } else {
                                    var338 = false;
                                }
                                if (var338) {
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var340 = longJumpHitArea2.y;
                                    } else {
                                        if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo10 = longJumpHitArea2.relativeTo;
                                            var340 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                        } else {
                                            relativeTo11 = longJumpHitArea2.relativeTo;
                                            var340 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + longJumpHitArea2.y;
                                        }
                                    }
                                    var393 = var340 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - longJumpHitArea2.heiPx * 0.5;
                                } else {
                                    var393 = false;
                                }
                                if (var393) {
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var395 = longJumpHitArea2.y;
                                    } else {
                                        if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo12 = longJumpHitArea2.relativeTo;
                                            var395 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                        } else {
                                            relativeTo13 = longJumpHitArea2.relativeTo;
                                            var395 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + longJumpHitArea2.y;
                                        }
                                    }
                                    var103 = var395 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + longJumpHitArea2.heiPx * 0.5;
                                } else {
                                    var103 = false;
                                }
                            }
                        } else {
                            if (longJumpHitArea2.isCircle) {
                                if (longJumpHitArea2.relativeTo == null) {
                                    var453 = longJumpHitArea2.x;
                                } else {
                                    relativeTo14 = longJumpHitArea2.relativeTo;
                                    var453 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                }
                                if (longJumpHitArea2.relativeTo == null) {
                                    var469 = longJumpHitArea2.y;
                                } else {
                                    if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo15 = longJumpHitArea2.relativeTo;
                                        var469 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                    } else {
                                        relativeTo16 = longJumpHitArea2.relativeTo;
                                        var469 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + longJumpHitArea2.y;
                                    }
                                }
                                var511 = (e1.cx + e1.xr) * 24.0;
                                var521 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var103 = (var453 - var511) * (var453 - var511) + (var469 - var521) * (var469 - var521) <= (longJumpHitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (longJumpHitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (longJumpHitArea2.relativeTo == null) {
                                    var549 = longJumpHitArea2.x;
                                } else {
                                    relativeTo17 = longJumpHitArea2.relativeTo;
                                    var549 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                }
                                if ((e1.cx + e1.xr) * 24.0 >= var549 - longJumpHitArea2.widPx * 0.5 - e1.radius * 0.75) {
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var579 = longJumpHitArea2.x;
                                    } else {
                                        relativeTo18 = longJumpHitArea2.relativeTo;
                                        var579 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                    }
                                    var607 = (e1.cx + e1.xr) * 24.0 < var579 + longJumpHitArea2.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var607 = false;
                                }
                                if (var607) {
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var610 = longJumpHitArea2.y;
                                    } else {
                                        if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo19 = longJumpHitArea2.relativeTo;
                                            var610 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                        } else {
                                            relativeTo20 = longJumpHitArea2.relativeTo;
                                            var610 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + longJumpHitArea2.y;
                                        }
                                    }
                                    var665 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var610 - longJumpHitArea2.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    var665 = false;
                                }
                                if (var665) {
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var668 = longJumpHitArea2.y;
                                    } else {
                                        if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo21 = longJumpHitArea2.relativeTo;
                                            var668 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                        } else {
                                            relativeTo22 = longJumpHitArea2.relativeTo;
                                            var668 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + longJumpHitArea2.y;
                                        }
                                    }
                                    var103 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var668 + longJumpHitArea2.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var103 = false;
                                }
                            }
                        }
                    } else {
                        var103 = false;
                    }
                } else {
                    var103 = false;
                }
                if (var103) {
                    cd4 = this.cd;
                    var731 = 1728053248 | (e1.__uid & 2097151);
                    cdBaseFps = this.cd.baseFps;
                    if (cd4.fastCheck.exists(var731)) {
                        var736 = true;
                    } else {
                        var741 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                        get4 = cd4.fastCheck.get(var731);
                        if (get4 == null || var741 >= get4.frames || !false) {
                            if (var741 <= 0.0 && get4 != null) {
                                if (get4 != null) {
                                    cd4.cdList.remove(get4);
                                    get4.frames = 0.0;
                                    cd4.fastCheck.remove(get4.k);
                                }
                            } else {
                                if (get4 != null) {
                                    get4.frames = var741;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(var731, var741);
                                    cd4.fastCheck.set(var731, cdInst2);
                                    cd4.cdList.push(cdInst2);
                                }
                            }
                        }
                        var736 = false;
                    }
                    var759 = !var736;
                } else {
                    var759 = false;
                }
                if (var759 && !super.moveBlocked()) {
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, this.curLongJumpPower, null, e1);
                    if (a.isSuccess()) {
                        cd5 = this.cd;
                        get5 = cd5.fastCheck.get(1226833920);
                        if (get5 != null) {
                            cd5.cdList.remove(get5);
                            get5.frames = 0.0;
                            cd5.fastCheck.remove(get5.k);
                        }
                        var779 = this.dir * cast(super.getOldSkillInfos("jump1").props.bump, Float);
                        e1.bump(var779, -0.04, null);
                    } else {
                        if (a.hitResult == HitResult.Block) {
                            cd6 = this.cd;
                            get6 = cd6.fastCheck.get(1226833920);
                            if (get6 != null) {
                                cd6.cdList.remove(get6);
                                get6.frames = 0.0;
                                cd6.fastCheck.remove(get6.k);
                            }
                            super.get_mvWalk().cancelJump();
                            e1.bump(this.dir * 0.03, 0.0, null);
                        }
                    }
                }
            }
            if (!this.cd.fastCheck.exists(1226833920)) {
                this._level.fx.playEnmAnim("fxJumpAtkLandLeapingDuelyst", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, null, null, null);
                this.spr.get_anim().play("jumpAtkLand", null, null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.LeapingDuelyst.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.LeapingDuelyst.__clid;
    }

    public static function __anon_28206(inf: __ClosureCtx_13367, atk: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var power2: Dynamic = (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).getOldSkillInfos("jump1").power;
        (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).curLongJumpPower = power2;
        (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; })._level.fx.jumpFrom(((switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).yr) * 24.0, (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).dir, 16711680);
        var fx: HParticle = (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; })._level.fx.playAnimOld("fxAirDash", ((switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).yr) * 24.0, 1, 0.5, cast 1, false);
        fx.a = 0.4;
        var fxT: h2d.Tile = fx.t;
        fxT.dx = -Std.int(0.5 * fxT.width);
        fxT.dy = -Std.int(0.7 * fxT.height);
        fx.animXr = 0.5;
        fx.animYr = 0.7;
        (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).get_mvWalk().hJump((switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).dir * (cast((switch (inf) { case __ClosureCtx_13367.Ctx(__param, _, _): __param; }).props.distance, Float) + 3.0), 1.2, 2.5, false);
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).cd;
        var var112: Float = Math.ffloor((switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
        if (get2 == null || var112 >= get2.frames || !false) {
            if (var112 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var112;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1226833920, var112);
                    cd2.fastCheck.set(1226833920, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        (switch (inf) { case __ClosureCtx_13367.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }
}
