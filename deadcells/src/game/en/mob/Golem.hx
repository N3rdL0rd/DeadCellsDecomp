// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_13081 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Golem);
}

class Golem extends en.Mob {
    public static var __eclids: Array<Int> = [10527, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Golem);

    public var tcx: Null<Int>;
    public var punchArea: tool.Area;
    public var isAngry: Bool;
    public var fxPunch: HSprite;
    public var orgues: Array<{ var e: HSprite; var s: Float; var t: Float; }>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Golem", dmgTier, lifeTier);
        this.hei = 84.0;
        this.radius = 36.0;
        this.tcx = null;
        this.multGlobalCD = 0.5;
        super.setAffectResist(8, 0.5);
        this.isAngry = false;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Golem {
        var e: en.mob.Golem = new en.mob.Golem(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function setAngry(): Void {
        this.isAngry = true;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.setGlowColor(cast(this._infos.glowInnerColor, Int), 14025218, null, this.spr);
        this.initSkills();
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.orgues = ([] : Array<{ var e: HSprite; var s: Float; var t: Float; }>);
        var get2: SpriteLib = Assets.lib.get("atlas/golem.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/golem_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 11, null, function(): Bool {
        if (this.cd != null) {
            return this.cd.fastCheck.exists(46137344);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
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
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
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
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("Idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "Idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "Idle", "stunIdle", null, null, null);
        var var95: Null<Float> = 0.5;
        var var97: Null<Float> = 0.5;
        if (var97 == null) {
            var97 = 0.0;
        }
        if (var95 == null) {
            var95 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fxEnemy, "fxGolemPunch", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var95, Float);
        pivot2.centerFactorY = cast(var97, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.fxPunch = hSprite;
        this.fxPunch.get_anim().play("fxGolemPunch", null, null).loop(null);
        this.fxPunch.alpha = 0.0;
        this._level.scroller.addChildAt(this.fxPunch, this.curLayer + 1);
        if (this.isAngry) {
            this.setAngry();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var var20: (Void -> Float);
        var var22: ((Float) -> Void);
        super.onCooldownEnd(k, idx);
        if (k == "dashing") {
            this.spr.get_anim().stopWithStateAnims();
            super.lockAiS(super.getOldSkillInfos("megaPunch").lockAiAfter);
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1170210816);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            var tw2: Tweenie = this.tw;
            var var19: (Void -> Dynamic) = () -> this.fxPunch.alpha;
            if (var19 == null) {
                var20 = null;
            } else {
                var20 = () -> cast(var19(), Float);
            }
            var var21: ((Dynamic) -> Void) = (var1) -> this.fxPunch.alpha = cast(var1, Float);
            var22 = var21;
            tw2.create_(var20, var22, null, 0.0, null, 100.0);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.punchArea = new tool.Area(72.0, cast 48);
        this.punchArea.setRelativePos(this, this.punchArea.widPx * 0.5, 0.0);
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("megaPunch");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast(inf.props.distance, Float), 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        atk.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        return;
    };
        atk.dynOnCharging = (r) -> this._level.fx.chargePunchGolem(this.__uid, (this.cx + this.xr) * 24.0 - this.dir * 50, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 96.0, r, 15700282);
        atk.dynOnExecute = (__anon_27976).bind(__ClosureCtx_13081.Ctx(inf, atk, this), _);
        atk.canUse = () -> this.isOnScreen;
        if (this.isAngry) {
            var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("stunGround");
            var stunGroundAttack: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
            stunGroundAttack.addFrontRect(cast(inf1.props.range, Int), 3.0, null, null, null);
            stunGroundAttack.setTimers(inf1.charge, inf1.coolDown, null);
            stunGroundAttack.dynOnChargeStart = () -> {
        this.spr.get_anim().play("smashLoad", null, null).loop(null);
        stunGroundAttack.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
            stunGroundAttack.dynOnAttackAnim = () -> this.spr.get_anim().play("smash", null, null);
            stunGroundAttack.dynOnExecute = (inf) -> {
        var var6: LevelMap;
        var var47: en.mob.Golem;
        var cx2: Int;
        var var49: Int;
        var var50: en.mob.Golem;
        var cy2: Int;
        var var51: Int;
        var var13: LevelMap;
        var var70: Int;
        var cy3: Int;
        var var87: Bool;
        var var97: LevelMap;
        var var100: en.mob.Golem;
        var cx3: Int;
        var var102: Int;
        var var103: en.mob.Golem;
        var cy4: Int;
        var var106: Int;
        var var126: LevelMap;
        var var131: Int;
        var cy5: Int;
        var var151: Bool;
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var169: LevelMap;
        var var172: LevelMap;
        var o1Cx: Int;
        var var176: Int;
        var o1Yr: Float;
        var var196: LevelMap;
        var var23: Float;
        var var227: Bool;
        var var207: LevelMap;
        var var209: Int;
        var var210: Int;
        var propsStunTime: Float;
        for (i in 1...999) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var47 = this;
            cx2 = var47.cx;
            var49 = var47.cx + i;
            var50 = this;
            cy2 = var50.cy;
            var51 = var50.cy + 1;
            if (var49 < 0 || var49 >= var6.wid || var51 < 0 || var51 >= var6.hei || var6.collisions[var49 + var51 * var6.wid] & 1 != 0) {
                if (this._level == null) {
                    var13 = null;
                } else {
                    var13 = this._level.map;
                }
                var70 = this.cx + i;
                cy3 = this.cy;
                var87 = !(var70 < 0 || var70 >= var13.wid || cy3 < 0 || cy3 >= var13.hei || var13.collisions[var70 + cy3 * var13.wid] & 1 != 0);
            } else {
                var87 = false;
            }
            if (!var87) {
                break;
            }
            this.addOrgue(this.cx + i, this.cy);
        }
        for (i in 0...999) {
            if (this._level == null) {
                var97 = null;
            } else {
                var97 = this._level.map;
            }
            var100 = this;
            cx3 = var100.cx;
            var102 = var100.cx - i;
            var103 = this;
            cy4 = var103.cy;
            var106 = var103.cy + 1;
            if (var102 < 0 || var102 >= var97.wid || var106 < 0 || var106 >= var97.hei || var97.collisions[var102 + var106 * var97.wid] & 1 != 0) {
                if (this._level == null) {
                    var126 = null;
                } else {
                    var126 = this._level.map;
                }
                var131 = this.cx - i;
                cy5 = this.cy;
                var151 = !(var131 < 0 || var131 >= var126.wid || cy5 < 0 || cy5 >= var126.hei || var126.collisions[var131 + cy5 * var126.wid] & 1 != 0);
            } else {
                var151 = false;
            }
            if (!var151) {
                break;
            }
            this.addOrgue(this.cx - i, this.cy);
        }
        this._level.viewport.shakeS(0.0, 1.0, 1.0);
        if (this._team == null) {
            o = null;
        } else {
            var var162: tool.Team = this._team;
            o = var162.opponentsIterator.reset(var162);
        }
        while (o.hasNext()) {
            o1 = o.next();
            if (o1.get_pf() == this.get_pf()) {
                if (o1._level != null) {
                    if (o1._level == null) {
                        var169 = null;
                    } else {
                        var169 = o1._level.map;
                    }
                    if (var169 != null) {
                        if (o1._level == null) {
                            var172 = null;
                        } else {
                            var172 = o1._level.map;
                        }
                        o1Cx = o1.cx;
                        var176 = o1.cy + 1;
                        if (o1Cx < 0 || o1Cx >= var172.wid || var176 < 0 || var176 >= var172.hei || var172.collisions[o1Cx + var176 * var172.wid] & 1 != 0) {
                            o1Yr = o1.yr;
                            if (o1._level == null) {
                                var196 = null;
                            } else {
                                var196 = o1._level.map;
                            }
                            var23 = o1.xr;
                            var23 = var196.getGroundYr(o1.cx, o1.cy, o1.xr, o1.yr);
                            if (o1Yr >= var23 && o1.dy == 0.0) {
                                var227 = true;
                            } else {
                                if (!o1.ignoreSlopes && Math.abs(o1.dy) < 0.1) {
                                    if (o1._level == null) {
                                        var207 = null;
                                    } else {
                                        var207 = o1._level.map;
                                    }
                                    var209 = o1.cx;
                                    var210 = o1.cy;
                                    var227 = var209 >= 0 && var209 < var207.wid && var210 >= 0 && var210 < var207.hei && var207.collisions[var209 + var210 * var207.wid] & 512 != 0;
                                } else {
                                    var227 = false;
                                }
                            }
                        } else {
                            if (!o1.ignoreSlopes && Math.abs(o1.dy) < 0.1) {
                                if (o1._level == null) {
                                    var207 = null;
                                } else {
                                    var207 = o1._level.map;
                                }
                                var209 = o1.cx;
                                var210 = o1.cy;
                                var227 = var209 >= 0 && var209 < var207.wid && var210 >= 0 && var210 < var207.hei && var207.collisions[var209 + var210 * var207.wid] & 512 != 0;
                            } else {
                                var227 = false;
                            }
                        }
                    } else {
                        var227 = false;
                    }
                } else {
                    var227 = false;
                }
            } else {
                var227 = false;
            }
            if (var227) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, o1);
                if (a.isSuccess()) {
                    propsStunTime = cast(inf1.props.stunTime, Float);
                    o1.setAffectS(8, propsStunTime, true);
                }
            }
        }
        this.lockAiS(inf1.lockAiAfter);
        stunGroundAttack.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
            stunGroundAttack.canUse = () -> this.isOnScreen;
        }
        var inf11: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf11);
        atk1.addSurroundingCircle(inf11.radius);
        atk1.dynOnChargeStart = () -> atk1.playChargeSfx(null, null, false, 0.0, null);
        atk1.dynOnCharging = (atk) -> {
        var var11: Bool;
        var var12: Float;
        var cdInst: tool.Cooldown.CdInst;
        var var29: LevelMap;
        var var105: LevelMap;
        var cx2: Int;
        var var109: Int;
        var yr2: Float;
        var var32: LevelMap;
        var var37: Bool;
        var var137: LevelMap;
        var var139: Int;
        var var140: Int;
        var cd2: tool.Cooldown = this.cd;
        var var44: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-2053111808)) {
            var11 = true;
        } else {
            var12 = Math.ffloor(var44 * 1000.0);
            var12 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2053111808);
            if (get2 == null || var12 >= get2.frames || !false) {
                if (var12 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var12;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2053111808, var12);
                        cd2.fastCheck.set(-2053111808, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var11 = false;
        }
        if (!var11) {
            var nemesisTarget2: Entity = this.nemesisTarget;
            var nemesisTarget3: Entity = this.nemesisTarget;
            var fx2: Fx = this._level.fx;
            var var67: Float = this.cx + this.xr;
            var12 = this.cy;
            var12 += this.yr;
            var12 *= 24.0;
            var12 -= this.hei * 0.5;
            fx2.golemTpBolt(var67 * 24.0, var12, (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0, (nemesisTarget3.cy + nemesisTarget3.yr) * 24.0 - nemesisTarget3.hei * 0.5, 16715008, 16745984, atk, true, null);
        }
        this._level.fx.chargeCaster(this.nemesisTarget, atk, 16745984);
        var nemesisTarget4: Entity = this.nemesisTarget;
        if (nemesisTarget4._level != null) {
            if (nemesisTarget4._level == null) {
                var29 = null;
            } else {
                var29 = nemesisTarget4._level.map;
            }
            if (var29 != null) {
                if (nemesisTarget4._level == null) {
                    var105 = null;
                } else {
                    var105 = nemesisTarget4._level.map;
                }
                cx2 = nemesisTarget4.cx;
                var109 = nemesisTarget4.cy + 1;
                if (cx2 < 0 || cx2 >= var105.wid || var109 < 0 || var109 >= var105.hei || var105.collisions[cx2 + var109 * var105.wid] & 1 != 0) {
                    yr2 = nemesisTarget4.yr;
                    if (nemesisTarget4._level == null) {
                        var32 = null;
                    } else {
                        var32 = nemesisTarget4._level.map;
                    }
                    var12 = var32.getGroundYr(nemesisTarget4.cx, nemesisTarget4.cy, nemesisTarget4.xr, nemesisTarget4.yr);
                    if (yr2 >= var12 && nemesisTarget4.dy == 0.0) {
                        var37 = true;
                    } else {
                        if (!nemesisTarget4.ignoreSlopes && Math.abs(nemesisTarget4.dy) < 0.1) {
                            if (nemesisTarget4._level == null) {
                                var137 = null;
                            } else {
                                var137 = nemesisTarget4._level.map;
                            }
                            var139 = nemesisTarget4.cx;
                            var140 = nemesisTarget4.cy;
                            var37 = var139 >= 0 && var139 < var137.wid && var140 >= 0 && var140 < var137.hei && var137.collisions[var139 + var140 * var137.wid] & 512 != 0;
                        } else {
                            var37 = false;
                        }
                    }
                } else {
                    if (!nemesisTarget4.ignoreSlopes && Math.abs(nemesisTarget4.dy) < 0.1) {
                        if (nemesisTarget4._level == null) {
                            var137 = null;
                        } else {
                            var137 = nemesisTarget4._level.map;
                        }
                        var139 = nemesisTarget4.cx;
                        var140 = nemesisTarget4.cy;
                        var37 = var139 >= 0 && var139 < var137.wid && var140 >= 0 && var140 < var137.hei && var137.collisions[var139 + var140 * var137.wid] & 512 != 0;
                    } else {
                        var37 = false;
                    }
                }
            } else {
                var37 = false;
            }
        } else {
            var37 = false;
        }
        if (var37 && this.nemesisTarget.get_pf() == this.get_pf()) {
            atk1.interrupt();
        }
        return;
    };
        atk1.dynOnChargeComplete = () -> {
        var var59: CdInst;
        var viewport2: Viewport = this._level.viewport;
        var cd2: Cooldown = viewport2.cd;
        var var43: Float = Math.ffloor(0.5 * viewport2.cd.baseFps * 1000.0) / 1000.0;
        var var11: CdInst = cd2._getCdObject(226492416);
        if (var11 == null || var43 >= var11.frames || !false) {
            if (var43 <= 0.0) {
                if (var11 != null) {
                    cd2.cdList.remove(var11);
                    var11.frames = 0.0;
                    var11.cb = null;
                    cd2.fastCheck.remove(var11.k);
                }
            } else {
                cd2.fastCheck.set(226492416, true);
                if (var11 != null) {
                    var11.frames = var43;
                } else {
                    cd2.cdList.push(new CdInst(226492416, var43));
                }
            }
            if (null != null) {
                if (var43 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var59 = cd2._getCdObject(226492416);
                    if (var59 == null) {
                        throw 'cannot bind onComplete(${226492416}): cooldown ${226492416} isn\'t running';
                    }
                    var59.cb = null;
                }
            }
        }
        this.lockAiS(0.75);
        var nemesisTarget2: Entity = this.nemesisTarget;
        var nemesisTarget3: Entity = this.nemesisTarget;
        this._level.fx.entityTeleport((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0, (nemesisTarget3.cy + nemesisTarget3.yr) * 24.0 - nemesisTarget3.hei * 0.5, (cast(this.tcx, Int) : Int) * 24, this.cy * 24, 16737792);
        this.nemesisTarget.setPosCase(cast(this.tcx, Int), this.cy, null, null);
        this.lookAt(this.nemesisTarget);
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        this.tcx = null;
        return;
    };
        atk1.dynOnInterrupt = (r) -> this.tcx = null;
    }

    public function addOrgue(tcx: Int, tcy: Int): Void {
        var assetsFxEnemy: SpriteLib;
        var var22: ((Int) -> Int);
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get2: LibGroup;
        var frames2: Array<Dynamic>;
        var var13: Int;
        var var23: Null<Int>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var ePivot2: SpritePivot;
        var s: Float;
        var var80: Float;
        var n: Int = 5 + Std.random(2);
        for (i in 0...n) {
            assetsFxEnemy = Assets.fxEnemy;
            if (0 < 0 || !assetsFxEnemy.groups.exists("golemOrgue") || (assetsFxEnemy.groups.get("golemOrgue") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "golemOrgue";
            }
            var22 = (null == null ? Std.random : null);
            groups2 = assetsFxEnemy.groups;
            get2 = assetsFxEnemy.groups.get("golemOrgue");
            frames2 = get2.frames;
            var13 = get2.frames.length;
            var13 = var22(get2.frames.length);
            var23 = var13;
            if (var23 == null) {
                var23 = 0;
            }
            e = new HSprite(assetsFxEnemy, "golemOrgue", var23, null);
            if (null != null) {
                null.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 0.95;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
            e.posChanged = true;
            e.x = (tcx + 0.2 + 0.6 * i / n) * 24.0;
            e.posChanged = true;
            e.y = (tcy + 1) * 24;
            s = 0.5 + Math.random() * 0.5;
            var80 = s * 1.5;
            e.posChanged = true;
            e.scaleX = var80;
            e.posChanged = true;
            e.scaleY = var80;
            this.orgues.push(cast { e: e, s: s, t: -0.2 + Math.random() * 0.2 });
        }
    }

    public override function setAttackTarget(t: Entity): Void {
        super.setAttackTarget(t);
        if (t != null) {
            this.nemesisTarget = this._level.game.hero;
        }
    }

    public override function onStep(): Void {
        var var8: tool.Team.TeamIterator;
        var next2: Entity;
        var var12: Float;
        var var85: Float;
        var relativeTo2: Entity;
        var var116: Float;
        var relativeTo3: Entity;
        var var23: Bool;
        var var148: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var26: Bool;
        var var205: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var82: Bool;
        var var267: Float;
        var relativeTo8: Entity;
        var var293: Float;
        var relativeTo9: Entity;
        var var318: Bool;
        var var320: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var373: Bool;
        var var375: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var433: Float;
        var relativeTo14: Entity;
        var var449: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var491: Float;
        var var501: Float;
        var var529: Float;
        var relativeTo17: Entity;
        var var559: Float;
        var relativeTo18: Entity;
        var var587: Bool;
        var var590: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var645: Bool;
        var var648: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var createFromMob2: tool.atk.AttackData;
        var cd2: tool.Cooldown;
        var var723: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var744: Float;
        var var746: Float;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var tw2: Tweenie;
        var var43: (Void -> Dynamic);
        var var44: (Void -> Float);
        var var45: ((Dynamic) -> Void);
        var var46: ((Float) -> Void);
        super.onStep();
        if (!this.cd.fastCheck.exists(1170210816)) {
            return;
        }
        if (this._team == null) {
            var8 = null;
        } else {
            var var51: tool.Team = this._team;
            var8 = var51.opponentsIterator.reset(var51);
        }
        while (var8.hasNext()) {
            next2 = var8.next();
            if (next2.isDodgingWithoutParry()) {
                continue;
            }
            if (next2 == null) {
                var12 = 99999.0;
            } else {
                var var62: Float = this.cx + this.xr - (next2.cx + next2.xr);
                var var75: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (next2.cy + next2.yr - 0.020833333333333332 * next2.hei);
                var12 = var62 * var62 + var75 * var75;
            }
            if (var12 <= 9.0) {
                var punchArea2: tool.Area = this.punchArea;
                if (next2.life > 0 && !next2.destroyed) {
                    if (next2.useRectHitbox) {
                        if (punchArea2.isCircle) {
                            if (punchArea2.relativeTo == null) {
                                var85 = punchArea2.x;
                            } else {
                                relativeTo2 = punchArea2.relativeTo;
                                var85 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            if (var85 >= (next2.cx + next2.xr) * 24.0 - next2.radius - punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (punchArea2.relativeTo == null) {
                                    var116 = punchArea2.x;
                                } else {
                                    relativeTo3 = punchArea2.relativeTo;
                                    var116 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                }
                                var23 = var116 < (next2.cx + next2.xr) * 24.0 + next2.radius + punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            if (var23) {
                                if (punchArea2.relativeTo == null) {
                                    var148 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = punchArea2.relativeTo;
                                        var148 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        relativeTo5 = punchArea2.relativeTo;
                                        var148 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var26 = var148 >= (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 - next2.hei * 0.5 - punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var26 = false;
                            }
                            if (var26) {
                                if (punchArea2.relativeTo == null) {
                                    var205 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = punchArea2.relativeTo;
                                        var205 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        relativeTo7 = punchArea2.relativeTo;
                                        var205 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var82 = var205 < (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 + next2.hei * 0.5 + punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var82 = false;
                            }
                        } else {
                            if (punchArea2.relativeTo == null) {
                                var267 = punchArea2.x;
                            } else {
                                relativeTo8 = punchArea2.relativeTo;
                                var267 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            if (var267 >= (next2.cx + next2.xr) * 24.0 - next2.radius - punchArea2.widPx * 0.5) {
                                if (punchArea2.relativeTo == null) {
                                    var293 = punchArea2.x;
                                } else {
                                    relativeTo9 = punchArea2.relativeTo;
                                    var293 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                }
                                var318 = var293 < (next2.cx + next2.xr) * 24.0 + next2.radius + punchArea2.widPx * 0.5;
                            } else {
                                var318 = false;
                            }
                            if (var318) {
                                if (punchArea2.relativeTo == null) {
                                    var320 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = punchArea2.relativeTo;
                                        var320 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        relativeTo11 = punchArea2.relativeTo;
                                        var320 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var373 = var320 >= (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 - next2.hei * 0.5 - punchArea2.heiPx * 0.5;
                            } else {
                                var373 = false;
                            }
                            if (var373) {
                                if (punchArea2.relativeTo == null) {
                                    var375 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = punchArea2.relativeTo;
                                        var375 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        relativeTo13 = punchArea2.relativeTo;
                                        var375 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var82 = var375 < (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 + next2.hei * 0.5 + punchArea2.heiPx * 0.5;
                            } else {
                                var82 = false;
                            }
                        }
                    } else {
                        if (punchArea2.isCircle) {
                            if (punchArea2.relativeTo == null) {
                                var433 = punchArea2.x;
                            } else {
                                relativeTo14 = punchArea2.relativeTo;
                                var433 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            if (punchArea2.relativeTo == null) {
                                var449 = punchArea2.y;
                            } else {
                                if (punchArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = punchArea2.relativeTo;
                                    var449 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                } else {
                                    relativeTo16 = punchArea2.relativeTo;
                                    var449 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + punchArea2.y;
                                }
                            }
                            var491 = (next2.cx + next2.xr) * 24.0;
                            var501 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5;
                            var82 = (var433 - var491) * (var433 - var491) + (var449 - var501) * (var449 - var501) <= (punchArea2.widPx / 24.0 * 24.0 * 0.5 + next2.radius) * (punchArea2.widPx / 24.0 * 24.0 * 0.5 + next2.radius);
                        } else {
                            if (punchArea2.relativeTo == null) {
                                var529 = punchArea2.x;
                            } else {
                                relativeTo17 = punchArea2.relativeTo;
                                var529 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            if ((next2.cx + next2.xr) * 24.0 >= var529 - punchArea2.widPx * 0.5 - next2.radius * 0.75) {
                                if (punchArea2.relativeTo == null) {
                                    var559 = punchArea2.x;
                                } else {
                                    relativeTo18 = punchArea2.relativeTo;
                                    var559 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                }
                                var587 = (next2.cx + next2.xr) * 24.0 < var559 + punchArea2.widPx * 0.5 + next2.radius * 0.75;
                            } else {
                                var587 = false;
                            }
                            if (var587) {
                                if (punchArea2.relativeTo == null) {
                                    var590 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = punchArea2.relativeTo;
                                        var590 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        relativeTo20 = punchArea2.relativeTo;
                                        var590 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var645 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 >= var590 - punchArea2.heiPx * 0.5 - next2.radius * 0.75;
                            } else {
                                var645 = false;
                            }
                            if (var645) {
                                if (punchArea2.relativeTo == null) {
                                    var648 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = punchArea2.relativeTo;
                                        var648 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        relativeTo22 = punchArea2.relativeTo;
                                        var648 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var82 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 < var648 + punchArea2.heiPx * 0.5 + next2.radius * 0.75;
                            } else {
                                var82 = false;
                            }
                        }
                    }
                } else {
                    var82 = false;
                }
                if (var82) {
                    next2.cancelVelocities();
                    createFromMob2 = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("megaPunch").power, null);
                    tool.atk.AttackUtils.hit(createFromMob2, next2);
                    if (!Std.is(next2, en.PerfectDodgeCollision)) {
                        if (next2.affects[3].length <= 0) {
                            cd2 = this.cd;
                            var723 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                            get2 = cd2.fastCheck.get(591396864);
                            if (get2 == null || var723 >= get2.frames || !false) {
                                if (var723 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        cd2.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        cd2.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var723;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(591396864, var723);
                                        cd2.fastCheck.set(591396864, cdInst);
                                        cd2.cdList.push(cdInst);
                                    }
                                }
                            }
                            super.get_mvWalk().cancelJump();
                            super.cancelVelocities();
                            var744 = this.dir * 2;
                            var746 = (createFromMob2.isSuccess() ? 1.0 : 0.3);
                            next2.bump(var744 * var746, -0.1, null);
                            this.spr.get_anim().stopWithStateAnims();
                            super.lockAiS(super.getOldSkillInfos("megaPunch").lockAiAfter);
                            cd3 = this.cd;
                            get3 = cd3.fastCheck.get(1170210816);
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                            tw2 = this.tw;
                            var43 = () -> this.fxPunch.alpha;
                            if (var43 == null) {
                                var44 = null;
                            } else {
                                var44 = () -> cast(var43(), Float);
                            }
                            var45 = (var1) -> this.fxPunch.alpha = cast(var1, Float);
                            var46 = var45;
                            tw2.create_(var44, var46, null, 0.0, null, 100.0);
                        }
                    }
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        var var61: Float;
        var var66: Float;
        var var79: Float;
        var var12: Bool;
        var var15: Int;
        var var14: Bool;
        var var20: LevelMap;
        var var105: LevelMap;
        var cx2: Int;
        var var109: Int;
        var yr2: Float;
        var var23: LevelMap;
        var groundYr: Float;
        var var29: Bool;
        var var136: LevelMap;
        var var138: Int;
        var var139: Int;
        var var159: LevelMap;
        var var190: Int;
        var pf: Platform;
        var var34: Bool;
        var var203: Int;
        var var35: Bool;
        var var206: Bool;
        var var214: LevelMap;
        var var220: Int;
        var cy3: Int;
        var var245: Int;
        var var254: Int;
        var var255: Platform;
        var var260: Bool;
        var var49: (Void -> Float);
        var var51: ((Float) -> Void);
        super.behaviourAi();
        if (this.nemesisTarget != null && !this.nemesisTarget.canBeDetected()) {
            this.nemesisTarget = null;
        }
        if (!this.isAngry && super.getLifeRatio() < 0.75) {
            this.setAngry();
        }
        if (this.nemesisTarget != null) {
            var nemesisTarget2: Entity = this.nemesisTarget;
            if (nemesisTarget2 == null) {
                var61 = 99999.0;
            } else {
                var66 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                var79 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei);
                var61 = var66 * var66 + var79 * var79;
            }
            var12 = var61 <= 9.0;
        } else {
            var12 = false;
        }
        if (var12 && this.move.hasTarget()) {
            this.move.stop();
        }
        if (this.nemesisTarget != null) {
            var nemesisTarget3: Entity = this.nemesisTarget;
            var dir2: Int = this.dir;
            if (nemesisTarget3 == null) {
                var15 = this.dir;
            } else {
                var15 = ((nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var14 = dir2 != var15;
        } else {
            var14 = false;
        }
        if (var14 && this.delayedVolte == null) {
            super.lookAtDelayed(this.nemesisTarget);
        }
        if (!super.hasSkillCharging() && super.getOldSkill("teleport").isReady() && this.nemesisTarget != null) {
            var nemesisTarget4: Entity = this.nemesisTarget;
            if (nemesisTarget4._level != null) {
                if (nemesisTarget4._level == null) {
                    var20 = null;
                } else {
                    var20 = nemesisTarget4._level.map;
                }
                if (var20 != null) {
                    if (nemesisTarget4._level == null) {
                        var105 = null;
                    } else {
                        var105 = nemesisTarget4._level.map;
                    }
                    cx2 = nemesisTarget4.cx;
                    var109 = nemesisTarget4.cy + 1;
                    if (cx2 < 0 || cx2 >= var105.wid || var109 < 0 || var109 >= var105.hei || var105.collisions[cx2 + var109 * var105.wid] & 1 != 0) {
                        yr2 = nemesisTarget4.yr;
                        if (nemesisTarget4._level == null) {
                            var23 = null;
                        } else {
                            var23 = nemesisTarget4._level.map;
                        }
                        groundYr = var23.getGroundYr(nemesisTarget4.cx, nemesisTarget4.cy, nemesisTarget4.xr, nemesisTarget4.yr);
                        if (yr2 >= groundYr && nemesisTarget4.dy == 0.0) {
                            var29 = true;
                        } else {
                            if (!nemesisTarget4.ignoreSlopes && Math.abs(nemesisTarget4.dy) < 0.1) {
                                if (nemesisTarget4._level == null) {
                                    var136 = null;
                                } else {
                                    var136 = nemesisTarget4._level.map;
                                }
                                var138 = nemesisTarget4.cx;
                                var139 = nemesisTarget4.cy;
                                var29 = var138 >= 0 && var138 < var136.wid && var139 >= 0 && var139 < var136.hei && var136.collisions[var138 + var139 * var136.wid] & 512 != 0;
                            } else {
                                var29 = false;
                            }
                        }
                    } else {
                        if (!nemesisTarget4.ignoreSlopes && Math.abs(nemesisTarget4.dy) < 0.1) {
                            if (nemesisTarget4._level == null) {
                                var136 = null;
                            } else {
                                var136 = nemesisTarget4._level.map;
                            }
                            var138 = nemesisTarget4.cx;
                            var139 = nemesisTarget4.cy;
                            var29 = var138 >= 0 && var138 < var136.wid && var139 >= 0 && var139 < var136.hei && var136.collisions[var138 + var139 * var136.wid] & 512 != 0;
                        } else {
                            var29 = false;
                        }
                    }
                } else {
                    var29 = false;
                }
            } else {
                var29 = false;
            }
        } else {
            var29 = false;
        }
        if (var29 && this.nemesisTarget.canBeDetected() && super.get_pf() != null && this.nemesisTarget.get_pf() != super.get_pf()) {
            if (this._level == null) {
                var159 = null;
            } else {
                var159 = this._level.map;
            }
            var var165: Int = this.cx + this.dir * 2;
            var cy2: Int = this.cy;
            if (!(var165 < 0 || var165 >= var159.wid || cy2 < 0 || cy2 >= var159.hei || var159.collisions[var165 + cy2 * var159.wid] & 1 != 0)) {
                if (this.dir == 1) {
                    var190 = this.cx + this.dir * 2;
                    pf = super.get_pf();
                    var34 = var190 < pf.left + pf.wid - 1;
                } else {
                    var34 = false;
                }
                if (!var34) {
                    if (this.dir == -1) {
                        var203 = this.cx + this.dir * 2;
                        var35 = super.get_pf().left < var203;
                    } else {
                        var35 = false;
                    }
                } else {
                    var35 = true;
                }
                var206 = var35;
            } else {
                var206 = false;
            }
            if (var206) {
                this.tcx = this.cx + this.dir * 2;
            } else {
                if (this._level == null) {
                    var214 = null;
                } else {
                    var214 = this._level.map;
                }
                var220 = this.cx - this.dir * 2;
                cy3 = this.cy;
                if (!(var220 < 0 || var220 >= var214.wid || cy3 < 0 || cy3 >= var214.hei || var214.collisions[var220 + cy3 * var214.wid] & 1 != 0)) {
                    if (this.dir == 1) {
                        var245 = this.cx + this.dir * 2;
                        if (super.get_pf().left >= var245) {
                            if (this.dir == -1) {
                                var254 = this.cx + this.dir * 2;
                                var255 = super.get_pf();
                                var260 = var254 < var255.left + var255.wid - 1;
                            } else {
                                var260 = false;
                            }
                        } else {
                            var260 = true;
                        }
                    } else {
                        if (this.dir == -1) {
                            var254 = this.cx + this.dir * 2;
                            var255 = super.get_pf();
                            var260 = var254 < var255.left + var255.wid - 1;
                        } else {
                            var260 = false;
                        }
                    }
                } else {
                    var260 = false;
                }
                if (var260) {
                    this.tcx = this.cx - this.dir * 2;
                }
            }
            if (this.tcx != null) {
                super.getOldSkill("teleport").prepare(null);
            }
        }
        if (this.cd.fastCheck.exists(1226833920) && (super.isUnconscious() || super.moveBlocked())) {
            this.spr.get_anim().stopWithStateAnims();
            super.lockAiS(super.getOldSkillInfos("megaPunch").lockAiAfter);
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1170210816);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            var tw2: Tweenie = this.tw;
            var var48: (Void -> Dynamic) = () -> this.fxPunch.alpha;
            if (var48 == null) {
                var49 = null;
            } else {
                var49 = () -> cast(var48(), Float);
            }
            var var50: ((Dynamic) -> Void) = (var1) -> this.fxPunch.alpha = cast(var1, Float);
            var51 = var50;
            tw2.create_(var49, var51, null, 0.0, null, 100.0);
        }
    }

    public override function dispose(): Void {
        var eE: HSprite;
        super.dispose();
        for (e in this.orgues) {
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.orgues = null;
        var fxPunch2: HSprite = this.fxPunch;
        if (fxPunch2 != null && fxPunch2.parent != null) {
            fxPunch2.parent.removeChild(fxPunch2);
        }
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var39: Float;
        var var11: Bool;
        var var60: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var76: Bool;
        var eE: HSprite;
        var scaleX2: Float;
        var var103: Float;
        var eE2: HSprite;
        var scaleY2: Float;
        var var113: Float;
        var eE3: HSprite;
        var scaleX3: Float;
        var var127: Float;
        var eE4: HSprite;
        var scaleY3: Float;
        var var139: Float;
        var eE5: HSprite;
        var scaleX4: Float;
        var var151: Float;
        var eE6: HSprite;
        var scaleY4: Float;
        var var161: Float;
        var eE7: HSprite;
        super.postUpdate();
        var fxPunch2: HSprite = this.fxPunch;
        fxPunch2.posChanged = true;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        fxPunch2.x = var4;
        fxPunch2.posChanged = true;
        if (this.spr != null) {
            var39 = this.spr.y;
        } else {
            var39 = (this.cy + this.yr) * 24.0;
        }
        fxPunch2.y = var39;
        var fxPunch3: HSprite = this.fxPunch;
        fxPunch3.posChanged = true;
        fxPunch3.scaleX = this.spr.scaleX;
        if (this.cd.fastCheck.exists(1170210816)) {
            var cd2: tool.Cooldown = this.cd;
            var var54: Float = 0.05 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-2051014656)) {
                var11 = true;
            } else {
                var60 = Math.ffloor(var54 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-2051014656);
                if (get2 == null || var60 >= get2.frames || !false) {
                    if (var60 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var60;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-2051014656, var60);
                            cd2.fastCheck.set(-2051014656, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var11 = false;
            }
            var76 = !var11;
        } else {
            var76 = false;
        }
        if (var76) {
            tool.OnionSkin.fromEntity(this, null, 16737792);
        }
        for (e in this.orgues) {
            e.e.set_visible(e.t >= 0.0);
            e.t += 0.01 * super.get_tmod();
            if (e.t < 0.4) {
                eE = e.e;
                eE.posChanged = true;
                scaleX2 = eE.scaleX;
                var103 = (e.s - e.e.scaleX) * 0.15;
                eE.scaleX = scaleX2 + var103;
                eE2 = e.e;
                eE2.posChanged = true;
                scaleY2 = eE2.scaleY;
                var113 = (e.s - e.e.scaleY) * 0.15;
                eE2.scaleY = scaleY2 + var113;
            } else {
                if (e.t >= 0.7 && e.t < 1.0) {
                    eE3 = e.e;
                    eE3.posChanged = true;
                    scaleX3 = eE3.scaleX;
                    var127 = e.s * 1.5 - e.e.scaleX;
                    eE3.scaleX = scaleX3 + var127 * 0.1;
                    eE4 = e.e;
                    eE4.posChanged = true;
                    scaleY3 = eE4.scaleY;
                    var139 = e.s * 1.5 - e.e.scaleY;
                    eE4.scaleY = scaleY3 + var139 * 0.1;
                } else {
                    eE5 = e.e;
                    eE5.posChanged = true;
                    scaleX4 = eE5.scaleX;
                    var151 = (0.0 - e.e.scaleX) * 0.25;
                    eE5.scaleX = scaleX4 + var151;
                    eE6 = e.e;
                    eE6.posChanged = true;
                    scaleY4 = eE6.scaleY;
                    var161 = (0.0 - e.e.scaleY) * 0.25;
                    eE6.scaleY = scaleY4 + var161;
                    if (e.e.scaleY <= 0.05) {
                        eE7 = e.e;
                        if (eE7 != null && eE7.parent != null) {
                            eE7.parent.removeChild(eE7);
                        }
                        this.orgues.remove(e);
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Golem.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Golem.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out6: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        if (this.tcx == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 1;
            var tcx2: Int = cast(this.tcx, Int);
            if (tcx2 >= 0 && tcx2 < 128) {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = tcx2;
            } else {
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                b5 = (@:privateAccess out5.b);
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), tcx2);
                @:privateAccess out6.pos += 4;
            }
        }
        var var55: Int = (this.isAngry ? 1 : 0);
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
            (@:privateAccess out7.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out7.b);
        var pos6: Int = (@:privateAccess out7.pos);
        @:privateAccess out7.pos = pos6 + 1;
        b6[pos6] = var55;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("tcx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("isAngry");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Golem.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var get2: Int = input2.get(inPos2);
        if (get2 == 0) {
            this.tcx = null;
        } else {
            var input3: haxe.io.Bytes = __ctx.input;
            var inPos3: Int = __ctx.inPos;
            var var14: Int = inPos3;
            __ctx.inPos = inPos3 + 1;
            var var16: Int = input3.get(inPos3);
            if (var16 == 128) {
                var16 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.tcx = var16;
        }
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.isAngry = input4.get(inPos4) != 0;
    }

    public static function __anon_27976(inf: __ClosureCtx_13081, atk: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var106: Float;
        var var35: (Void -> Float);
        var var37: ((Float) -> Void);
        var var40: tool.Team.TeamIterator;
        var next2: Entity;
        var var131: Float;
        var var168: Float;
        var relativeTo2: Entity;
        var var199: Float;
        var relativeTo3: Entity;
        var var52: Bool;
        var var231: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var54: Bool;
        var var290: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var165: Bool;
        var var352: Float;
        var relativeTo8: Entity;
        var var378: Float;
        var relativeTo9: Entity;
        var var403: Bool;
        var var405: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var458: Bool;
        var var460: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var518: Float;
        var relativeTo14: Entity;
        var var534: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var576: Float;
        var var586: Float;
        var var614: Float;
        var relativeTo17: Entity;
        var var644: Float;
        var relativeTo18: Entity;
        var var672: Bool;
        var var675: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var730: Bool;
        var var733: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var power2: Dynamic;
        var createFromMob2: tool.atk.AttackData;
        var cd4: tool.Cooldown;
        var var815: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var841: Float;
        var var843: Float;
        var var847: en.mob.Golem;
        var lockAiAfter3: Float;
        var cd5: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var tw4: Tweenie;
        var var870: (Void -> Dynamic);
        var var871: (Void -> Float);
        var var872: ((Dynamic) -> Void);
        var var873: ((Float) -> Void);
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).spr.get_anim().play("atk", null, null).loop(null).stopOnLastFrame();
        var cd3: tool.Cooldown = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd;
        var var72: Float = Math.ffloor(0.5 * (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1170210816);
        if (get3 == null || var72 >= get3.frames || !false) {
            if (var72 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var72;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1170210816, var72);
                    cd3.fastCheck.set(1170210816, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).get_mvWalk().hJump((switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).dir * cast((switch (inf) { case __ClosureCtx_13081.Ctx(__param, _, _): __param; }).props.distance, Float) * 1.5, 0.0, 3.0, false);
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).get_mvWalk().onEndJump = function() {
        var var20: (Void -> Float);
        var var22: ((Float) -> Void);
        var var1: en.mob.Golem = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; });
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).spr.get_anim().stopWithStateAnims();
        var lockAiAfter2: Float = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).getOldSkillInfos("megaPunch").lockAiAfter;
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).lockAiS(lockAiAfter2);
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1170210816);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var tw2: Tweenie = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).tw;
        var cdInst: (Void -> Dynamic) = () -> var1.fxPunch.alpha;
        if (cdInst == null) {
            var20 = null;
        } else {
            var20 = () -> cast(cdInst(), Float);
        }
        var var21: ((Dynamic) -> Void) = (__anon_27979).bind(var1, _);
        var22 = var21;
        tw2.create_(var20, var22, null, 0.0, null, 100.0);
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cancelVelocities();
    };
        var get4: tool.Cooldown.CdInst = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd.fastCheck.get(1170210816);
        var var105: en.mob.Golem = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; });
        if (get4 == null) {
            var106 = 0.0;
        } else {
            var106 = get4.frames;
        }
        var105.lockAiS(var106 / (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd.baseFps + cast((switch (inf) { case __ClosureCtx_13081.Ctx(__param, _, _): __param; }).props.duration, Float));
        (switch (inf) { case __ClosureCtx_13081.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var tw3: Tweenie = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).tw;
        var var34: (Void -> Dynamic) = () -> (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).fxPunch.alpha;
        if (var34 == null) {
            var35 = null;
        } else {
            var35 = () -> cast(var34(), Float);
        }
        var var36: ((Dynamic) -> Void) = (atk) -> (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).fxPunch.alpha = cast(atk, Float);
        var37 = var36;
        var _tween: Tween = Tweenie.inlineL357(tw3, var35, var37, null, 1.0, 100.0);
        if ((switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; })._team == null) {
            var40 = null;
        } else {
            var var125: tool.Team = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; })._team;
            var40 = var125.opponentsIterator.reset(var125);
        }
        while (var40.hasNext()) {
            next2 = var40.next();
            if (next2.isDodgingWithoutParry()) {
                continue;
            }
            if (next2 == null) {
                var131 = 99999.0;
            } else {
                var var141: Float = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).xr - (next2.cx + next2.xr);
                var var157: Float = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).yr - 0.020833333333333332 * (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).hei - (next2.cy + next2.yr - 0.020833333333333332 * next2.hei);
                var131 = var141 * var141 + var157 * var157;
            }
            if (var131 <= 9.0) {
                var punchArea2: tool.Area = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).punchArea;
                if (next2.life > 0 && !next2.destroyed) {
                    if (next2.useRectHitbox) {
                        if (punchArea2.isCircle) {
                            if (punchArea2.relativeTo == null) {
                                var168 = punchArea2.x;
                            } else {
                                relativeTo2 = punchArea2.relativeTo;
                                var168 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            if (var168 >= (next2.cx + next2.xr) * 24.0 - next2.radius - punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (punchArea2.relativeTo == null) {
                                    var199 = punchArea2.x;
                                } else {
                                    relativeTo3 = punchArea2.relativeTo;
                                    var199 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                }
                                var52 = var199 < (next2.cx + next2.xr) * 24.0 + next2.radius + punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var52 = false;
                            }
                            if (var52) {
                                if (punchArea2.relativeTo == null) {
                                    var231 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = punchArea2.relativeTo;
                                        var231 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        relativeTo5 = punchArea2.relativeTo;
                                        var231 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var54 = var231 >= (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 - next2.hei * 0.5 - punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var54 = false;
                            }
                            if (var54) {
                                if (punchArea2.relativeTo == null) {
                                    var290 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = punchArea2.relativeTo;
                                        var290 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        relativeTo7 = punchArea2.relativeTo;
                                        var290 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var165 = var290 < (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 + next2.hei * 0.5 + punchArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var165 = false;
                            }
                        } else {
                            if (punchArea2.relativeTo == null) {
                                var352 = punchArea2.x;
                            } else {
                                relativeTo8 = punchArea2.relativeTo;
                                var352 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            if (var352 >= (next2.cx + next2.xr) * 24.0 - next2.radius - punchArea2.widPx * 0.5) {
                                if (punchArea2.relativeTo == null) {
                                    var378 = punchArea2.x;
                                } else {
                                    relativeTo9 = punchArea2.relativeTo;
                                    var378 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                }
                                var403 = var378 < (next2.cx + next2.xr) * 24.0 + next2.radius + punchArea2.widPx * 0.5;
                            } else {
                                var403 = false;
                            }
                            if (var403) {
                                if (punchArea2.relativeTo == null) {
                                    var405 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = punchArea2.relativeTo;
                                        var405 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        relativeTo11 = punchArea2.relativeTo;
                                        var405 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var458 = var405 >= (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 - next2.hei * 0.5 - punchArea2.heiPx * 0.5;
                            } else {
                                var458 = false;
                            }
                            if (var458) {
                                if (punchArea2.relativeTo == null) {
                                    var460 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = punchArea2.relativeTo;
                                        var460 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        relativeTo13 = punchArea2.relativeTo;
                                        var460 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var165 = var460 < (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 + next2.hei * 0.5 + punchArea2.heiPx * 0.5;
                            } else {
                                var165 = false;
                            }
                        }
                    } else {
                        if (punchArea2.isCircle) {
                            if (punchArea2.relativeTo == null) {
                                var518 = punchArea2.x;
                            } else {
                                relativeTo14 = punchArea2.relativeTo;
                                var518 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            if (punchArea2.relativeTo == null) {
                                var534 = punchArea2.y;
                            } else {
                                if (punchArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = punchArea2.relativeTo;
                                    var534 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                } else {
                                    relativeTo16 = punchArea2.relativeTo;
                                    var534 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + punchArea2.y;
                                }
                            }
                            var576 = (next2.cx + next2.xr) * 24.0;
                            var586 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5;
                            var165 = (var518 - var576) * (var518 - var576) + (var534 - var586) * (var534 - var586) <= (punchArea2.widPx / 24.0 * 24.0 * 0.5 + next2.radius) * (punchArea2.widPx / 24.0 * 24.0 * 0.5 + next2.radius);
                        } else {
                            if (punchArea2.relativeTo == null) {
                                var614 = punchArea2.x;
                            } else {
                                relativeTo17 = punchArea2.relativeTo;
                                var614 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                            }
                            if ((next2.cx + next2.xr) * 24.0 >= var614 - punchArea2.widPx * 0.5 - next2.radius * 0.75) {
                                if (punchArea2.relativeTo == null) {
                                    var644 = punchArea2.x;
                                } else {
                                    relativeTo18 = punchArea2.relativeTo;
                                    var644 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + punchArea2.x * punchArea2.relativeTo.dir;
                                }
                                var672 = (next2.cx + next2.xr) * 24.0 < var644 + punchArea2.widPx * 0.5 + next2.radius * 0.75;
                            } else {
                                var672 = false;
                            }
                            if (var672) {
                                if (punchArea2.relativeTo == null) {
                                    var675 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = punchArea2.relativeTo;
                                        var675 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        relativeTo20 = punchArea2.relativeTo;
                                        var675 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var730 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 >= var675 - punchArea2.heiPx * 0.5 - next2.radius * 0.75;
                            } else {
                                var730 = false;
                            }
                            if (var730) {
                                if (punchArea2.relativeTo == null) {
                                    var733 = punchArea2.y;
                                } else {
                                    if (punchArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = punchArea2.relativeTo;
                                        var733 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - punchArea2.relativeTo.hei * 0.5 + punchArea2.y;
                                    } else {
                                        relativeTo22 = punchArea2.relativeTo;
                                        var733 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + punchArea2.y;
                                    }
                                }
                                var165 = (next2.cy + next2.yr) * 24.0 - next2.hei * 0.5 < var733 + punchArea2.heiPx * 0.5 + next2.radius * 0.75;
                            } else {
                                var165 = false;
                            }
                        }
                    }
                } else {
                    var165 = false;
                }
                if (var165) {
                    next2.cancelVelocities();
                    power2 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).getOldSkillInfos("megaPunch").power;
                    createFromMob2 = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }), power2, null);
                    tool.atk.AttackUtils.hit(createFromMob2, next2);
                    if (!Std.is(next2, en.PerfectDodgeCollision)) {
                        if (next2.affects[3].length <= 0) {
                            cd4 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd;
                            var815 = Math.ffloor(0.5 * (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd.baseFps * 1000.0) / 1000.0;
                            get5 = cd4.fastCheck.get(591396864);
                            if (get5 == null || var815 >= get5.frames || !false) {
                                if (var815 <= 0.0 && get5 != null) {
                                    if (get5 != null) {
                                        cd4.cdList.remove(get5);
                                        get5.frames = 0.0;
                                        cd4.fastCheck.remove(get5.k);
                                    }
                                } else {
                                    if (get5 != null) {
                                        get5.frames = var815;
                                    } else {
                                        cdInst2 = new tool.Cooldown.CdInst(591396864, var815);
                                        cd4.fastCheck.set(591396864, cdInst2);
                                        cd4.cdList.push(cdInst2);
                                    }
                                }
                            }
                            (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).get_mvWalk().cancelJump();
                            (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cancelVelocities();
                            var841 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).dir * 2;
                            var843 = (createFromMob2.isSuccess() ? 1.0 : 0.3);
                            next2.bump(var841 * var843, -0.1, null);
                            var847 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; });
                            (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).spr.get_anim().stopWithStateAnims();
                            lockAiAfter3 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).getOldSkillInfos("megaPunch").lockAiAfter;
                            (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).lockAiS(lockAiAfter3);
                            cd5 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).cd;
                            get6 = cd5.fastCheck.get(1170210816);
                            if (get6 != null) {
                                cd5.cdList.remove(get6);
                                get6.frames = 0.0;
                                cd5.fastCheck.remove(get6.k);
                            }
                            tw4 = (switch (inf) { case __ClosureCtx_13081.Ctx(_, _, __param): __param; }).tw;
                            var870 = () -> var847.fxPunch.alpha;
                            if (var870 == null) {
                                var871 = null;
                            } else {
                                var871 = () -> cast(var870(), Float);
                            }
                            var872 = (var1) -> var847.fxPunch.alpha = cast(var1, Float);
                            var873 = var872;
                            tw4.create_(var871, var873, null, 0.0, null, 100.0);
                        }
                    }
                }
            }
        }
    }

    public static function __anon_27979(arg0: en.mob.Golem, var1: Dynamic): Void {
        arg0.fxPunch.alpha = cast(var1, Float);
    }
}
