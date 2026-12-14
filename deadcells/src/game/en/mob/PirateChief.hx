// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
class PirateChief extends en.Mob {
    public static var __eclids: Array<Int> = [59545, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.PirateChief);

    public var hitArea: tool.Area;
    public var maxHitCounts: Int;
    public var hitCounts: Null<Int>;
    public var bashAtk: OldSkill;
    public var bombAtk: tool.skill.OldMobSkill;
    public var animPlayed: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.animPlayed = false;
        this.maxHitCounts = 0;
        super(lvl, x, y, "PirateChief", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 16.32;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.PirateChief {
        var e: en.mob.PirateChief = new en.mob.PirateChief(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function get_shootY(): Float {
        return super.get_shootY() + 10.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/pirate.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/pirate_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        var var32: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr2.posChanged = true;
        spr2.scaleX = var32;
        spr2.posChanged = true;
        spr2.scaleY = var32;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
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
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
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
        var var21: Bool;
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
            var arg0Dx: Float = this.dx;
            var21 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            var21 = false;
        }
        if (var21 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("idle", "bashLoad", "idleBashLoad", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        var cd3: tool.Cooldown;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var13: Float;
        var var31: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var55: Float;
        var var67: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onAffectChange(x, isActive);
        if (x == 133 && this.cd.fastCheck.exists(1923088384)) {
            if (isActive) {
                cd3 = this.cd;
                cd2 = this.cd;
                get2 = this.cd.fastCheck.get(1923088384);
                if (get2 == null) {
                    var13 = 0.0;
                } else {
                    var13 = get2.frames;
                }
                var31 = Math.ffloor(var13 / this.cd.baseFps / super.get_slowFactor() * cd2.baseFps * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(1923088384);
                if (get3 == null || var31 >= get3.frames || !false) {
                    if (var31 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var31;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1923088384, var31);
                            cd3.fastCheck.set(1923088384, cdInst);
                            cd3.cdList.push(cdInst);
                        }
                    }
                }
            } else {
                cd4 = this.cd;
                cd5 = this.cd;
                get4 = this.cd.fastCheck.get(1923088384);
                if (get4 == null) {
                    var55 = 0.0;
                } else {
                    var55 = get4.frames;
                }
                var67 = Math.ffloor(var55 / this.cd.baseFps * super.get_slowFactor() * cd5.baseFps * 1000.0) / 1000.0;
                get5 = cd4.fastCheck.get(1923088384);
                if (get5 == null || var67 >= get5.frames || !false) {
                    if (var67 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            cd4.cdList.remove(get5);
                            get5.frames = 0.0;
                            cd4.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var67;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1923088384, var67);
                            cd4.fastCheck.set(1923088384, cdInst2);
                            cd4.cdList.push(cdInst2);
                        }
                    }
                }
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.hitArea = new tool.Area(72.0, this.hei + 24.0);
        this.hitArea.setRelativePos(this, 48.0, -24.0);
        var announced: Array<Dynamic> = [false];
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("slash");
        this.maxHitCounts = cast(inf.props.count, Int);
        this.bashAtk = super.createOldSkill("slash", null);
        this.bashAtk.setTimers(inf.charge, inf.coolDown, null);
        this.bashAtk.hitFrame = inf.hitFrame;
        this.bashAtk.useSoundsFromMob(inf);
        this.bashAtk.dynOnChargeStart = () -> {
        var var1: Array<Dynamic> = announced;
        var1[0] = false;
        if (this.hitCounts == null) {
            this.spr.get_anim().play("bashLoad", null, null).loop(null);
            this.bashAtk.playChargeSfx(null, null, false, 0.0, null);
            this.hitCounts = 0;
        }
        if (this.aTarget != null) {
            this.lookAt(this.aTarget);
        }
        return;
    };
        this.bashAtk.dynOnCharging = (this_) -> {
        var var17: Float;
        var var11: Bool;
        var var6: Bool = announced[0];
        if (!var6) {
            var bashAtk2: OldSkill = this.bashAtk;
            if (bashAtk2.chargeF > 0.0) {
                var17 = bashAtk2.framesToSec(bashAtk2.chargeF);
            } else {
                var17 = 0.0;
            }
            var11 = var17 <= 0.32;
        } else {
            var11 = false;
        }
        if (var11) {
            var var19: Array<Dynamic> = announced;
            var19[0] = true;
            this._level.fx.attackAnnounce(this);
        }
        return;
    };
        this.bashAtk.dynOnAttackAnim = () -> this.spr.get_anim().play("bash", null, null).stopOnLastFrame();
        this.bashAtk.dynOnExecute = (this_) -> {
        var bashAtk2: OldSkill;
        var var33: Float;
        var var2: en.mob.PirateChief = this;
        var hitCounts2: Int = cast(var2.hitCounts, Int);
        var2.hitCounts = hitCounts2 + 1;
        this.doSlash();
        if (this.hitCounts != null) {
            var hitCounts3: Int = cast(this.hitCounts, Int);
            if (hitCounts3 < this.maxHitCounts) {
                this.bashAtk.resetCoolDown();
                this.bashAtk.prepare(null);
                bashAtk2 = this.bashAtk;
                if (bashAtk2.chargeF > 0.0) {
                    var33 = bashAtk2.chargeF - bashAtk2.secToFrames(0.45);
                    bashAtk2.chargeF = (var33 > 1.0 ? var33 : 1.0);
                }
            } else {
                this.hitCounts = null;
                this.lockAiS(inf.lockAiAfter);
                this.spr.get_anim().stopWithStateAnims();
            }
        } else {
            this.hitCounts = null;
            this.lockAiS(inf.lockAiAfter);
            this.spr.get_anim().stopWithStateAnims();
        }
        return;
    };
        this.bashAtk.dynOnInterrupt = function(r: Float) {
        this.hitCounts = null;
        this.spr.get_anim().stopWithStateAnims();
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("bomb");
        this.bombAtk = super.createOldMobSkill(inf1);
        var a: tool.Area = new tool.Area(cast(inf1.props.distance, Float) * 24.0, cast 240);
        a.setRelativePos(this, a.widPx * 0.5 + 96.0, a.heiPx * 0.5 - 72.0);
        this.bombAtk.areas.push(a);
        this.bombAtk.dynOnChargeStart = function() {
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var var33: Float = Math.ffloor((5.0 + Math.random() * 5.0) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(2118123520);
        if (get2 == null || var33 >= get2.frames || !false) {
            if (var33 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var33;
                } else {
                    cdInst = new tool.Cooldown.CdInst(2118123520, var33);
                    arg0Cd.fastCheck.set(2118123520, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        this.bombAtk.playChargeSfx(null, null, false, 0.0, null);
    };
        this.bombAtk.dynOnAttackAnim = () -> this.spr.get_anim().play("atk", null, null);
        this.bombAtk.dynOnExecute = (inf) -> {
        this.bump(-this.dir * 0.2, 0.0, null);
        this._level.viewport.shakeS(0.4, 0.0, 0.25);
        this._level.fx.bombPirateShot(this.get_shootX(), this.get_shootY() - 8.0, this.dir);
        var b: en.gr.RollingBomb = new en.gr.RollingBomb(this, cast(inf1.props.triggerDelay, Float), false, 0.25, cast 1);
        b.init();
        b.onTrigger = () -> this.explosion(inf1, b);
        this.bombAtk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
    }

    public override function reduceThreat(source: Entity, loss: Float): Void {
        var var16: Bool;
        var var12: LevelMap;
        var sourceCx: Int;
        var sourceCy: Int;
        var var91: Bool;
        var var98: Int;
        var var109: Int;
        var var118: Int;
        var var129: Int;
        var var130: Int;
        var var32: Int;
        var var33: Int;
        var var34: Int;
        var var132: LevelMap;
        var var19: LevelMap;
        var var40: Bool;
        var var218: LevelMap;
        var var220: Int;
        var var223: Int;
        var var43: Bool;
        var var44: SpotFlags;
        var var228: Int;
        var var234: LevelMap;
        var var38: LevelMap;
        var var47: Bool;
        var var325: LevelMap;
        var var327: Int;
        var var330: Int;
        var var48: Bool;
        var var335: SpotFlags;
        var var339: Int;
        var var344: Bool;
        var var347: Int;
        var var348: Int;
        var var350: Int;
        var var352: Int;
        var var353: Bool;
        var var354: Int;
        var var355: Int;
        var var356: Int;
        var var357: Int;
        var var359: Int;
        var var363: Int;
        var var52: Int;
        var var53: Int;
        var var364: Bool;
        var var55: Int;
        var var367: LevelMap;
        var wid2: Int;
        var var386: Bool;
        var wid3: Int;
        var var400: LevelMap;
        var var61: Bool;
        var var454: LevelMap;
        var var456: Int;
        var wid4: Int;
        var var459: Int;
        var var63: Bool;
        var var464: SpotFlags;
        var var468: Int;
        var var474: Int;
        var var480: Int;
        var var483: LevelMap;
        var wid5: Int;
        var var505: Bool;
        var wid6: Int;
        var var519: LevelMap;
        var var574: Bool;
        var var576: LevelMap;
        var var578: Int;
        var wid7: Int;
        var var581: Int;
        var var584: Bool;
        var var587: SpotFlags;
        var var591: Int;
        var var597: Int;
        var var601: Int;
        var var602: Int;
        var var603: Int;
        var var604: Int;
        var var64: ((Int, Int) -> Bool);
        var var608: Int;
        var var609: Int;
        var var611: Int;
        var var613: Int;
        var var614: Bool;
        var var615: Int;
        var var616: Int;
        var var617: Int;
        var var618: Int;
        var var622: Int;
        var var626: Int;
        var var627: Int;
        var var628: Int;
        var var629: Bool;
        var var632: Int;
        var var636: Int;
        var var642: Int;
        var var646: Int;
        if (this.bombAtk != null && this.bombAtk.getTouchingAreaFor(source) != null) {
            if (!Std.is(source, en.inter.Door) && !Std.is(source, en.active.EtheralDoorSocle)) {
                var16 = false;
            } else {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                sourceCx = source.cx;
                sourceCy = source.cy;
                var16 = sourceCx < 0 || sourceCx >= var12.wid || sourceCy < 0 || sourceCy >= var12.hei || var12.collisions[sourceCx + sourceCy * var12.wid] & 1 != 0;
            }
            if (var16) {
                var91 = super.sightCheckCase(source.cx - 1, source.cy, false, null) || super.sightCheckCase(source.cx + 1, source.cy, false, null);
            } else {
                var98 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var109 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var118 = Std.int((source.cx + source.xr) * 24.0 / 24.0);
                var129 = Std.int(((source.cy + source.yr) * 24.0 - source.hei * 0.5) / 24.0);
                if (null != null) {
                    var130 = var98;
                    var32 = var109;
                    var33 = var118;
                    var34 = var129;
                    if (this._level == null) {
                        var132 = null;
                    } else {
                        var132 = this._level.map;
                    }
                    if (var98 >= 0 && var98 < var132.wid && var109 >= 0 && var109 < var132.hei) {
                        if (var98 < 0 || var98 >= var132.wid || var109 < 0 || var109 >= var132.hei || var132.collisions[var98 + var109 * var132.wid] & 1 != 0 && var132.collisions[var98 + var109 * var132.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var19 = null;
                                } else {
                                    var19 = this._level.map;
                                }
                                if (var98 >= 0 && var98 < var19.wid && var109 >= 0 && var109 < var19.hei) {
                                    if (var19.collisions[var98 + var109 * var19.wid] & 8 != 0) {
                                        if (var98 < 0 || var98 >= var19.wid || var109 + 1 < 0 || var109 + 1 >= var19.hei || var19.collisions[var98 + (var109 + 1) * var19.wid] & 1 != 0) {
                                            var40 = var98 >= 0 && var98 < var19.wid && var109 - 1 >= 0 && var109 - 1 < var19.hei && var19.collisions[var98 + (var109 - 1) * var19.wid] & 512 != 0;
                                        } else {
                                            var40 = true;
                                        }
                                    } else {
                                        var40 = false;
                                    }
                                } else {
                                    var40 = false;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var19 = null;
                            } else {
                                var19 = this._level.map;
                            }
                            if (var98 >= 0 && var98 < var19.wid && var109 >= 0 && var109 < var19.hei) {
                                if (var19.collisions[var98 + var109 * var19.wid] & 8 != 0) {
                                    if (var98 < 0 || var98 >= var19.wid || var109 + 1 < 0 || var109 + 1 >= var19.hei || var19.collisions[var98 + (var109 + 1) * var19.wid] & 1 != 0) {
                                        var40 = var98 >= 0 && var98 < var19.wid && var109 - 1 >= 0 && var109 - 1 < var19.hei && var19.collisions[var98 + (var109 - 1) * var19.wid] & 512 != 0;
                                    } else {
                                        var40 = true;
                                    }
                                } else {
                                    var40 = false;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = false;
                        }
                    }
                    if (!var40) {
                        if (this._level == null) {
                            var218 = null;
                        } else {
                            var218 = this._level.map;
                        }
                        var220 = cast(null, Int);
                        var223 = var98 + var109 * var218.wid;
                        if (var223 >= var218.fastSpots.length) {
                            var43 = false;
                        } else {
                            var44 = var218.fastSpots[var223];
                            if (var44 != null) {
                                if (var220 > 31) {
                                    var228 = var44.high;
                                } else {
                                    var228 = var44.low;
                                }
                                var43 = var228 & 1 << var220 != 0;
                            } else {
                                var43 = false;
                            }
                        }
                    } else {
                        var43 = true;
                    }
                    if (var43) {
                        if (this._level == null) {
                            var234 = null;
                        } else {
                            var234 = this._level.map;
                        }
                        if (var118 >= 0 && var118 < var234.wid && var129 >= 0 && var129 < var234.hei) {
                            if (var118 < 0 || var118 >= var234.wid || var129 < 0 || var129 >= var234.hei || var234.collisions[var118 + var129 * var234.wid] & 1 != 0 && var234.collisions[var118 + var129 * var234.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var38 = null;
                                    } else {
                                        var38 = this._level.map;
                                    }
                                    if (var118 >= 0 && var118 < var38.wid && var129 >= 0 && var129 < var38.hei) {
                                        if (var38.collisions[var118 + var129 * var38.wid] & 8 != 0) {
                                            if (var118 < 0 || var118 >= var38.wid || var129 + 1 < 0 || var129 + 1 >= var38.hei || var38.collisions[var118 + (var129 + 1) * var38.wid] & 1 != 0) {
                                                var47 = var118 >= 0 && var118 < var38.wid && var129 - 1 >= 0 && var129 - 1 < var38.hei && var38.collisions[var118 + (var129 - 1) * var38.wid] & 512 != 0;
                                            } else {
                                                var47 = true;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var38 = null;
                                } else {
                                    var38 = this._level.map;
                                }
                                if (var118 >= 0 && var118 < var38.wid && var129 >= 0 && var129 < var38.hei) {
                                    if (var38.collisions[var118 + var129 * var38.wid] & 8 != 0) {
                                        if (var118 < 0 || var118 >= var38.wid || var129 + 1 < 0 || var129 + 1 >= var38.hei || var38.collisions[var118 + (var129 + 1) * var38.wid] & 1 != 0) {
                                            var47 = var118 >= 0 && var118 < var38.wid && var129 - 1 >= 0 && var129 - 1 < var38.hei && var38.collisions[var118 + (var129 - 1) * var38.wid] & 512 != 0;
                                        } else {
                                            var47 = true;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = false;
                            }
                        }
                        if (!var47) {
                            if (this._level == null) {
                                var325 = null;
                            } else {
                                var325 = this._level.map;
                            }
                            var327 = cast(null, Int);
                            var330 = var118 + var129 * var325.wid;
                            if (var330 >= var325.fastSpots.length) {
                                var48 = false;
                            } else {
                                var335 = var325.fastSpots[var330];
                                if (var335 != null) {
                                    if (var327 > 31) {
                                        var339 = var335.high;
                                    } else {
                                        var339 = var335.low;
                                    }
                                    var48 = var339 & 1 << var327 != 0;
                                } else {
                                    var48 = false;
                                }
                            }
                        } else {
                            var48 = true;
                        }
                        var344 = !var48;
                    } else {
                        var344 = true;
                    }
                    if (var344) {
                        var91 = false;
                    } else {
                        var347 = var129 - var109;
                        var348 = var118 - var98;
                        var350 = (var347 < 0 ? -var347 : var347);
                        var352 = (var348 < 0 ? -var348 : var348);
                        var353 = var350 > var352;
                        if (var350 > var352) {
                            var130 = var109;
                            var32 = var98;
                            var33 = var129;
                            var34 = var118;
                        }
                        if (var33 < var130) {
                            var354 = var130;
                            var130 = var33;
                            var33 = var354;
                            var355 = var32;
                            var32 = var34;
                            var34 = var355;
                        }
                        var356 = var33 - var130;
                        var357 = var34 - var32;
                        var359 = Math.floor((var34 - var32 < 0 ? -var357 : var357));
                        var363 = Math.floor(var356 / 2.0);
                        var52 = var32;
                        var53 = (var32 < var34 ? 1 : -1);
                        var364 = true;
                        if (var353) {
                            var55 = var33 + 1;
                            for (var365 in var130...var55) {
                                if (this._level == null) {
                                    var367 = null;
                                } else {
                                    var367 = this._level.map;
                                }
                                if (var52 >= 0 && var52 < var367.wid && var365 >= 0 && var365 < var367.hei) {
                                    if (var52 >= 0 && var52 < var367.wid && var365 >= 0 && var365 < var367.hei) {
                                        wid2 = var367.wid;
                                        var386 = var367.collisions[var52 + var365 * var367.wid] & 1 != 0;
                                    } else {
                                        var386 = true;
                                    }
                                    if (var386) {
                                        wid3 = var367.wid;
                                        if (var367.collisions[var52 + var365 * var367.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var400 = null;
                                                } else {
                                                    var400 = this._level.map;
                                                }
                                                if (var52 >= 0 && var52 < var400.wid && var365 >= 0 && var365 < var400.hei) {
                                                    if (var400.collisions[var52 + var365 * var400.wid] & 8 != 0) {
                                                        if (var52 < 0 || var52 >= var400.wid || var365 + 1 < 0 || var365 + 1 >= var400.hei || var400.collisions[var52 + (var365 + 1) * var400.wid] & 1 != 0) {
                                                            var61 = var52 >= 0 && var52 < var400.wid && var365 - 1 >= 0 && var365 - 1 < var400.hei && var400.collisions[var52 + (var365 - 1) * var400.wid] & 512 != 0;
                                                        } else {
                                                            var61 = true;
                                                        }
                                                    } else {
                                                        var61 = false;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = true;
                                        }
                                    } else {
                                        var61 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var400 = null;
                                        } else {
                                            var400 = this._level.map;
                                        }
                                        if (var52 >= 0 && var52 < var400.wid && var365 >= 0 && var365 < var400.hei) {
                                            if (var400.collisions[var52 + var365 * var400.wid] & 8 != 0) {
                                                if (var52 < 0 || var52 >= var400.wid || var365 + 1 < 0 || var365 + 1 >= var400.hei || var400.collisions[var52 + (var365 + 1) * var400.wid] & 1 != 0) {
                                                    var61 = var52 >= 0 && var52 < var400.wid && var365 - 1 >= 0 && var365 - 1 < var400.hei && var400.collisions[var52 + (var365 - 1) * var400.wid] & 512 != 0;
                                                } else {
                                                    var61 = true;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                }
                                if (!var61) {
                                    if (this._level == null) {
                                        var454 = null;
                                    } else {
                                        var454 = this._level.map;
                                    }
                                    var456 = cast(null, Int);
                                    wid4 = var454.wid;
                                    var459 = var52 + var365 * var454.wid;
                                    if (var459 >= var454.fastSpots.length) {
                                        var63 = false;
                                    } else {
                                        var464 = var454.fastSpots[var459];
                                        if (var464 != null) {
                                            if (var456 > 31) {
                                                var468 = var464.high;
                                            } else {
                                                var468 = var464.low;
                                            }
                                            var63 = var468 & 1 << var456 != 0;
                                        } else {
                                            var63 = false;
                                        }
                                    }
                                } else {
                                    var63 = true;
                                }
                                if (!var63) {
                                    var364 = false;
                                    break;
                                }
                                var474 = var363 - var359;
                                var363 = var474;
                                if (var474 < 0) {
                                    var52 += var53;
                                    var363 += var356;
                                }
                            }
                        } else {
                            var480 = var33 + 1;
                            for (var481 in var130...var480) {
                                if (this._level == null) {
                                    var483 = null;
                                } else {
                                    var483 = this._level.map;
                                }
                                if (var481 >= 0 && var481 < var483.wid && var52 >= 0 && var52 < var483.hei) {
                                    if (var481 >= 0 && var481 < var483.wid && var52 >= 0 && var52 < var483.hei) {
                                        wid5 = var483.wid;
                                        var505 = var483.collisions[var481 + var52 * var483.wid] & 1 != 0;
                                    } else {
                                        var505 = true;
                                    }
                                    if (var505) {
                                        wid6 = var483.wid;
                                        if (var483.collisions[var481 + var52 * var483.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var519 = null;
                                                } else {
                                                    var519 = this._level.map;
                                                }
                                                if (var481 >= 0 && var481 < var519.wid && var52 >= 0 && var52 < var519.hei) {
                                                    if (var519.collisions[var481 + var52 * var519.wid] & 8 != 0) {
                                                        if (var481 < 0 || var481 >= var519.wid || var52 + 1 < 0 || var52 + 1 >= var519.hei || var519.collisions[var481 + (var52 + 1) * var519.wid] & 1 != 0) {
                                                            var574 = var481 >= 0 && var481 < var519.wid && var52 - 1 >= 0 && var52 - 1 < var519.hei && var519.collisions[var481 + (var52 - 1) * var519.wid] & 512 != 0;
                                                        } else {
                                                            var574 = true;
                                                        }
                                                    } else {
                                                        var574 = false;
                                                    }
                                                } else {
                                                    var574 = false;
                                                }
                                            } else {
                                                var574 = false;
                                            }
                                        } else {
                                            var574 = true;
                                        }
                                    } else {
                                        var574 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var519 = null;
                                        } else {
                                            var519 = this._level.map;
                                        }
                                        if (var481 >= 0 && var481 < var519.wid && var52 >= 0 && var52 < var519.hei) {
                                            if (var519.collisions[var481 + var52 * var519.wid] & 8 != 0) {
                                                if (var481 < 0 || var481 >= var519.wid || var52 + 1 < 0 || var52 + 1 >= var519.hei || var519.collisions[var481 + (var52 + 1) * var519.wid] & 1 != 0) {
                                                    var574 = var481 >= 0 && var481 < var519.wid && var52 - 1 >= 0 && var52 - 1 < var519.hei && var519.collisions[var481 + (var52 - 1) * var519.wid] & 512 != 0;
                                                } else {
                                                    var574 = true;
                                                }
                                            } else {
                                                var574 = false;
                                            }
                                        } else {
                                            var574 = false;
                                        }
                                    } else {
                                        var574 = false;
                                    }
                                }
                                if (!var574) {
                                    if (this._level == null) {
                                        var576 = null;
                                    } else {
                                        var576 = this._level.map;
                                    }
                                    var578 = cast(null, Int);
                                    wid7 = var576.wid;
                                    var581 = var481 + var52 * var576.wid;
                                    if (var581 >= var576.fastSpots.length) {
                                        var584 = false;
                                    } else {
                                        var587 = var576.fastSpots[var581];
                                        if (var587 != null) {
                                            if (var578 > 31) {
                                                var591 = var587.high;
                                            } else {
                                                var591 = var587.low;
                                            }
                                            var584 = var591 & 1 << var578 != 0;
                                        } else {
                                            var584 = false;
                                        }
                                    }
                                } else {
                                    var584 = true;
                                }
                                if (!var584) {
                                    var364 = false;
                                    break;
                                }
                                var597 = var363 - var359;
                                var363 = var597;
                                if (var597 < 0) {
                                    var52 += var53;
                                    var363 += var356;
                                }
                            }
                        }
                        var91 = var364;
                    }
                } else {
                    var601 = var98;
                    var602 = var109;
                    var603 = var118;
                    var604 = var129;
                    if (false) {
                        var64 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var64 = this.isPositionEmpty;
                    }
                    if (var64(var98, var109) && var64(var118, var129)) {
                        var608 = var129 - var109;
                        var609 = var118 - var98;
                        var611 = (var608 < 0 ? -var608 : var608);
                        var613 = (var609 < 0 ? -var609 : var609);
                        var614 = var611 > var613;
                        if (var611 > var613) {
                            var601 = var109;
                            var602 = var98;
                            var603 = var129;
                            var604 = var118;
                        }
                        if (var603 < var601) {
                            var615 = var601;
                            var601 = var603;
                            var603 = var615;
                            var616 = var602;
                            var602 = var604;
                            var604 = var616;
                        }
                        var617 = var603 - var601;
                        var618 = var604 - var602;
                        var622 = Math.floor((var604 - var602 < 0 ? -var618 : var618));
                        var626 = Math.floor(var617 / 2.0);
                        var627 = var602;
                        var628 = (var602 < var604 ? 1 : -1);
                        var629 = true;
                        if (var614) {
                            var632 = var603 + 1;
                            for (var633 in var601...var632) {
                                if (!var64(var627, var633)) {
                                    var629 = false;
                                    break;
                                }
                                var636 = var626 - var622;
                                var626 = var636;
                                if (var636 < 0) {
                                    var627 += var628;
                                    var626 += var617;
                                }
                            }
                        } else {
                            var642 = var603 + 1;
                            for (var643 in var601...var642) {
                                if (!var64(var643, var627)) {
                                    var629 = false;
                                    break;
                                }
                                var646 = var626 - var622;
                                var626 = var646;
                                if (var646 < 0) {
                                    var627 += var628;
                                    var626 += var617;
                                }
                            }
                        }
                        var91 = var629;
                    } else {
                        var91 = false;
                    }
                }
            }
        } else {
            var91 = false;
        }
        if (var91) {
            return;
        }
        super.reduceThreat(source, loss);
    }

    public override function inDetectArea(e: Entity): Bool {
        var var3: Float;
        var var63: Float;
        var var69: Float;
        var var82: Float;
        var var20: Bool;
        var var17: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var115: Bool;
        var var124: Int;
        var var137: Int;
        var var146: Int;
        var var159: Int;
        var var160: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var162: LevelMap;
        var var23: LevelMap;
        var var38: Bool;
        var var248: LevelMap;
        var var250: Int;
        var var253: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var258: Int;
        var var264: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var355: LevelMap;
        var var357: Int;
        var var360: Int;
        var var46: Bool;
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
        var var50: Int;
        var var51: Int;
        var var394: Bool;
        var var53: Int;
        var var397: LevelMap;
        var wid2: Int;
        var var416: Bool;
        var wid3: Int;
        var var430: LevelMap;
        var var59: Bool;
        var var484: LevelMap;
        var var486: Int;
        var wid4: Int;
        var var489: Int;
        var var61: Bool;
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
        var var62: ((Int, Int) -> Bool);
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
        if ((cast 15) >= var3) {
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
                var115 = super.sightCheckCase(e.cx - 1, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var124 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var137 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var146 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var159 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var160 = var124;
                    var30 = var137;
                    var31 = var146;
                    var32 = var159;
                    if (this._level == null) {
                        var162 = null;
                    } else {
                        var162 = this._level.map;
                    }
                    if (var124 >= 0 && var124 < var162.wid && var137 >= 0 && var137 < var162.hei) {
                        if (var124 < 0 || var124 >= var162.wid || var137 < 0 || var137 >= var162.hei || var162.collisions[var124 + var137 * var162.wid] & 1 != 0 && var162.collisions[var124 + var137 * var162.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var23 = null;
                                } else {
                                    var23 = this._level.map;
                                }
                                if (var124 >= 0 && var124 < var23.wid && var137 >= 0 && var137 < var23.hei) {
                                    if (var23.collisions[var124 + var137 * var23.wid] & 8 != 0) {
                                        if (var124 < 0 || var124 >= var23.wid || var137 + 1 < 0 || var137 + 1 >= var23.hei || var23.collisions[var124 + (var137 + 1) * var23.wid] & 1 != 0) {
                                            var38 = var124 >= 0 && var124 < var23.wid && var137 - 1 >= 0 && var137 - 1 < var23.hei && var23.collisions[var124 + (var137 - 1) * var23.wid] & 512 != 0;
                                        } else {
                                            var38 = true;
                                        }
                                    } else {
                                        var38 = false;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var23 = null;
                            } else {
                                var23 = this._level.map;
                            }
                            if (var124 >= 0 && var124 < var23.wid && var137 >= 0 && var137 < var23.hei) {
                                if (var23.collisions[var124 + var137 * var23.wid] & 8 != 0) {
                                    if (var124 < 0 || var124 >= var23.wid || var137 + 1 < 0 || var137 + 1 >= var23.hei || var23.collisions[var124 + (var137 + 1) * var23.wid] & 1 != 0) {
                                        var38 = var124 >= 0 && var124 < var23.wid && var137 - 1 >= 0 && var137 - 1 < var23.hei && var23.collisions[var124 + (var137 - 1) * var23.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    }
                    if (!var38) {
                        if (this._level == null) {
                            var248 = null;
                        } else {
                            var248 = this._level.map;
                        }
                        var250 = cast(null, Int);
                        var253 = var124 + var137 * var248.wid;
                        if (var253 >= var248.fastSpots.length) {
                            var41 = false;
                        } else {
                            var42 = var248.fastSpots[var253];
                            if (var42 != null) {
                                if (var250 > 31) {
                                    var258 = var42.high;
                                } else {
                                    var258 = var42.low;
                                }
                                var41 = var258 & 1 << var250 != 0;
                            } else {
                                var41 = false;
                            }
                        }
                    } else {
                        var41 = true;
                    }
                    if (var41) {
                        if (this._level == null) {
                            var264 = null;
                        } else {
                            var264 = this._level.map;
                        }
                        if (var146 >= 0 && var146 < var264.wid && var159 >= 0 && var159 < var264.hei) {
                            if (var146 < 0 || var146 >= var264.wid || var159 < 0 || var159 >= var264.hei || var264.collisions[var146 + var159 * var264.wid] & 1 != 0 && var264.collisions[var146 + var159 * var264.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var36 = null;
                                    } else {
                                        var36 = this._level.map;
                                    }
                                    if (var146 >= 0 && var146 < var36.wid && var159 >= 0 && var159 < var36.hei) {
                                        if (var36.collisions[var146 + var159 * var36.wid] & 8 != 0) {
                                            if (var146 < 0 || var146 >= var36.wid || var159 + 1 < 0 || var159 + 1 >= var36.hei || var36.collisions[var146 + (var159 + 1) * var36.wid] & 1 != 0) {
                                                var45 = var146 >= 0 && var146 < var36.wid && var159 - 1 >= 0 && var159 - 1 < var36.hei && var36.collisions[var146 + (var159 - 1) * var36.wid] & 512 != 0;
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
                            if (false) {
                                if (this._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = this._level.map;
                                }
                                if (var146 >= 0 && var146 < var36.wid && var159 >= 0 && var159 < var36.hei) {
                                    if (var36.collisions[var146 + var159 * var36.wid] & 8 != 0) {
                                        if (var146 < 0 || var146 >= var36.wid || var159 + 1 < 0 || var159 + 1 >= var36.hei || var36.collisions[var146 + (var159 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var146 >= 0 && var146 < var36.wid && var159 - 1 >= 0 && var159 - 1 < var36.hei && var36.collisions[var146 + (var159 - 1) * var36.wid] & 512 != 0;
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
                            if (this._level == null) {
                                var355 = null;
                            } else {
                                var355 = this._level.map;
                            }
                            var357 = cast(null, Int);
                            var360 = var146 + var159 * var355.wid;
                            if (var360 >= var355.fastSpots.length) {
                                var46 = false;
                            } else {
                                var365 = var355.fastSpots[var360];
                                if (var365 != null) {
                                    if (var357 > 31) {
                                        var369 = var365.high;
                                    } else {
                                        var369 = var365.low;
                                    }
                                    var46 = var369 & 1 << var357 != 0;
                                } else {
                                    var46 = false;
                                }
                            }
                        } else {
                            var46 = true;
                        }
                        var374 = !var46;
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
                            var30 = var124;
                            var31 = var159;
                            var32 = var146;
                        }
                        if (var31 < var160) {
                            var384 = var160;
                            var160 = var31;
                            var31 = var384;
                            var385 = var30;
                            var30 = var32;
                            var32 = var385;
                        }
                        var386 = var31 - var160;
                        var387 = var32 - var30;
                        var389 = Math.floor((var32 - var30 < 0 ? -var387 : var387));
                        var393 = Math.floor(var386 / 2.0);
                        var50 = var30;
                        var51 = (var30 < var32 ? 1 : -1);
                        var394 = true;
                        if (var383) {
                            var53 = var31 + 1;
                            for (var395 in var160...var53) {
                                if (this._level == null) {
                                    var397 = null;
                                } else {
                                    var397 = this._level.map;
                                }
                                if (var50 >= 0 && var50 < var397.wid && var395 >= 0 && var395 < var397.hei) {
                                    if (var50 >= 0 && var50 < var397.wid && var395 >= 0 && var395 < var397.hei) {
                                        wid2 = var397.wid;
                                        var416 = var397.collisions[var50 + var395 * var397.wid] & 1 != 0;
                                    } else {
                                        var416 = true;
                                    }
                                    if (var416) {
                                        wid3 = var397.wid;
                                        if (var397.collisions[var50 + var395 * var397.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var430 = null;
                                                } else {
                                                    var430 = this._level.map;
                                                }
                                                if (var50 >= 0 && var50 < var430.wid && var395 >= 0 && var395 < var430.hei) {
                                                    if (var430.collisions[var50 + var395 * var430.wid] & 8 != 0) {
                                                        if (var50 < 0 || var50 >= var430.wid || var395 + 1 < 0 || var395 + 1 >= var430.hei || var430.collisions[var50 + (var395 + 1) * var430.wid] & 1 != 0) {
                                                            var59 = var50 >= 0 && var50 < var430.wid && var395 - 1 >= 0 && var395 - 1 < var430.hei && var430.collisions[var50 + (var395 - 1) * var430.wid] & 512 != 0;
                                                        } else {
                                                            var59 = true;
                                                        }
                                                    } else {
                                                        var59 = false;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = true;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var430 = null;
                                        } else {
                                            var430 = this._level.map;
                                        }
                                        if (var50 >= 0 && var50 < var430.wid && var395 >= 0 && var395 < var430.hei) {
                                            if (var430.collisions[var50 + var395 * var430.wid] & 8 != 0) {
                                                if (var50 < 0 || var50 >= var430.wid || var395 + 1 < 0 || var395 + 1 >= var430.hei || var430.collisions[var50 + (var395 + 1) * var430.wid] & 1 != 0) {
                                                    var59 = var50 >= 0 && var50 < var430.wid && var395 - 1 >= 0 && var395 - 1 < var430.hei && var430.collisions[var50 + (var395 - 1) * var430.wid] & 512 != 0;
                                                } else {
                                                    var59 = true;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                }
                                if (!var59) {
                                    if (this._level == null) {
                                        var484 = null;
                                    } else {
                                        var484 = this._level.map;
                                    }
                                    var486 = cast(null, Int);
                                    wid4 = var484.wid;
                                    var489 = var50 + var395 * var484.wid;
                                    if (var489 >= var484.fastSpots.length) {
                                        var61 = false;
                                    } else {
                                        var494 = var484.fastSpots[var489];
                                        if (var494 != null) {
                                            if (var486 > 31) {
                                                var498 = var494.high;
                                            } else {
                                                var498 = var494.low;
                                            }
                                            var61 = var498 & 1 << var486 != 0;
                                        } else {
                                            var61 = false;
                                        }
                                    }
                                } else {
                                    var61 = true;
                                }
                                if (!var61) {
                                    var394 = false;
                                    break;
                                }
                                var504 = var393 - var389;
                                var393 = var504;
                                if (var504 < 0) {
                                    var50 += var51;
                                    var393 += var386;
                                }
                            }
                        } else {
                            var510 = var31 + 1;
                            for (var511 in var160...var510) {
                                if (this._level == null) {
                                    var513 = null;
                                } else {
                                    var513 = this._level.map;
                                }
                                if (var511 >= 0 && var511 < var513.wid && var50 >= 0 && var50 < var513.hei) {
                                    if (var511 >= 0 && var511 < var513.wid && var50 >= 0 && var50 < var513.hei) {
                                        wid5 = var513.wid;
                                        var535 = var513.collisions[var511 + var50 * var513.wid] & 1 != 0;
                                    } else {
                                        var535 = true;
                                    }
                                    if (var535) {
                                        wid6 = var513.wid;
                                        if (var513.collisions[var511 + var50 * var513.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var549 = null;
                                                } else {
                                                    var549 = this._level.map;
                                                }
                                                if (var511 >= 0 && var511 < var549.wid && var50 >= 0 && var50 < var549.hei) {
                                                    if (var549.collisions[var511 + var50 * var549.wid] & 8 != 0) {
                                                        if (var511 < 0 || var511 >= var549.wid || var50 + 1 < 0 || var50 + 1 >= var549.hei || var549.collisions[var511 + (var50 + 1) * var549.wid] & 1 != 0) {
                                                            var604 = var511 >= 0 && var511 < var549.wid && var50 - 1 >= 0 && var50 - 1 < var549.hei && var549.collisions[var511 + (var50 - 1) * var549.wid] & 512 != 0;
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
                                                var604 = false;
                                            }
                                        } else {
                                            var604 = true;
                                        }
                                    } else {
                                        var604 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var549 = null;
                                        } else {
                                            var549 = this._level.map;
                                        }
                                        if (var511 >= 0 && var511 < var549.wid && var50 >= 0 && var50 < var549.hei) {
                                            if (var549.collisions[var511 + var50 * var549.wid] & 8 != 0) {
                                                if (var511 < 0 || var511 >= var549.wid || var50 + 1 < 0 || var50 + 1 >= var549.hei || var549.collisions[var511 + (var50 + 1) * var549.wid] & 1 != 0) {
                                                    var604 = var511 >= 0 && var511 < var549.wid && var50 - 1 >= 0 && var50 - 1 < var549.hei && var549.collisions[var511 + (var50 - 1) * var549.wid] & 512 != 0;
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
                                    var611 = var511 + var50 * var606.wid;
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
                                    var50 += var51;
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
                    if (false) {
                        var62 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var62 = this.isPositionEmpty;
                    }
                    if (var62(var124, var137) && var62(var146, var159)) {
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
                                if (!var62(var657, var663)) {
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
                                if (!var62(var673, var657)) {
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
        } else {
            return false;
        }
        var eCx2: Int = e.cx;
        var eCy2: Int = e.cy;
        return !(eCx2 < 0 || eCx2 >= var682.wid || eCy2 < 0 || eCy2 >= var682.hei || var682.collisions[eCx2 + eCy2 * var682.wid] & 1 != 0);
    }

    public function explosion(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, g: en.gr.RollingBomb): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var114: Float;
        var var32: Bool;
        var var31: LevelMap;
        var e1Cx3: Int;
        var e1Cy3: Int;
        var wid2: Int;
        var e1Cx4: Int;
        var var170: Int;
        var e1Cy4: Int;
        var var181: Bool;
        var gCx3: Int;
        var gCx4: Float;
        var gXr2: Float;
        var var190: Int;
        var gCy3: Int;
        var gCy4: Float;
        var gYr2: Float;
        var var196: Float;
        var gHei3: Float;
        var var203: Int;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr2: Float;
        var var212: Int;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr2: Float;
        var var218: Float;
        var e1Hei2: Float;
        var var225: Int;
        var var226: Int;
        var var41: Int;
        var var42: Int;
        var var43: Int;
        var var228: LevelMap;
        var wid3: Int;
        var var247: Bool;
        var wid5: Int;
        var var35: LevelMap;
        var var49: Bool;
        var var314: LevelMap;
        var var316: Int;
        var wid6: Int;
        var var319: Int;
        var var52: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var53: SpotFlags;
        var var324: Int;
        var var330: LevelMap;
        var wid7: Int;
        var var352: Bool;
        var wid8: Int;
        var var47: LevelMap;
        var var56: Bool;
        var var421: LevelMap;
        var var423: Int;
        var wid9: Int;
        var var426: Int;
        var var57: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var431: SpotFlags;
        var var435: Int;
        var var440: Bool;
        var var443: Int;
        var var444: Int;
        var var446: Int;
        var var448: Int;
        var var449: Bool;
        var var450: Int;
        var var451: Int;
        var var452: Int;
        var var453: Int;
        var var455: Int;
        var var459: Int;
        var var61: Int;
        var var62: Int;
        var var460: Bool;
        var var64: Int;
        var var463: LevelMap;
        var wid4: Int;
        var var482: Bool;
        var wid10: Int;
        var var496: LevelMap;
        var var70: Bool;
        var var550: LevelMap;
        var var552: Int;
        var wid11: Int;
        var var555: Int;
        var var72: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var560: SpotFlags;
        var var564: Int;
        var var570: Int;
        var var576: Int;
        var var579: LevelMap;
        var wid12: Int;
        var var601: Bool;
        var wid13: Int;
        var var615: LevelMap;
        var var670: Bool;
        var var672: LevelMap;
        var var674: Int;
        var wid14: Int;
        var var677: Int;
        var var680: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var683: SpotFlags;
        var var687: Int;
        var var693: Int;
        var var697: Int;
        var var698: Int;
        var var699: Int;
        var var700: Int;
        var var73: ((Int, Int) -> Bool);
        var var704: Int;
        var var705: Int;
        var var707: Int;
        var var709: Int;
        var var710: Bool;
        var var711: Int;
        var var712: Int;
        var var713: Int;
        var var714: Int;
        var var718: Int;
        var var722: Int;
        var var723: Int;
        var var724: Int;
        var var725: Bool;
        var var728: Int;
        var var732: Int;
        var var738: Int;
        var var742: Int;
        var var748: Int;
        var gCx5: Int;
        var gCx6: Float;
        var gXr3: Float;
        var var752: Float;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr3: Float;
        var var772: Float;
        var var87: String;
        var var83: Array<Float>;
        var var791: Float;
        var var800: Float;
        var var805: Float;
        var var818: Float;
        var var831: Float;
        var var849: Float;
        var var865: Float;
        var var873: Float;
        var var909: Float;
        var var911: Float;
        var gCx7: Int;
        var gCx8: Float;
        var gXr4: Float;
        var var916: Float;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var921: Float;
        var gCy5: Int;
        var gCy6: Float;
        var gYr3: Float;
        var var925: Float;
        var gHei: Float;
        var var927: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var931: Float;
        var hei2: Float;
        var var933: Float;
        var intensityFromDist: Float;
        var var940: Float;
        var var942: Bool;
        var gParent: Entity;
        var r: Float = inf.radius * 24.0;
        if (this.elite) {
            r *= 1.5;
        }
        g._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r, 16711680, 6041984);
        g._level.viewport.shakeS(1.0, 1.0, 0.5);
        if (this._team == null) {
            e = null;
        } else {
            var var109: tool.Team = this._team;
            e = var109.opponentsIterator.reset(var109);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1 == null) {
                var114 = 99999.0;
            } else {
                var gCx: Int = g.cx;
                var gCx2: Float = g.cx;
                var gXr: Float = g.xr;
                var var120: Float = (gCx2 + g.xr) * 24.0;
                var gCy: Int = g.cy;
                var gCy2: Float = g.cy;
                var gYr: Float = g.yr;
                var var126: Float = (gCy2 + g.yr) * 24.0;
                var gHei2: Float = g.hei;
                var var129: Float = var126 - g.hei * 0.5;
                var e1Cx: Int = e1.cx;
                var e1Cx2: Float = e1.cx;
                var e1Xr: Float = e1.xr;
                var var135: Float = (e1Cx2 + e1.xr) * 24.0;
                var e1Cy: Int = e1.cy;
                var e1Cy2: Float = e1.cy;
                var e1Yr: Float = e1.yr;
                var var140: Float = (e1Cy2 + e1.yr) * 24.0;
                var e1Hei: Float = e1.hei;
                var var142: Float = e1.hei * 0.5;
                var114 = Math.sqrt((var120 - var135) * (var120 - var135) + (var129 - (var140 - var142)) * (var129 - (var140 - var142)));
            }
            if (r >= var114) {
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var32 = false;
                } else {
                    if (g._level == null) {
                        var31 = null;
                    } else {
                        var31 = g._level.map;
                    }
                    e1Cx3 = e1.cx;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var31.wid && e1Cy3 >= 0 && e1Cy3 < var31.hei) {
                        wid2 = var31.wid;
                        var32 = var31.collisions[e1Cx3 + e1Cy3 * var31.wid] & 1 != 0;
                    } else {
                        var32 = true;
                    }
                }
                if (var32) {
                    e1Cx4 = e1.cx;
                    var170 = e1.cx - 1;
                    e1Cy4 = e1.cy;
                    var181 = g.sightCheckCase(var170, e1.cy, false, null) || g.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    gCx3 = g.cx;
                    gCx4 = g.cx;
                    gXr2 = g.xr;
                    var190 = Std.int((gCx4 + g.xr) * 24.0 / 24.0);
                    gCy3 = g.cy;
                    gCy4 = g.cy;
                    gYr2 = g.yr;
                    var196 = (gCy4 + g.yr) * 24.0;
                    gHei3 = g.hei;
                    var203 = Std.int((var196 - g.hei * 0.5) / 24.0);
                    e1Cx5 = e1.cx;
                    e1Cx6 = e1.cx;
                    e1Xr2 = e1.xr;
                    var212 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    e1Cy5 = e1.cy;
                    e1Cy6 = e1.cy;
                    e1Yr2 = e1.yr;
                    var218 = (e1Cy6 + e1.yr) * 24.0;
                    e1Hei2 = e1.hei;
                    var225 = Std.int((var218 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var226 = var190;
                        var41 = var203;
                        var42 = var212;
                        var43 = var225;
                        if (g._level == null) {
                            var228 = null;
                        } else {
                            var228 = g._level.map;
                        }
                        if (var190 >= 0 && var190 < var228.wid && var203 >= 0 && var203 < var228.hei) {
                            if (var190 >= 0 && var190 < var228.wid && var203 >= 0 && var203 < var228.hei) {
                                wid3 = var228.wid;
                                var247 = var228.collisions[var190 + var203 * var228.wid] & 1 != 0;
                            } else {
                                var247 = true;
                            }
                            if (var247) {
                                wid5 = var228.wid;
                                if (var228.collisions[var190 + var203 * var228.wid] & 4 == 0) {
                                    if (false) {
                                        if (g._level == null) {
                                            var35 = null;
                                        } else {
                                            var35 = g._level.map;
                                        }
                                        if (var190 >= 0 && var190 < var35.wid && var203 >= 0 && var203 < var35.hei) {
                                            if (var35.collisions[var190 + var203 * var35.wid] & 8 != 0) {
                                                if (var190 < 0 || var190 >= var35.wid || var203 + 1 < 0 || var203 + 1 >= var35.hei || var35.collisions[var190 + (var203 + 1) * var35.wid] & 1 != 0) {
                                                    var49 = var190 >= 0 && var190 < var35.wid && var203 - 1 >= 0 && var203 - 1 < var35.hei && var35.collisions[var190 + (var203 - 1) * var35.wid] & 512 != 0;
                                                } else {
                                                    var49 = true;
                                                }
                                            } else {
                                                var49 = false;
                                            }
                                        } else {
                                            var49 = false;
                                        }
                                    } else {
                                        var49 = false;
                                    }
                                } else {
                                    var49 = true;
                                }
                            } else {
                                var49 = true;
                            }
                        } else {
                            if (false) {
                                if (g._level == null) {
                                    var35 = null;
                                } else {
                                    var35 = g._level.map;
                                }
                                if (var190 >= 0 && var190 < var35.wid && var203 >= 0 && var203 < var35.hei) {
                                    if (var35.collisions[var190 + var203 * var35.wid] & 8 != 0) {
                                        if (var190 < 0 || var190 >= var35.wid || var203 + 1 < 0 || var203 + 1 >= var35.hei || var35.collisions[var190 + (var203 + 1) * var35.wid] & 1 != 0) {
                                            var49 = var190 >= 0 && var190 < var35.wid && var203 - 1 >= 0 && var203 - 1 < var35.hei && var35.collisions[var190 + (var203 - 1) * var35.wid] & 512 != 0;
                                        } else {
                                            var49 = true;
                                        }
                                    } else {
                                        var49 = false;
                                    }
                                } else {
                                    var49 = false;
                                }
                            } else {
                                var49 = false;
                            }
                        }
                        if (!var49) {
                            if (g._level == null) {
                                var314 = null;
                            } else {
                                var314 = g._level.map;
                            }
                            var316 = cast(null, Int);
                            wid6 = var314.wid;
                            var319 = var190 + var203 * var314.wid;
                            if (var319 >= var314.fastSpots.length) {
                                var52 = false;
                            } else {
                                fastSpots2 = cast var314.fastSpots;
                                var53 = var314.fastSpots[var319];
                                if (var53 != null) {
                                    if (var316 > 31) {
                                        var324 = var53.high;
                                    } else {
                                        var324 = var53.low;
                                    }
                                    var52 = var324 & 1 << var316 != 0;
                                } else {
                                    var52 = false;
                                }
                            }
                        } else {
                            var52 = true;
                        }
                        if (var52) {
                            if (g._level == null) {
                                var330 = null;
                            } else {
                                var330 = g._level.map;
                            }
                            if (var212 >= 0 && var212 < var330.wid && var225 >= 0 && var225 < var330.hei) {
                                if (var212 >= 0 && var212 < var330.wid && var225 >= 0 && var225 < var330.hei) {
                                    wid7 = var330.wid;
                                    var352 = var330.collisions[var212 + var225 * var330.wid] & 1 != 0;
                                } else {
                                    var352 = true;
                                }
                                if (var352) {
                                    wid8 = var330.wid;
                                    if (var330.collisions[var212 + var225 * var330.wid] & 4 == 0) {
                                        if (false) {
                                            if (g._level == null) {
                                                var47 = null;
                                            } else {
                                                var47 = g._level.map;
                                            }
                                            if (var212 >= 0 && var212 < var47.wid && var225 >= 0 && var225 < var47.hei) {
                                                if (var47.collisions[var212 + var225 * var47.wid] & 8 != 0) {
                                                    if (var212 < 0 || var212 >= var47.wid || var225 + 1 < 0 || var225 + 1 >= var47.hei || var47.collisions[var212 + (var225 + 1) * var47.wid] & 1 != 0) {
                                                        var56 = var212 >= 0 && var212 < var47.wid && var225 - 1 >= 0 && var225 - 1 < var47.hei && var47.collisions[var212 + (var225 - 1) * var47.wid] & 512 != 0;
                                                    } else {
                                                        var56 = true;
                                                    }
                                                } else {
                                                    var56 = false;
                                                }
                                            } else {
                                                var56 = false;
                                            }
                                        } else {
                                            var56 = false;
                                        }
                                    } else {
                                        var56 = true;
                                    }
                                } else {
                                    var56 = true;
                                }
                            } else {
                                if (false) {
                                    if (g._level == null) {
                                        var47 = null;
                                    } else {
                                        var47 = g._level.map;
                                    }
                                    if (var212 >= 0 && var212 < var47.wid && var225 >= 0 && var225 < var47.hei) {
                                        if (var47.collisions[var212 + var225 * var47.wid] & 8 != 0) {
                                            if (var212 < 0 || var212 >= var47.wid || var225 + 1 < 0 || var225 + 1 >= var47.hei || var47.collisions[var212 + (var225 + 1) * var47.wid] & 1 != 0) {
                                                var56 = var212 >= 0 && var212 < var47.wid && var225 - 1 >= 0 && var225 - 1 < var47.hei && var47.collisions[var212 + (var225 - 1) * var47.wid] & 512 != 0;
                                            } else {
                                                var56 = true;
                                            }
                                        } else {
                                            var56 = false;
                                        }
                                    } else {
                                        var56 = false;
                                    }
                                } else {
                                    var56 = false;
                                }
                            }
                            if (!var56) {
                                if (g._level == null) {
                                    var421 = null;
                                } else {
                                    var421 = g._level.map;
                                }
                                var423 = cast(null, Int);
                                wid9 = var421.wid;
                                var426 = var212 + var225 * var421.wid;
                                if (var426 >= var421.fastSpots.length) {
                                    var57 = false;
                                } else {
                                    fastSpots3 = cast var421.fastSpots;
                                    var431 = var421.fastSpots[var426];
                                    if (var431 != null) {
                                        if (var423 > 31) {
                                            var435 = var431.high;
                                        } else {
                                            var435 = var431.low;
                                        }
                                        var57 = var435 & 1 << var423 != 0;
                                    } else {
                                        var57 = false;
                                    }
                                }
                            } else {
                                var57 = true;
                            }
                            var440 = !var57;
                        } else {
                            var440 = true;
                        }
                        if (var440) {
                            var181 = false;
                        } else {
                            var443 = var225 - var203;
                            var444 = var212 - var190;
                            var446 = (var443 < 0 ? -var443 : var443);
                            var448 = (var444 < 0 ? -var444 : var444);
                            var449 = var446 > var448;
                            if (var446 > var448) {
                                var226 = var203;
                                var41 = var190;
                                var42 = var225;
                                var43 = var212;
                            }
                            if (var42 < var226) {
                                var450 = var226;
                                var226 = var42;
                                var42 = var450;
                                var451 = var41;
                                var41 = var43;
                                var43 = var451;
                            }
                            var452 = var42 - var226;
                            var453 = var43 - var41;
                            var455 = Math.floor((var43 - var41 < 0 ? -var453 : var453));
                            var459 = Math.floor(var452 / 2.0);
                            var61 = var41;
                            var62 = (var41 < var43 ? 1 : -1);
                            var460 = true;
                            if (var449) {
                                var64 = var42 + 1;
                                for (var461 in var226...var64) {
                                    if (g._level == null) {
                                        var463 = null;
                                    } else {
                                        var463 = g._level.map;
                                    }
                                    if (var61 >= 0 && var61 < var463.wid && var461 >= 0 && var461 < var463.hei) {
                                        if (var61 >= 0 && var61 < var463.wid && var461 >= 0 && var461 < var463.hei) {
                                            wid4 = var463.wid;
                                            var482 = var463.collisions[var61 + var461 * var463.wid] & 1 != 0;
                                        } else {
                                            var482 = true;
                                        }
                                        if (var482) {
                                            wid10 = var463.wid;
                                            if (var463.collisions[var61 + var461 * var463.wid] & 4 == 0) {
                                                if (false) {
                                                    if (g._level == null) {
                                                        var496 = null;
                                                    } else {
                                                        var496 = g._level.map;
                                                    }
                                                    if (var61 >= 0 && var61 < var496.wid && var461 >= 0 && var461 < var496.hei) {
                                                        if (var496.collisions[var61 + var461 * var496.wid] & 8 != 0) {
                                                            if (var61 < 0 || var61 >= var496.wid || var461 + 1 < 0 || var461 + 1 >= var496.hei || var496.collisions[var61 + (var461 + 1) * var496.wid] & 1 != 0) {
                                                                var70 = var61 >= 0 && var61 < var496.wid && var461 - 1 >= 0 && var461 - 1 < var496.hei && var496.collisions[var61 + (var461 - 1) * var496.wid] & 512 != 0;
                                                            } else {
                                                                var70 = true;
                                                            }
                                                        } else {
                                                            var70 = false;
                                                        }
                                                    } else {
                                                        var70 = false;
                                                    }
                                                } else {
                                                    var70 = false;
                                                }
                                            } else {
                                                var70 = true;
                                            }
                                        } else {
                                            var70 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (g._level == null) {
                                                var496 = null;
                                            } else {
                                                var496 = g._level.map;
                                            }
                                            if (var61 >= 0 && var61 < var496.wid && var461 >= 0 && var461 < var496.hei) {
                                                if (var496.collisions[var61 + var461 * var496.wid] & 8 != 0) {
                                                    if (var61 < 0 || var61 >= var496.wid || var461 + 1 < 0 || var461 + 1 >= var496.hei || var496.collisions[var61 + (var461 + 1) * var496.wid] & 1 != 0) {
                                                        var70 = var61 >= 0 && var61 < var496.wid && var461 - 1 >= 0 && var461 - 1 < var496.hei && var496.collisions[var61 + (var461 - 1) * var496.wid] & 512 != 0;
                                                    } else {
                                                        var70 = true;
                                                    }
                                                } else {
                                                    var70 = false;
                                                }
                                            } else {
                                                var70 = false;
                                            }
                                        } else {
                                            var70 = false;
                                        }
                                    }
                                    if (!var70) {
                                        if (g._level == null) {
                                            var550 = null;
                                        } else {
                                            var550 = g._level.map;
                                        }
                                        var552 = cast(null, Int);
                                        wid11 = var550.wid;
                                        var555 = var61 + var461 * var550.wid;
                                        if (var555 >= var550.fastSpots.length) {
                                            var72 = false;
                                        } else {
                                            fastSpots4 = cast var550.fastSpots;
                                            var560 = var550.fastSpots[var555];
                                            if (var560 != null) {
                                                if (var552 > 31) {
                                                    var564 = var560.high;
                                                } else {
                                                    var564 = var560.low;
                                                }
                                                var72 = var564 & 1 << var552 != 0;
                                            } else {
                                                var72 = false;
                                            }
                                        }
                                    } else {
                                        var72 = true;
                                    }
                                    if (!var72) {
                                        var460 = false;
                                        break;
                                    }
                                    var570 = var459 - var455;
                                    var459 = var570;
                                    if (var570 < 0) {
                                        var61 += var62;
                                        var459 += var452;
                                    }
                                }
                            } else {
                                var576 = var42 + 1;
                                for (var577 in var226...var576) {
                                    if (g._level == null) {
                                        var579 = null;
                                    } else {
                                        var579 = g._level.map;
                                    }
                                    if (var577 >= 0 && var577 < var579.wid && var61 >= 0 && var61 < var579.hei) {
                                        if (var577 >= 0 && var577 < var579.wid && var61 >= 0 && var61 < var579.hei) {
                                            wid12 = var579.wid;
                                            var601 = var579.collisions[var577 + var61 * var579.wid] & 1 != 0;
                                        } else {
                                            var601 = true;
                                        }
                                        if (var601) {
                                            wid13 = var579.wid;
                                            if (var579.collisions[var577 + var61 * var579.wid] & 4 == 0) {
                                                if (false) {
                                                    if (g._level == null) {
                                                        var615 = null;
                                                    } else {
                                                        var615 = g._level.map;
                                                    }
                                                    if (var577 >= 0 && var577 < var615.wid && var61 >= 0 && var61 < var615.hei) {
                                                        if (var615.collisions[var577 + var61 * var615.wid] & 8 != 0) {
                                                            if (var577 < 0 || var577 >= var615.wid || var61 + 1 < 0 || var61 + 1 >= var615.hei || var615.collisions[var577 + (var61 + 1) * var615.wid] & 1 != 0) {
                                                                var670 = var577 >= 0 && var577 < var615.wid && var61 - 1 >= 0 && var61 - 1 < var615.hei && var615.collisions[var577 + (var61 - 1) * var615.wid] & 512 != 0;
                                                            } else {
                                                                var670 = true;
                                                            }
                                                        } else {
                                                            var670 = false;
                                                        }
                                                    } else {
                                                        var670 = false;
                                                    }
                                                } else {
                                                    var670 = false;
                                                }
                                            } else {
                                                var670 = true;
                                            }
                                        } else {
                                            var670 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (g._level == null) {
                                                var615 = null;
                                            } else {
                                                var615 = g._level.map;
                                            }
                                            if (var577 >= 0 && var577 < var615.wid && var61 >= 0 && var61 < var615.hei) {
                                                if (var615.collisions[var577 + var61 * var615.wid] & 8 != 0) {
                                                    if (var577 < 0 || var577 >= var615.wid || var61 + 1 < 0 || var61 + 1 >= var615.hei || var615.collisions[var577 + (var61 + 1) * var615.wid] & 1 != 0) {
                                                        var670 = var577 >= 0 && var577 < var615.wid && var61 - 1 >= 0 && var61 - 1 < var615.hei && var615.collisions[var577 + (var61 - 1) * var615.wid] & 512 != 0;
                                                    } else {
                                                        var670 = true;
                                                    }
                                                } else {
                                                    var670 = false;
                                                }
                                            } else {
                                                var670 = false;
                                            }
                                        } else {
                                            var670 = false;
                                        }
                                    }
                                    if (!var670) {
                                        if (g._level == null) {
                                            var672 = null;
                                        } else {
                                            var672 = g._level.map;
                                        }
                                        var674 = cast(null, Int);
                                        wid14 = var672.wid;
                                        var677 = var577 + var61 * var672.wid;
                                        if (var677 >= var672.fastSpots.length) {
                                            var680 = false;
                                        } else {
                                            fastSpots5 = cast var672.fastSpots;
                                            var683 = var672.fastSpots[var677];
                                            if (var683 != null) {
                                                if (var674 > 31) {
                                                    var687 = var683.high;
                                                } else {
                                                    var687 = var683.low;
                                                }
                                                var680 = var687 & 1 << var674 != 0;
                                            } else {
                                                var680 = false;
                                            }
                                        }
                                    } else {
                                        var680 = true;
                                    }
                                    if (!var680) {
                                        var460 = false;
                                        break;
                                    }
                                    var693 = var459 - var455;
                                    var459 = var693;
                                    if (var693 < 0) {
                                        var61 += var62;
                                        var459 += var452;
                                    }
                                }
                            }
                            var181 = var460;
                        }
                    } else {
                        var697 = var190;
                        var698 = var203;
                        var699 = var212;
                        var700 = var225;
                        if (false) {
                            var73 = g.isPositionEmptyWithoutOneWay;
                        } else {
                            var73 = g.isPositionEmpty;
                        }
                        if (var73(var190, var203) && var73(var212, var225)) {
                            var704 = var225 - var203;
                            var705 = var212 - var190;
                            var707 = (var704 < 0 ? -var704 : var704);
                            var709 = (var705 < 0 ? -var705 : var705);
                            var710 = var707 > var709;
                            if (var707 > var709) {
                                var697 = var203;
                                var698 = var190;
                                var699 = var225;
                                var700 = var212;
                            }
                            if (var699 < var697) {
                                var711 = var697;
                                var697 = var699;
                                var699 = var711;
                                var712 = var698;
                                var698 = var700;
                                var700 = var712;
                            }
                            var713 = var699 - var697;
                            var714 = var700 - var698;
                            var718 = Math.floor((var700 - var698 < 0 ? -var714 : var714));
                            var722 = Math.floor(var713 / 2.0);
                            var723 = var698;
                            var724 = (var698 < var700 ? 1 : -1);
                            var725 = true;
                            if (var710) {
                                var728 = var699 + 1;
                                for (var729 in var697...var728) {
                                    if (!var73(var723, var729)) {
                                        var725 = false;
                                        break;
                                    }
                                    var732 = var722 - var718;
                                    var722 = var732;
                                    if (var732 < 0) {
                                        var723 += var724;
                                        var722 += var713;
                                    }
                                }
                            } else {
                                var738 = var699 + 1;
                                for (var739 in var697...var738) {
                                    if (!var73(var739, var723)) {
                                        var725 = false;
                                        break;
                                    }
                                    var742 = var722 - var718;
                                    var722 = var742;
                                    if (var742 < 0) {
                                        var723 += var724;
                                        var722 += var713;
                                    }
                                }
                            }
                            var181 = var725;
                        } else {
                            var181 = false;
                        }
                    }
                }
            } else {
                var181 = false;
            }
            if (var181 && e1.canBeHitBy(g)) {
                if (e1 == null) {
                    var748 = g.dir;
                } else {
                    gCx5 = g.cx;
                    gCx6 = g.cx;
                    gXr3 = g.xr;
                    var752 = gCx6 + g.xr;
                    e1Cx7 = e1.cx;
                    e1Cx8 = e1.cx;
                    e1Xr3 = e1.xr;
                    var748 = ((e1Cx8 + e1.xr) * 24.0 < var752 * 24.0 ? -1 : 1);
                }
                e1.bump(var748 * 0.3, -0.2, null);
                var infPower: Dynamic = inf.power;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                a.addTag(9);
                a.carrier = g;
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
        var infRadius: Float = inf.radius;
        var infPower2: Dynamic = inf.power;
        if (infPower2 == null) {
            var772 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(infPower2);
            switch (typeof2) {
                case TInt, TFloat:
                    var772 = cast(infPower2, Float);
                case TBool:
                    var772 = (cast(infPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(var80):
                    if (var80 != hl.types.ArrayBase) {
                        if (var80 != String) {
                            var772 = 0.0;
                        } else {
                            if (infPower2 == null) {
                                var87 = null;
                            } else {
                                var87 = Std.string(infPower2);
                            }
                            var772 = cast(Std.parseInt("0x" + var87.substr(1, 999)), Int);
                        }
                    } else {
                        var83 = infPower2;
                        if (var83.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var791 = var83[0];
                                if (null == null) {
                                    var800 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var805 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var805;
                                    var800 = 0.9 + ((Std.int(var805) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var818 = var791 * var800;
                                if (Type.typeof(var83[0]) == Type.ValueType.TInt) {
                                    var831 = Std.int((var818 > 0.0 ? var818 + 0.5 : (var818 < 0.0 ? var818 - 0.5 : 0.0)));
                                } else {
                                    var831 = var818;
                                }
                                var772 = var831;
                            } else {
                                var772 = var83[0];
                            }
                        } else {
                            if (false) {
                                var772 = (var83[0] + var83[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var849 = var83[0];
                                    var772 = var849 + Math.random() * (var83[1] - var849);
                                } else {
                                    var865 = var83[0];
                                    var873 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var873;
                                    var772 = var865 + ((Std.int(var873) & 1073741823) : Int) % 10007 / 10007.0 * (var83[1] - var865);
                                }
                            }
                        }
                    }
                default:
                    var772 = 0.0;
            }
        }
        if (!(0.0 >= var772) && g._level != null) {
            for (var20 in g._level.listCurrentQuadElements) {
                if (var20 == null) {
                    var909 = 99999.0;
                } else {
                    if (var20 == null) {
                        var911 = 99999.0;
                    } else {
                        gCx7 = g.cx;
                        gCx8 = g.cx;
                        gXr4 = g.xr;
                        var916 = gCx8 + g.xr;
                        cx2 = var20.cx;
                        cx3 = var20.cx;
                        xr2 = var20.xr;
                        var921 = var916 - (cx3 + var20.xr);
                        gCy5 = g.cy;
                        gCy6 = g.cy;
                        gYr3 = g.yr;
                        var925 = gCy6 + g.yr;
                        gHei = g.hei;
                        var927 = var925 - 0.020833333333333332 * g.hei;
                        cy2 = var20.cy;
                        cy3 = var20.cy;
                        yr2 = var20.yr;
                        var931 = cy3 + var20.yr;
                        hei2 = var20.hei;
                        var933 = var931 - 0.020833333333333332 * var20.hei;
                        var911 = var921 * var921 + (var927 - var933) * (var927 - var933);
                    }
                    var909 = Math.sqrt(var911);
                }
                if (var909 < infRadius) {
                    intensityFromDist = g.getIntensityFromDist(var20, infRadius);
                    var940 = var772 * intensityFromDist;
                    if (var772 * intensityFromDist <= 0.0) {
                        continue;
                    }
                    var942 = true;
                    if (g.parent != null) {
                        gParent = g.parent;
                        var942 = Std.is(g.parent, en.Hero);
                    }
                    if (var942) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var940, null, var20);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, var940, null, var20);
                    }
                }
            }
        }
    }

    public function doSlash(): Void {
        var var14: Null<Float>;
        var var120: Float;
        var var127: Int;
        var pf: Platform;
        var e: tool.Team.TeamIterator;
        var var158: Float;
        var relativeTo3: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var165: Float;
        var relativeTo2: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var175: Float;
        var e1Radius: Float;
        var var177: Float;
        var widPx2: Float;
        var var188: Float;
        var relativeTo4: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var195: Float;
        var relativeTo5: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var206: Float;
        var e1Radius2: Float;
        var var208: Float;
        var widPx3: Float;
        var var42: Bool;
        var var219: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var235: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var248: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var259: Float;
        var e1Hei: Float;
        var var263: Float;
        var e1Hei2: Float;
        var var267: Float;
        var widPx4: Float;
        var var44: Bool;
        var var279: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var295: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var308: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var319: Float;
        var e1Hei3: Float;
        var var323: Float;
        var e1Hei4: Float;
        var var327: Float;
        var widPx5: Float;
        var var155: Bool;
        var var341: Float;
        var relativeTo14: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var348: Float;
        var relativeTo15: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var359: Float;
        var e1Radius3: Float;
        var var361: Float;
        var widPx6: Float;
        var var367: Float;
        var relativeTo16: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var374: Float;
        var relativeTo17: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var385: Float;
        var e1Radius4: Float;
        var var387: Float;
        var widPx7: Float;
        var var392: Bool;
        var var394: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var410: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var423: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var434: Float;
        var e1Hei5: Float;
        var var438: Float;
        var e1Hei6: Float;
        var var442: Float;
        var heiPx2: Float;
        var var447: Bool;
        var var449: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var465: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var478: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var489: Float;
        var e1Hei7: Float;
        var var493: Float;
        var e1Hei8: Float;
        var var497: Float;
        var heiPx3: Float;
        var var507: Float;
        var relativeTo26: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var512: Float;
        var relativeTo27: Entity;
        var var523: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var537: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var551: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var565: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var571: Float;
        var e1Hei9: Float;
        var var575: Float;
        var widPx8: Float;
        var var588: Float;
        var e1Radius5: Float;
        var var590: Float;
        var widPx9: Float;
        var var592: Float;
        var e1Radius6: Float;
        var var603: Float;
        var relativeTo32: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var608: Float;
        var relativeTo33: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var622: Float;
        var widPx10: Float;
        var var626: Float;
        var e1Radius7: Float;
        var var633: Float;
        var relativeTo34: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var638: Float;
        var relativeTo35: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var650: Float;
        var widPx11: Float;
        var var656: Float;
        var e1Radius8: Float;
        var var661: Bool;
        var var664: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var678: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var692: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var706: Float;
        var e1Hei10: Float;
        var var710: Float;
        var heiPx4: Float;
        var var714: Float;
        var e1Radius9: Float;
        var var719: Bool;
        var var722: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var736: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var750: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var764: Float;
        var e1Hei11: Float;
        var var768: Float;
        var heiPx5: Float;
        var var772: Float;
        var e1Radius10: Float;
        var var801: Bool;
        var var49: LevelMap;
        var e1Cx15: Int;
        var e1Cy15: Int;
        var wid2: Int;
        var e1Cx16: Int;
        var var804: Int;
        var e1Cy16: Int;
        var var815: Bool;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var824: Int;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var830: Float;
        var hei9: Float;
        var var837: Int;
        var e1Cx17: Int;
        var e1Cx18: Float;
        var e1Xr8: Float;
        var var846: Int;
        var e1Cy17: Int;
        var e1Cy18: Float;
        var e1Yr8: Float;
        var var852: Float;
        var e1Hei12: Float;
        var var859: Int;
        var var860: Int;
        var var57: Int;
        var var58: Int;
        var var59: Int;
        var var862: LevelMap;
        var wid3: Int;
        var var881: Bool;
        var wid5: Int;
        var var51: LevelMap;
        var var900: Array<Int>;
        var var901: Int;
        var var903: Int;
        var var905: Int;
        var var65: Bool;
        var var948: LevelMap;
        var var950: Int;
        var wid6: Int;
        var var953: Int;
        var var67: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var68: SpotFlags;
        var var961: Int;
        var var967: LevelMap;
        var wid7: Int;
        var var989: Bool;
        var wid8: Int;
        var var63: LevelMap;
        var var1008: Array<Int>;
        var var1009: Int;
        var var1011: Int;
        var var1013: Int;
        var var69: Bool;
        var var1058: LevelMap;
        var var1060: Int;
        var wid9: Int;
        var var1063: Int;
        var var70: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var1068: SpotFlags;
        var var1072: Int;
        var var1077: Bool;
        var var1080: Int;
        var var1081: Int;
        var var1083: Int;
        var var1085: Int;
        var var1086: Bool;
        var var1087: Int;
        var var1088: Int;
        var var1089: Int;
        var var1090: Int;
        var var1092: Int;
        var var1096: Int;
        var var74: Int;
        var var75: Int;
        var var1097: Bool;
        var var77: Int;
        var var1100: LevelMap;
        var wid4: Int;
        var var1119: Bool;
        var wid10: Int;
        var var1133: LevelMap;
        var var1139: Array<Int>;
        var var1140: Int;
        var var1142: Int;
        var var1144: Int;
        var var83: Bool;
        var var1187: LevelMap;
        var var1189: Int;
        var wid11: Int;
        var var1192: Int;
        var var85: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1197: SpotFlags;
        var var1201: Int;
        var var1207: Int;
        var var1213: Int;
        var var1216: LevelMap;
        var wid12: Int;
        var var1238: Bool;
        var wid13: Int;
        var var1252: LevelMap;
        var var1258: Array<Int>;
        var var1259: Int;
        var var1261: Int;
        var var1263: Int;
        var var1307: Bool;
        var var1309: LevelMap;
        var var1311: Int;
        var wid14: Int;
        var var1314: Int;
        var var1317: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1320: SpotFlags;
        var var1324: Int;
        var var1330: Int;
        var var1334: Int;
        var var1335: Int;
        var var1336: Int;
        var var1337: Int;
        var var86: ((Int, Int) -> Bool);
        var var1341: Int;
        var var1342: Int;
        var var1344: Int;
        var var1346: Int;
        var var1347: Bool;
        var var1348: Int;
        var var1349: Int;
        var var1350: Int;
        var var1351: Int;
        var var1355: Int;
        var var1359: Int;
        var var1360: Int;
        var var1361: Int;
        var var1362: Bool;
        var var1365: Int;
        var var1367: Bool;
        var var1369: Int;
        var var1375: Int;
        var var1377: Bool;
        var var1379: Int;
        var infProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var dir4: Int;
        var dir5: Int;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("slash");
        var fx2: Fx = this._level.fx;
        var var97: Float = (this.cx + this.xr) * 24.0 + this.dir * 40;
        var var105: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var dir2: Int = this.dir;
        var var13: Null<Float> = 0.75;
        if (this.affects[133].length > 0) {
            var14 = super.get_slowFactor();
        } else {
            var14 = cast 1;
        }
        fx2.playEnmAnim("trackerAtkFx/fxTrackerAtk", var97, var105, dir2, var13, var14, null);
        this.bashAtk.playReleaseSfx(null, null, false, 0.0, null);
        var dir3: Int = this.dir;
        if (super.get_pf() == null) {
            var120 = 0.0;
        } else {
            var var124: Float = this.cx + this.xr;
            if (dir3 == -1) {
                var127 = super.get_pf().left;
            } else {
                pf = super.get_pf();
                var127 = pf.left + pf.wid - 1 + 1;
            }
            var var135: Float = var124 - var127;
            var120 = (var135 < 0.0 ? -var135 : var135);
        }
        if (var120 > 1.6) {
            this.bdx = this.dx = 0.0;
            this.dx = this.dir;
        }
        if (ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugArea(this.hitArea, null);
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        if (this._team == null) {
            e = null;
        } else {
            var var146: tool.Team = this._team;
            e = var146.opponentsIterator.reset(var146);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var e1CanBeHitBy: Bool = e1.canBeHitBy(this);
            if (e1CanBeHitBy) {
                var hitArea2: tool.Area = this.hitArea;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (hitArea2.isCircle) {
                            if (hitArea2.relativeTo == null) {
                                var158 = hitArea2.x;
                            } else {
                                relativeTo3 = hitArea2.relativeTo;
                                cx2 = relativeTo3.cx;
                                cx3 = relativeTo3.cx;
                                xr2 = relativeTo3.xr;
                                var165 = (cx3 + relativeTo3.xr) * 24.0;
                                relativeTo2 = hitArea2.relativeTo;
                                var158 = var165 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            e1Cx = e1.cx;
                            e1Cx2 = e1.cx;
                            e1Xr = e1.xr;
                            var175 = (e1Cx2 + e1.xr) * 24.0;
                            e1Radius = e1.radius;
                            var177 = var175 - e1.radius;
                            widPx2 = hitArea2.widPx;
                            if (var158 >= var177 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (hitArea2.relativeTo == null) {
                                    var188 = hitArea2.x;
                                } else {
                                    relativeTo4 = hitArea2.relativeTo;
                                    cx4 = relativeTo4.cx;
                                    cx5 = relativeTo4.cx;
                                    xr3 = relativeTo4.xr;
                                    var195 = (cx5 + relativeTo4.xr) * 24.0;
                                    relativeTo5 = hitArea2.relativeTo;
                                    var188 = var195 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                e1Cx3 = e1.cx;
                                e1Cx4 = e1.cx;
                                e1Xr2 = e1.xr;
                                var206 = (e1Cx4 + e1.xr) * 24.0;
                                e1Radius2 = e1.radius;
                                var208 = var206 + e1.radius;
                                widPx3 = hitArea2.widPx;
                                var42 = var188 < var208 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var42 = false;
                            }
                            if (var42) {
                                if (hitArea2.relativeTo == null) {
                                    var219 = hitArea2.y;
                                } else {
                                    relativeTo6 = hitArea2.relativeTo;
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo7 = hitArea2.relativeTo;
                                        cy2 = relativeTo7.cy;
                                        cy3 = relativeTo7.cy;
                                        yr2 = relativeTo7.yr;
                                        var235 = (cy3 + relativeTo7.yr) * 24.0;
                                        relativeTo8 = hitArea2.relativeTo;
                                        var219 = var235 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo9 = hitArea2.relativeTo;
                                        cy4 = relativeTo9.cy;
                                        cy5 = relativeTo9.cy;
                                        yr3 = relativeTo9.yr;
                                        var248 = (cy5 + relativeTo9.yr) * 24.0;
                                        hei2 = relativeTo9.hei;
                                        var219 = var248 - relativeTo9.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                e1Cy = e1.cy;
                                e1Cy2 = e1.cy;
                                e1Yr = e1.yr;
                                var259 = (e1Cy2 + e1.yr) * 24.0;
                                e1Hei = e1.hei;
                                var263 = var259 - e1.hei * 0.5;
                                e1Hei2 = e1.hei;
                                var267 = var263 - e1.hei * 0.5;
                                widPx4 = hitArea2.widPx;
                                var44 = var219 >= var267 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var44 = false;
                            }
                            if (var44) {
                                if (hitArea2.relativeTo == null) {
                                    var279 = hitArea2.y;
                                } else {
                                    relativeTo10 = hitArea2.relativeTo;
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo11 = hitArea2.relativeTo;
                                        cy6 = relativeTo11.cy;
                                        cy7 = relativeTo11.cy;
                                        yr4 = relativeTo11.yr;
                                        var295 = (cy7 + relativeTo11.yr) * 24.0;
                                        relativeTo12 = hitArea2.relativeTo;
                                        var279 = var295 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo13 = hitArea2.relativeTo;
                                        cy8 = relativeTo13.cy;
                                        cy9 = relativeTo13.cy;
                                        yr5 = relativeTo13.yr;
                                        var308 = (cy9 + relativeTo13.yr) * 24.0;
                                        hei3 = relativeTo13.hei;
                                        var279 = var308 - relativeTo13.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                e1Cy3 = e1.cy;
                                e1Cy4 = e1.cy;
                                e1Yr2 = e1.yr;
                                var319 = (e1Cy4 + e1.yr) * 24.0;
                                e1Hei3 = e1.hei;
                                var323 = var319 - e1.hei * 0.5;
                                e1Hei4 = e1.hei;
                                var327 = var323 + e1.hei * 0.5;
                                widPx5 = hitArea2.widPx;
                                var155 = var279 < var327 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var155 = false;
                            }
                        } else {
                            if (hitArea2.relativeTo == null) {
                                var341 = hitArea2.x;
                            } else {
                                relativeTo14 = hitArea2.relativeTo;
                                cx6 = relativeTo14.cx;
                                cx7 = relativeTo14.cx;
                                xr4 = relativeTo14.xr;
                                var348 = (cx7 + relativeTo14.xr) * 24.0;
                                relativeTo15 = hitArea2.relativeTo;
                                var341 = var348 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            e1Cx5 = e1.cx;
                            e1Cx6 = e1.cx;
                            e1Xr3 = e1.xr;
                            var359 = (e1Cx6 + e1.xr) * 24.0;
                            e1Radius3 = e1.radius;
                            var361 = var359 - e1.radius;
                            widPx6 = hitArea2.widPx;
                            if (var341 >= var361 - hitArea2.widPx * 0.5) {
                                if (hitArea2.relativeTo == null) {
                                    var367 = hitArea2.x;
                                } else {
                                    relativeTo16 = hitArea2.relativeTo;
                                    cx8 = relativeTo16.cx;
                                    cx9 = relativeTo16.cx;
                                    xr5 = relativeTo16.xr;
                                    var374 = (cx9 + relativeTo16.xr) * 24.0;
                                    relativeTo17 = hitArea2.relativeTo;
                                    var367 = var374 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                e1Cx7 = e1.cx;
                                e1Cx8 = e1.cx;
                                e1Xr4 = e1.xr;
                                var385 = (e1Cx8 + e1.xr) * 24.0;
                                e1Radius4 = e1.radius;
                                var387 = var385 + e1.radius;
                                widPx7 = hitArea2.widPx;
                                var392 = var367 < var387 + hitArea2.widPx * 0.5;
                            } else {
                                var392 = false;
                            }
                            if (var392) {
                                if (hitArea2.relativeTo == null) {
                                    var394 = hitArea2.y;
                                } else {
                                    relativeTo18 = hitArea2.relativeTo;
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = hitArea2.relativeTo;
                                        cy10 = relativeTo19.cy;
                                        cy11 = relativeTo19.cy;
                                        yr6 = relativeTo19.yr;
                                        var410 = (cy11 + relativeTo19.yr) * 24.0;
                                        relativeTo20 = hitArea2.relativeTo;
                                        var394 = var410 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo21 = hitArea2.relativeTo;
                                        cy12 = relativeTo21.cy;
                                        cy13 = relativeTo21.cy;
                                        yr7 = relativeTo21.yr;
                                        var423 = (cy13 + relativeTo21.yr) * 24.0;
                                        hei4 = relativeTo21.hei;
                                        var394 = var423 - relativeTo21.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                e1Cy5 = e1.cy;
                                e1Cy6 = e1.cy;
                                e1Yr3 = e1.yr;
                                var434 = (e1Cy6 + e1.yr) * 24.0;
                                e1Hei5 = e1.hei;
                                var438 = var434 - e1.hei * 0.5;
                                e1Hei6 = e1.hei;
                                var442 = var438 - e1.hei * 0.5;
                                heiPx2 = hitArea2.heiPx;
                                var447 = var394 >= var442 - hitArea2.heiPx * 0.5;
                            } else {
                                var447 = false;
                            }
                            if (var447) {
                                if (hitArea2.relativeTo == null) {
                                    var449 = hitArea2.y;
                                } else {
                                    relativeTo22 = hitArea2.relativeTo;
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo23 = hitArea2.relativeTo;
                                        cy14 = relativeTo23.cy;
                                        cy15 = relativeTo23.cy;
                                        yr8 = relativeTo23.yr;
                                        var465 = (cy15 + relativeTo23.yr) * 24.0;
                                        relativeTo24 = hitArea2.relativeTo;
                                        var449 = var465 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo25 = hitArea2.relativeTo;
                                        cy16 = relativeTo25.cy;
                                        cy17 = relativeTo25.cy;
                                        yr9 = relativeTo25.yr;
                                        var478 = (cy17 + relativeTo25.yr) * 24.0;
                                        hei5 = relativeTo25.hei;
                                        var449 = var478 - relativeTo25.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                e1Cy7 = e1.cy;
                                e1Cy8 = e1.cy;
                                e1Yr4 = e1.yr;
                                var489 = (e1Cy8 + e1.yr) * 24.0;
                                e1Hei7 = e1.hei;
                                var493 = var489 - e1.hei * 0.5;
                                e1Hei8 = e1.hei;
                                var497 = var493 + e1.hei * 0.5;
                                heiPx3 = hitArea2.heiPx;
                                var155 = var449 < var497 + hitArea2.heiPx * 0.5;
                            } else {
                                var155 = false;
                            }
                        }
                    } else {
                        if (hitArea2.isCircle) {
                            if (hitArea2.relativeTo == null) {
                                var507 = hitArea2.x;
                            } else {
                                relativeTo26 = hitArea2.relativeTo;
                                cx10 = relativeTo26.cx;
                                cx11 = relativeTo26.cx;
                                xr6 = relativeTo26.xr;
                                var512 = cx11 + relativeTo26.xr;
                                relativeTo27 = hitArea2.relativeTo;
                                var507 = var512 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            if (hitArea2.relativeTo == null) {
                                var523 = hitArea2.y;
                            } else {
                                relativeTo28 = hitArea2.relativeTo;
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo29 = hitArea2.relativeTo;
                                    cy18 = relativeTo29.cy;
                                    cy19 = relativeTo29.cy;
                                    yr10 = relativeTo29.yr;
                                    var537 = cy19 + relativeTo29.yr;
                                    relativeTo30 = hitArea2.relativeTo;
                                    var523 = var537 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    relativeTo31 = hitArea2.relativeTo;
                                    cy20 = relativeTo31.cy;
                                    cy21 = relativeTo31.cy;
                                    yr11 = relativeTo31.yr;
                                    var551 = cy21 + relativeTo31.yr;
                                    hei6 = relativeTo31.hei;
                                    var523 = var551 * 24.0 - relativeTo31.hei * 0.5 + hitArea2.y;
                                }
                            }
                            e1Cx9 = e1.cx;
                            e1Cx10 = e1.cx;
                            e1Xr5 = e1.xr;
                            var565 = (e1Cx10 + e1.xr) * 24.0;
                            e1Cy9 = e1.cy;
                            e1Cy10 = e1.cy;
                            e1Yr5 = e1.yr;
                            var571 = (e1Cy10 + e1.yr) * 24.0;
                            e1Hei9 = e1.hei;
                            var575 = var571 - e1.hei * 0.5;
                            widPx8 = hitArea2.widPx;
                            var588 = hitArea2.widPx / 24.0 * 24.0 * 0.5;
                            e1Radius5 = e1.radius;
                            var590 = var588 + e1.radius;
                            widPx9 = hitArea2.widPx;
                            var592 = hitArea2.widPx / 24.0;
                            e1Radius6 = e1.radius;
                            var155 = (var507 - var565) * (var507 - var565) + (var523 - var575) * (var523 - var575) <= var590 * (var592 * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (hitArea2.relativeTo == null) {
                                var603 = hitArea2.x;
                            } else {
                                relativeTo32 = hitArea2.relativeTo;
                                cx12 = relativeTo32.cx;
                                cx13 = relativeTo32.cx;
                                xr7 = relativeTo32.xr;
                                var608 = cx13 + relativeTo32.xr;
                                relativeTo33 = hitArea2.relativeTo;
                                var603 = var608 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            e1Cx11 = e1.cx;
                            e1Cx12 = e1.cx;
                            e1Xr6 = e1.xr;
                            var622 = (e1Cx12 + e1.xr) * 24.0;
                            widPx10 = hitArea2.widPx;
                            var626 = var603 - hitArea2.widPx * 0.5;
                            e1Radius7 = e1.radius;
                            if (var622 >= var626 - e1.radius * 0.75) {
                                if (hitArea2.relativeTo == null) {
                                    var633 = hitArea2.x;
                                } else {
                                    relativeTo34 = hitArea2.relativeTo;
                                    cx14 = relativeTo34.cx;
                                    cx15 = relativeTo34.cx;
                                    xr8 = relativeTo34.xr;
                                    var638 = cx15 + relativeTo34.xr;
                                    relativeTo35 = hitArea2.relativeTo;
                                    var633 = var638 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                e1Cx13 = e1.cx;
                                e1Cx14 = e1.cx;
                                e1Xr7 = e1.xr;
                                var650 = e1Cx14 + e1.xr;
                                widPx11 = hitArea2.widPx;
                                var656 = var633 + hitArea2.widPx * 0.5;
                                e1Radius8 = e1.radius;
                                var661 = var650 * 24.0 < var656 + e1.radius * 0.75;
                            } else {
                                var661 = false;
                            }
                            if (var661) {
                                if (hitArea2.relativeTo == null) {
                                    var664 = hitArea2.y;
                                } else {
                                    relativeTo36 = hitArea2.relativeTo;
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo37 = hitArea2.relativeTo;
                                        cy22 = relativeTo37.cy;
                                        cy23 = relativeTo37.cy;
                                        yr12 = relativeTo37.yr;
                                        var678 = cy23 + relativeTo37.yr;
                                        relativeTo38 = hitArea2.relativeTo;
                                        var664 = var678 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo39 = hitArea2.relativeTo;
                                        cy24 = relativeTo39.cy;
                                        cy25 = relativeTo39.cy;
                                        yr13 = relativeTo39.yr;
                                        var692 = cy25 + relativeTo39.yr;
                                        hei7 = relativeTo39.hei;
                                        var664 = var692 * 24.0 - relativeTo39.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                e1Cy11 = e1.cy;
                                e1Cy12 = e1.cy;
                                e1Yr6 = e1.yr;
                                var706 = (e1Cy12 + e1.yr) * 24.0;
                                e1Hei10 = e1.hei;
                                var710 = var706 - e1.hei * 0.5;
                                heiPx4 = hitArea2.heiPx;
                                var714 = var664 - hitArea2.heiPx * 0.5;
                                e1Radius9 = e1.radius;
                                var719 = var710 >= var714 - e1.radius * 0.75;
                            } else {
                                var719 = false;
                            }
                            if (var719) {
                                if (hitArea2.relativeTo == null) {
                                    var722 = hitArea2.y;
                                } else {
                                    relativeTo40 = hitArea2.relativeTo;
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo41 = hitArea2.relativeTo;
                                        cy26 = relativeTo41.cy;
                                        cy27 = relativeTo41.cy;
                                        yr14 = relativeTo41.yr;
                                        var736 = cy27 + relativeTo41.yr;
                                        relativeTo42 = hitArea2.relativeTo;
                                        var722 = var736 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo43 = hitArea2.relativeTo;
                                        cy28 = relativeTo43.cy;
                                        cy29 = relativeTo43.cy;
                                        yr15 = relativeTo43.yr;
                                        var750 = cy29 + relativeTo43.yr;
                                        hei8 = relativeTo43.hei;
                                        var722 = var750 * 24.0 - relativeTo43.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                e1Cy13 = e1.cy;
                                e1Cy14 = e1.cy;
                                e1Yr7 = e1.yr;
                                var764 = (e1Cy14 + e1.yr) * 24.0;
                                e1Hei11 = e1.hei;
                                var768 = var764 - e1.hei * 0.5;
                                heiPx5 = hitArea2.heiPx;
                                var772 = var722 + hitArea2.heiPx * 0.5;
                                e1Radius10 = e1.radius;
                                var155 = var768 < var772 + e1.radius * 0.75;
                            } else {
                                var155 = false;
                            }
                        }
                    }
                } else {
                    var155 = false;
                }
            } else {
                var155 = false;
            }
            if (var155) {
                var is2: Bool = Std.is(e1, en.inter.Door);
                if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var801 = false;
                } else {
                    if (this._level == null) {
                        var49 = null;
                    } else {
                        var49 = this._level.map;
                    }
                    e1Cx15 = e1.cx;
                    e1Cy15 = e1.cy;
                    if (e1Cx15 >= 0 && e1Cx15 < var49.wid && e1Cy15 >= 0 && e1Cy15 < var49.hei) {
                        wid2 = var49.wid;
                        var801 = var49.collisions[e1Cx15 + e1Cy15 * var49.wid] & 1 != 0;
                    } else {
                        var801 = true;
                    }
                }
                if (var801) {
                    e1Cx16 = e1.cx;
                    var804 = e1.cx - 1;
                    e1Cy16 = e1.cy;
                    var815 = super.sightCheckCase(var804, e1.cy, false, null) || super.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    cx16 = this.cx;
                    cx17 = this.cx;
                    xr9 = this.xr;
                    var824 = Std.int((cx17 + this.xr) * 24.0 / 24.0);
                    cy30 = this.cy;
                    cy31 = this.cy;
                    yr16 = this.yr;
                    var830 = (cy31 + this.yr) * 24.0;
                    hei9 = this.hei;
                    var837 = Std.int((var830 - this.hei * 0.5) / 24.0);
                    e1Cx17 = e1.cx;
                    e1Cx18 = e1.cx;
                    e1Xr8 = e1.xr;
                    var846 = Std.int((e1Cx18 + e1.xr) * 24.0 / 24.0);
                    e1Cy17 = e1.cy;
                    e1Cy18 = e1.cy;
                    e1Yr8 = e1.yr;
                    var852 = (e1Cy18 + e1.yr) * 24.0;
                    e1Hei12 = e1.hei;
                    var859 = Std.int((var852 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var860 = var824;
                        var57 = var837;
                        var58 = var846;
                        var59 = var859;
                        if (this._level == null) {
                            var862 = null;
                        } else {
                            var862 = this._level.map;
                        }
                        if (var824 >= 0 && var824 < var862.wid && var837 >= 0 && var837 < var862.hei) {
                            if (var824 >= 0 && var824 < var862.wid && var837 >= 0 && var837 < var862.hei) {
                                wid3 = var862.wid;
                                var881 = var862.collisions[var824 + var837 * var862.wid] & 1 != 0;
                            } else {
                                var881 = true;
                            }
                            if (var881) {
                                wid5 = var862.wid;
                                if (var862.collisions[var824 + var837 * var862.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var51 = null;
                                        } else {
                                            var51 = this._level.map;
                                        }
                                        if (var824 >= 0 && var824 < var51.wid && var837 >= 0 && var837 < var51.hei) {
                                            var900 = var51.collisions;
                                            var901 = var51.wid;
                                            var903 = var824 + var837 * var901;
                                            var905 = var900[var903];
                                            if (var905 & 8 != 0) {
                                                if (var824 < 0 || var824 >= var51.wid || var837 + 1 < 0 || var837 + 1 >= var51.hei || var51.collisions[var824 + (var837 + 1) * var51.wid] & 1 != 0) {
                                                    var65 = var824 >= 0 && var824 < var51.wid && var837 - 1 >= 0 && var837 - 1 < var51.hei && var51.collisions[var824 + (var837 - 1) * var51.wid] & 512 != 0;
                                                } else {
                                                    var65 = true;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                } else {
                                    var65 = true;
                                }
                            } else {
                                var65 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var51 = null;
                                } else {
                                    var51 = this._level.map;
                                }
                                if (var824 >= 0 && var824 < var51.wid && var837 >= 0 && var837 < var51.hei) {
                                    var900 = var51.collisions;
                                    var901 = var51.wid;
                                    var903 = var824 + var837 * var901;
                                    var905 = var900[var903];
                                    if (var905 & 8 != 0) {
                                        if (var824 < 0 || var824 >= var51.wid || var837 + 1 < 0 || var837 + 1 >= var51.hei || var51.collisions[var824 + (var837 + 1) * var51.wid] & 1 != 0) {
                                            var65 = var824 >= 0 && var824 < var51.wid && var837 - 1 >= 0 && var837 - 1 < var51.hei && var51.collisions[var824 + (var837 - 1) * var51.wid] & 512 != 0;
                                        } else {
                                            var65 = true;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                } else {
                                    var65 = false;
                                }
                            } else {
                                var65 = false;
                            }
                        }
                        if (!var65) {
                            if (this._level == null) {
                                var948 = null;
                            } else {
                                var948 = this._level.map;
                            }
                            var950 = cast(null, Int);
                            wid6 = var948.wid;
                            var953 = var824 + var837 * var948.wid;
                            if (var953 >= var948.fastSpots.length) {
                                var67 = false;
                            } else {
                                fastSpots2 = cast var948.fastSpots;
                                var68 = var948.fastSpots[var953];
                                if (var68 != null) {
                                    if (var950 > 31) {
                                        var961 = var68.high;
                                    } else {
                                        var961 = var68.low;
                                    }
                                    var67 = var961 & 1 << var950 != 0;
                                } else {
                                    var67 = false;
                                }
                            }
                        } else {
                            var67 = true;
                        }
                        if (var67) {
                            if (this._level == null) {
                                var967 = null;
                            } else {
                                var967 = this._level.map;
                            }
                            if (var846 >= 0 && var846 < var967.wid && var859 >= 0 && var859 < var967.hei) {
                                if (var846 >= 0 && var846 < var967.wid && var859 >= 0 && var859 < var967.hei) {
                                    wid7 = var967.wid;
                                    var989 = var967.collisions[var846 + var859 * var967.wid] & 1 != 0;
                                } else {
                                    var989 = true;
                                }
                                if (var989) {
                                    wid8 = var967.wid;
                                    if (var967.collisions[var846 + var859 * var967.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var63 = null;
                                            } else {
                                                var63 = this._level.map;
                                            }
                                            if (var846 >= 0 && var846 < var63.wid && var859 >= 0 && var859 < var63.hei) {
                                                var1008 = var63.collisions;
                                                var1009 = var63.wid;
                                                var1011 = var846 + var859 * var1009;
                                                var1013 = var1008[var1011];
                                                if (var1013 & 8 != 0) {
                                                    if (var846 < 0 || var846 >= var63.wid || var859 + 1 < 0 || var859 + 1 >= var63.hei || var63.collisions[var846 + (var859 + 1) * var63.wid] & 1 != 0) {
                                                        var69 = var846 >= 0 && var846 < var63.wid && var859 - 1 >= 0 && var859 - 1 < var63.hei && var63.collisions[var846 + (var859 - 1) * var63.wid] & 512 != 0;
                                                    } else {
                                                        var69 = true;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        } else {
                                            var69 = false;
                                        }
                                    } else {
                                        var69 = true;
                                    }
                                } else {
                                    var69 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var63 = null;
                                    } else {
                                        var63 = this._level.map;
                                    }
                                    if (var846 >= 0 && var846 < var63.wid && var859 >= 0 && var859 < var63.hei) {
                                        var1008 = var63.collisions;
                                        var1009 = var63.wid;
                                        var1011 = var846 + var859 * var1009;
                                        var1013 = var1008[var1011];
                                        if (var1013 & 8 != 0) {
                                            if (var846 < 0 || var846 >= var63.wid || var859 + 1 < 0 || var859 + 1 >= var63.hei || var63.collisions[var846 + (var859 + 1) * var63.wid] & 1 != 0) {
                                                var69 = var846 >= 0 && var846 < var63.wid && var859 - 1 >= 0 && var859 - 1 < var63.hei && var63.collisions[var846 + (var859 - 1) * var63.wid] & 512 != 0;
                                            } else {
                                                var69 = true;
                                            }
                                        } else {
                                            var69 = false;
                                        }
                                    } else {
                                        var69 = false;
                                    }
                                } else {
                                    var69 = false;
                                }
                            }
                            if (!var69) {
                                if (this._level == null) {
                                    var1058 = null;
                                } else {
                                    var1058 = this._level.map;
                                }
                                var1060 = cast(null, Int);
                                wid9 = var1058.wid;
                                var1063 = var846 + var859 * var1058.wid;
                                if (var1063 >= var1058.fastSpots.length) {
                                    var70 = false;
                                } else {
                                    fastSpots3 = cast var1058.fastSpots;
                                    var1068 = var1058.fastSpots[var1063];
                                    if (var1068 != null) {
                                        if (var1060 > 31) {
                                            var1072 = var1068.high;
                                        } else {
                                            var1072 = var1068.low;
                                        }
                                        var70 = var1072 & 1 << var1060 != 0;
                                    } else {
                                        var70 = false;
                                    }
                                }
                            } else {
                                var70 = true;
                            }
                            var1077 = !var70;
                        } else {
                            var1077 = true;
                        }
                        if (var1077) {
                            var815 = false;
                        } else {
                            var1080 = var859 - var837;
                            var1081 = var846 - var824;
                            var1083 = (var1080 < 0 ? -var1080 : var1080);
                            var1085 = (var1081 < 0 ? -var1081 : var1081);
                            var1086 = var1083 > var1085;
                            if (var1083 > var1085) {
                                var860 = var837;
                                var57 = var824;
                                var58 = var859;
                                var59 = var846;
                            }
                            if (var58 < var860) {
                                var1087 = var860;
                                var860 = var58;
                                var58 = var1087;
                                var1088 = var57;
                                var57 = var59;
                                var59 = var1088;
                            }
                            var1089 = var58 - var860;
                            var1090 = var59 - var57;
                            var1092 = Math.floor((var59 - var57 < 0 ? -var1090 : var1090));
                            var1096 = Math.floor(var1089 / 2.0);
                            var74 = var57;
                            var75 = (var57 < var59 ? 1 : -1);
                            var1097 = true;
                            if (var1086) {
                                var77 = var58 + 1;
                                for (var1098 in var860...var77) {
                                    if (this._level == null) {
                                        var1100 = null;
                                    } else {
                                        var1100 = this._level.map;
                                    }
                                    if (var74 >= 0 && var74 < var1100.wid && var1098 >= 0 && var1098 < var1100.hei) {
                                        if (var74 >= 0 && var74 < var1100.wid && var1098 >= 0 && var1098 < var1100.hei) {
                                            wid4 = var1100.wid;
                                            var1119 = var1100.collisions[var74 + var1098 * var1100.wid] & 1 != 0;
                                        } else {
                                            var1119 = true;
                                        }
                                        if (var1119) {
                                            wid10 = var1100.wid;
                                            if (var1100.collisions[var74 + var1098 * var1100.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1133 = null;
                                                    } else {
                                                        var1133 = this._level.map;
                                                    }
                                                    if (var74 >= 0 && var74 < var1133.wid && var1098 >= 0 && var1098 < var1133.hei) {
                                                        var1139 = var1133.collisions;
                                                        var1140 = var1133.wid;
                                                        var1142 = var74 + var1098 * var1140;
                                                        var1144 = var1139[var1142];
                                                        if (var1144 & 8 != 0) {
                                                            if (var74 < 0 || var74 >= var1133.wid || var1098 + 1 < 0 || var1098 + 1 >= var1133.hei || var1133.collisions[var74 + (var1098 + 1) * var1133.wid] & 1 != 0) {
                                                                var83 = var74 >= 0 && var74 < var1133.wid && var1098 - 1 >= 0 && var1098 - 1 < var1133.hei && var1133.collisions[var74 + (var1098 - 1) * var1133.wid] & 512 != 0;
                                                            } else {
                                                                var83 = true;
                                                            }
                                                        } else {
                                                            var83 = false;
                                                        }
                                                    } else {
                                                        var83 = false;
                                                    }
                                                } else {
                                                    var83 = false;
                                                }
                                            } else {
                                                var83 = true;
                                            }
                                        } else {
                                            var83 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var1133 = null;
                                            } else {
                                                var1133 = this._level.map;
                                            }
                                            if (var74 >= 0 && var74 < var1133.wid && var1098 >= 0 && var1098 < var1133.hei) {
                                                var1139 = var1133.collisions;
                                                var1140 = var1133.wid;
                                                var1142 = var74 + var1098 * var1140;
                                                var1144 = var1139[var1142];
                                                if (var1144 & 8 != 0) {
                                                    if (var74 < 0 || var74 >= var1133.wid || var1098 + 1 < 0 || var1098 + 1 >= var1133.hei || var1133.collisions[var74 + (var1098 + 1) * var1133.wid] & 1 != 0) {
                                                        var83 = var74 >= 0 && var74 < var1133.wid && var1098 - 1 >= 0 && var1098 - 1 < var1133.hei && var1133.collisions[var74 + (var1098 - 1) * var1133.wid] & 512 != 0;
                                                    } else {
                                                        var83 = true;
                                                    }
                                                } else {
                                                    var83 = false;
                                                }
                                            } else {
                                                var83 = false;
                                            }
                                        } else {
                                            var83 = false;
                                        }
                                    }
                                    if (!var83) {
                                        if (this._level == null) {
                                            var1187 = null;
                                        } else {
                                            var1187 = this._level.map;
                                        }
                                        var1189 = cast(null, Int);
                                        wid11 = var1187.wid;
                                        var1192 = var74 + var1098 * var1187.wid;
                                        if (var1192 >= var1187.fastSpots.length) {
                                            var85 = false;
                                        } else {
                                            fastSpots4 = cast var1187.fastSpots;
                                            var1197 = var1187.fastSpots[var1192];
                                            if (var1197 != null) {
                                                if (var1189 > 31) {
                                                    var1201 = var1197.high;
                                                } else {
                                                    var1201 = var1197.low;
                                                }
                                                var85 = var1201 & 1 << var1189 != 0;
                                            } else {
                                                var85 = false;
                                            }
                                        }
                                    } else {
                                        var85 = true;
                                    }
                                    if (!var85) {
                                        var1097 = false;
                                        break;
                                    }
                                    var1207 = var1096 - var1092;
                                    var1096 = var1207;
                                    if (var1207 < 0) {
                                        var74 += var75;
                                        var1096 += var1089;
                                    }
                                }
                            } else {
                                var1213 = var58 + 1;
                                for (var1214 in var860...var1213) {
                                    if (this._level == null) {
                                        var1216 = null;
                                    } else {
                                        var1216 = this._level.map;
                                    }
                                    if (var1214 >= 0 && var1214 < var1216.wid && var74 >= 0 && var74 < var1216.hei) {
                                        if (var1214 >= 0 && var1214 < var1216.wid && var74 >= 0 && var74 < var1216.hei) {
                                            wid12 = var1216.wid;
                                            var1238 = var1216.collisions[var1214 + var74 * var1216.wid] & 1 != 0;
                                        } else {
                                            var1238 = true;
                                        }
                                        if (var1238) {
                                            wid13 = var1216.wid;
                                            if (var1216.collisions[var1214 + var74 * var1216.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1252 = null;
                                                    } else {
                                                        var1252 = this._level.map;
                                                    }
                                                    if (var1214 >= 0 && var1214 < var1252.wid && var74 >= 0 && var74 < var1252.hei) {
                                                        var1258 = var1252.collisions;
                                                        var1259 = var1252.wid;
                                                        var1261 = var1214 + var74 * var1259;
                                                        var1263 = var1258[var1261];
                                                        if (var1263 & 8 != 0) {
                                                            if (var1214 < 0 || var1214 >= var1252.wid || var74 + 1 < 0 || var74 + 1 >= var1252.hei || var1252.collisions[var1214 + (var74 + 1) * var1252.wid] & 1 != 0) {
                                                                var1307 = var1214 >= 0 && var1214 < var1252.wid && var74 - 1 >= 0 && var74 - 1 < var1252.hei && var1252.collisions[var1214 + (var74 - 1) * var1252.wid] & 512 != 0;
                                                            } else {
                                                                var1307 = true;
                                                            }
                                                        } else {
                                                            var1307 = false;
                                                        }
                                                    } else {
                                                        var1307 = false;
                                                    }
                                                } else {
                                                    var1307 = false;
                                                }
                                            } else {
                                                var1307 = true;
                                            }
                                        } else {
                                            var1307 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var1252 = null;
                                            } else {
                                                var1252 = this._level.map;
                                            }
                                            if (var1214 >= 0 && var1214 < var1252.wid && var74 >= 0 && var74 < var1252.hei) {
                                                var1258 = var1252.collisions;
                                                var1259 = var1252.wid;
                                                var1261 = var1214 + var74 * var1259;
                                                var1263 = var1258[var1261];
                                                if (var1263 & 8 != 0) {
                                                    if (var1214 < 0 || var1214 >= var1252.wid || var74 + 1 < 0 || var74 + 1 >= var1252.hei || var1252.collisions[var1214 + (var74 + 1) * var1252.wid] & 1 != 0) {
                                                        var1307 = var1214 >= 0 && var1214 < var1252.wid && var74 - 1 >= 0 && var74 - 1 < var1252.hei && var1252.collisions[var1214 + (var74 - 1) * var1252.wid] & 512 != 0;
                                                    } else {
                                                        var1307 = true;
                                                    }
                                                } else {
                                                    var1307 = false;
                                                }
                                            } else {
                                                var1307 = false;
                                            }
                                        } else {
                                            var1307 = false;
                                        }
                                    }
                                    if (!var1307) {
                                        if (this._level == null) {
                                            var1309 = null;
                                        } else {
                                            var1309 = this._level.map;
                                        }
                                        var1311 = cast(null, Int);
                                        wid14 = var1309.wid;
                                        var1314 = var1214 + var74 * var1309.wid;
                                        if (var1314 >= var1309.fastSpots.length) {
                                            var1317 = false;
                                        } else {
                                            fastSpots5 = cast var1309.fastSpots;
                                            var1320 = var1309.fastSpots[var1314];
                                            if (var1320 != null) {
                                                if (var1311 > 31) {
                                                    var1324 = var1320.high;
                                                } else {
                                                    var1324 = var1320.low;
                                                }
                                                var1317 = var1324 & 1 << var1311 != 0;
                                            } else {
                                                var1317 = false;
                                            }
                                        }
                                    } else {
                                        var1317 = true;
                                    }
                                    if (!var1317) {
                                        var1097 = false;
                                        break;
                                    }
                                    var1330 = var1096 - var1092;
                                    var1096 = var1330;
                                    if (var1330 < 0) {
                                        var74 += var75;
                                        var1096 += var1089;
                                    }
                                }
                            }
                            var815 = var1097;
                        }
                    } else {
                        var1334 = var824;
                        var1335 = var837;
                        var1336 = var846;
                        var1337 = var859;
                        if (false) {
                            var86 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var86 = this.isPositionEmpty;
                        }
                        if (var86(var824, var837) && var86(var846, var859)) {
                            var1341 = var859 - var837;
                            var1342 = var846 - var824;
                            var1344 = (var1341 < 0 ? -var1341 : var1341);
                            var1346 = (var1342 < 0 ? -var1342 : var1342);
                            var1347 = var1344 > var1346;
                            if (var1344 > var1346) {
                                var1334 = var837;
                                var1335 = var824;
                                var1336 = var859;
                                var1337 = var846;
                            }
                            if (var1336 < var1334) {
                                var1348 = var1334;
                                var1334 = var1336;
                                var1336 = var1348;
                                var1349 = var1335;
                                var1335 = var1337;
                                var1337 = var1349;
                            }
                            var1350 = var1336 - var1334;
                            var1351 = var1337 - var1335;
                            var1355 = Math.floor((var1337 - var1335 < 0 ? -var1351 : var1351));
                            var1359 = Math.floor(var1350 / 2.0);
                            var1360 = var1335;
                            var1361 = (var1335 < var1337 ? 1 : -1);
                            var1362 = true;
                            if (var1347) {
                                var1365 = var1336 + 1;
                                for (var1366 in var1334...var1365) {
                                    var1367 = var86(var1360, var1366);
                                    if (!var1367) {
                                        var1362 = false;
                                        break;
                                    }
                                    var1369 = var1359 - var1355;
                                    var1359 = var1369;
                                    if (var1369 < 0) {
                                        var1360 += var1361;
                                        var1359 += var1350;
                                    }
                                }
                            } else {
                                var1375 = var1336 + 1;
                                for (var1376 in var1334...var1375) {
                                    var1377 = var86(var1376, var1360);
                                    if (!var1377) {
                                        var1362 = false;
                                        break;
                                    }
                                    var1379 = var1359 - var1355;
                                    var1359 = var1379;
                                    if (var1379 < 0) {
                                        var1360 += var1361;
                                        var1359 += var1350;
                                    }
                                }
                            }
                            var815 = var1362;
                        } else {
                            var815 = false;
                        }
                    }
                }
            } else {
                var815 = false;
            }
            if (var815) {
                tool.atk.AttackUtils.hit(atk, e1);
                if (atk.isSuccess()) {
                    infProps = inf.props;
                    e1.setAffectS(8, cast(inf.props.stunTime, Float), 0.0, null);
                    dir4 = this.dir;
                    e1.bump(this.dir * 0.03, 0.0, null);
                } else {
                    if (atk.hitResult == HitResult.Block) {
                        this.hitCounts = null;
                        dir5 = this.dir;
                        super.bump(-this.dir * 0.03, 0.0, null);
                    }
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        var var3: LevelMap;
        var var85: LevelMap;
        var cx2: Int;
        var var87: Int;
        var yr2: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var109: LevelMap;
        var var111: Int;
        var var112: Int;
        var var128: Float;
        var var18: Float;
        var var135: Float;
        var var148: Float;
        var aTarget2: Entity;
        var var42: Bool;
        var var159: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var var191: Bool;
        var var196: Int;
        var var209: Int;
        var var218: Int;
        var var231: Int;
        var var232: Int;
        var var233: Int;
        var var234: Int;
        var var46: Int;
        var var236: LevelMap;
        var var269: LevelMap;
        var var51: Bool;
        var var323: LevelMap;
        var var325: Int;
        var var328: Int;
        var var54: Bool;
        var var55: SpotFlags;
        var var333: Int;
        var var339: LevelMap;
        var var21: LevelMap;
        var var57: Bool;
        var var430: LevelMap;
        var var432: Int;
        var var435: Int;
        var var58: Bool;
        var var440: SpotFlags;
        var var444: Int;
        var var449: Bool;
        var var452: Int;
        var var453: Int;
        var var455: Int;
        var var457: Int;
        var var458: Bool;
        var var459: Int;
        var var460: Int;
        var var461: Int;
        var var462: Int;
        var var464: Int;
        var var468: Int;
        var var62: Int;
        var var63: Int;
        var var469: Bool;
        var var65: Int;
        var var472: LevelMap;
        var wid2: Int;
        var var491: Bool;
        var wid3: Int;
        var var505: LevelMap;
        var var511: Array<Int>;
        var var512: Int;
        var var514: Int;
        var var516: Int;
        var var71: Bool;
        var var559: LevelMap;
        var var561: Int;
        var wid4: Int;
        var var564: Int;
        var var73: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var569: SpotFlags;
        var var573: Int;
        var var579: Int;
        var var585: Int;
        var var588: LevelMap;
        var wid5: Int;
        var var610: Bool;
        var wid6: Int;
        var var624: LevelMap;
        var var630: Array<Int>;
        var var631: Int;
        var var633: Int;
        var var635: Int;
        var var679: Bool;
        var var681: LevelMap;
        var var683: Int;
        var wid7: Int;
        var var686: Int;
        var var689: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var692: SpotFlags;
        var var696: Int;
        var var702: Int;
        var var706: Int;
        var var707: Int;
        var var708: Int;
        var var709: Int;
        var var74: ((Int, Int) -> Bool);
        var var713: Int;
        var var714: Int;
        var var716: Int;
        var var718: Int;
        var var719: Bool;
        var var720: Int;
        var var721: Int;
        var var722: Int;
        var var723: Int;
        var var727: Int;
        var var731: Int;
        var var732: Int;
        var var733: Int;
        var var734: Bool;
        var var737: Int;
        var var739: Bool;
        var var741: Int;
        var var747: Int;
        var var749: Bool;
        var var751: Int;
        var aTarget4: Entity;
        var var761: Float;
        var var771: Float;
        var var785: Float;
        var aTarget5: Entity;
        var var792: Int;
        var var806: Float;
        var var810: Float;
        var var813: Int;
        var pf2: Platform;
        var var822: Float;
        var move2: tool.AutoMove;
        var pf3: Platform;
        var aTarget6: Entity;
        var var837: Int;
        var var851: Int;
        var pf: Platform;
        var var861: LevelMap;
        var var864: LevelMap;
        var cx4: Int;
        var var869: Int;
        var yr3: Float;
        var var889: LevelMap;
        var var923: Bool;
        var var903: LevelMap;
        var var905: Int;
        var var906: Int;
        var hitArea2: tool.Area;
        var aTarget7: Entity;
        var var943: Float;
        var relativeTo2: Entity;
        var var975: Float;
        var relativeTo3: Entity;
        var var1006: Bool;
        var var1008: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var1067: Bool;
        var var1069: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var939: Bool;
        var var1131: Float;
        var relativeTo8: Entity;
        var var1157: Float;
        var relativeTo9: Entity;
        var var1182: Bool;
        var var1184: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var1237: Bool;
        var var1239: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var1297: Float;
        var relativeTo14: Entity;
        var var1313: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var1355: Float;
        var var1365: Float;
        var var1394: Float;
        var relativeTo17: Entity;
        var var1424: Float;
        var relativeTo18: Entity;
        var var1452: Bool;
        var var1455: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var1510: Bool;
        var var1513: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        if (this._level != null) {
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (var3 != null) {
                if (this._level == null) {
                    var85 = null;
                } else {
                    var85 = this._level.map;
                }
                cx2 = this.cx;
                var87 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var85.wid || var87 < 0 || var87 >= var85.hei || var85.collisions[cx2 + var87 * var85.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var109 = null;
                            } else {
                                var109 = this._level.map;
                            }
                            var111 = this.cx;
                            var112 = this.cy;
                            var19 = var111 >= 0 && var111 < var109.wid && var112 >= 0 && var112 < var109.hei && var109.collisions[var111 + var112 * var109.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var109 = null;
                        } else {
                            var109 = this._level.map;
                        }
                        var111 = this.cx;
                        var112 = this.cy;
                        var19 = var111 >= 0 && var111 < var109.wid && var112 >= 0 && var112 < var109.hei && var109.collisions[var111 + var112 * var109.wid] & 512 != 0;
                    } else {
                        var19 = false;
                    }
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (!var19) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var range: Null<Float> = super.getOldSkillInfos("bomb").props.distance;
            var aTarget3: Entity = this.aTarget;
            if (aTarget3 == null) {
                var128 = 99999.0;
            } else {
                if (aTarget3 == null) {
                    var18 = 99999.0;
                } else {
                    var135 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var148 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    var18 = var135 * var135 + var148 * var148;
                }
                var128 = Math.sqrt(var18);
            }
            if (cast(range, Float) * 0.5 >= var128) {
                aTarget2 = this.aTarget;
                if (!Std.is(aTarget2, en.inter.Door) && !Std.is(aTarget2, en.active.EtheralDoorSocle)) {
                    var42 = false;
                } else {
                    if (this._level == null) {
                        var159 = null;
                    } else {
                        var159 = this._level.map;
                    }
                    cx3 = aTarget2.cx;
                    cy2 = aTarget2.cy;
                    var42 = cx3 < 0 || cx3 >= var159.wid || cy2 < 0 || cy2 >= var159.hei || var159.collisions[cx3 + cy2 * var159.wid] & 1 != 0;
                }
                if (var42) {
                    var191 = super.sightCheckCase(aTarget2.cx - 1, aTarget2.cy, false, null) || super.sightCheckCase(aTarget2.cx + 1, aTarget2.cy, false, null);
                } else {
                    var18 = (this.cx + this.xr) * 24.0 / 24.0;
                    var196 = Std.int(var18);
                    var209 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var218 = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                    var231 = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                    if (null != null) {
                        var232 = var196;
                        var233 = var209;
                        var234 = var218;
                        var46 = var231;
                        if (this._level == null) {
                            var236 = null;
                        } else {
                            var236 = this._level.map;
                        }
                        if (var196 >= 0 && var196 < var236.wid && var209 >= 0 && var209 < var236.hei) {
                            if (var196 < 0 || var196 >= var236.wid || var209 < 0 || var209 >= var236.hei || var236.collisions[var196 + var209 * var236.wid] & 1 != 0 && var236.collisions[var196 + var209 * var236.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var269 = null;
                                    } else {
                                        var269 = this._level.map;
                                    }
                                    if (var196 >= 0 && var196 < var269.wid && var209 >= 0 && var209 < var269.hei) {
                                        if (var269.collisions[var196 + var209 * var269.wid] & 8 != 0) {
                                            if (var196 < 0 || var196 >= var269.wid || var209 + 1 < 0 || var209 + 1 >= var269.hei || var269.collisions[var196 + (var209 + 1) * var269.wid] & 1 != 0) {
                                                var51 = var196 >= 0 && var196 < var269.wid && var209 - 1 >= 0 && var209 - 1 < var269.hei && var269.collisions[var196 + (var209 - 1) * var269.wid] & 512 != 0;
                                            } else {
                                                var51 = true;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var269 = null;
                                } else {
                                    var269 = this._level.map;
                                }
                                if (var196 >= 0 && var196 < var269.wid && var209 >= 0 && var209 < var269.hei) {
                                    if (var269.collisions[var196 + var209 * var269.wid] & 8 != 0) {
                                        if (var196 < 0 || var196 >= var269.wid || var209 + 1 < 0 || var209 + 1 >= var269.hei || var269.collisions[var196 + (var209 + 1) * var269.wid] & 1 != 0) {
                                            var51 = var196 >= 0 && var196 < var269.wid && var209 - 1 >= 0 && var209 - 1 < var269.hei && var269.collisions[var196 + (var209 - 1) * var269.wid] & 512 != 0;
                                        } else {
                                            var51 = true;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = false;
                            }
                        }
                        if (!var51) {
                            if (this._level == null) {
                                var323 = null;
                            } else {
                                var323 = this._level.map;
                            }
                            var325 = cast(null, Int);
                            var328 = var196 + var209 * var323.wid;
                            if (var328 >= var323.fastSpots.length) {
                                var54 = false;
                            } else {
                                var55 = var323.fastSpots[var328];
                                if (var55 != null) {
                                    if (var325 > 31) {
                                        var333 = var55.high;
                                    } else {
                                        var333 = var55.low;
                                    }
                                    var54 = var333 & 1 << var325 != 0;
                                } else {
                                    var54 = false;
                                }
                            }
                        } else {
                            var54 = true;
                        }
                        if (var54) {
                            if (this._level == null) {
                                var339 = null;
                            } else {
                                var339 = this._level.map;
                            }
                            if (var218 >= 0 && var218 < var339.wid && var231 >= 0 && var231 < var339.hei) {
                                if (var218 < 0 || var218 >= var339.wid || var231 < 0 || var231 >= var339.hei || var339.collisions[var218 + var231 * var339.wid] & 1 != 0 && var339.collisions[var218 + var231 * var339.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var21 = null;
                                        } else {
                                            var21 = this._level.map;
                                        }
                                        if (var218 >= 0 && var218 < var21.wid && var231 >= 0 && var231 < var21.hei) {
                                            if (var21.collisions[var218 + var231 * var21.wid] & 8 != 0) {
                                                if (var218 < 0 || var218 >= var21.wid || var231 + 1 < 0 || var231 + 1 >= var21.hei || var21.collisions[var218 + (var231 + 1) * var21.wid] & 1 != 0) {
                                                    var57 = var218 >= 0 && var218 < var21.wid && var231 - 1 >= 0 && var231 - 1 < var21.hei && var21.collisions[var218 + (var231 - 1) * var21.wid] & 512 != 0;
                                                } else {
                                                    var57 = true;
                                                }
                                            } else {
                                                var57 = false;
                                            }
                                        } else {
                                            var57 = false;
                                        }
                                    } else {
                                        var57 = false;
                                    }
                                } else {
                                    var57 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var21 = null;
                                    } else {
                                        var21 = this._level.map;
                                    }
                                    if (var218 >= 0 && var218 < var21.wid && var231 >= 0 && var231 < var21.hei) {
                                        if (var21.collisions[var218 + var231 * var21.wid] & 8 != 0) {
                                            if (var218 < 0 || var218 >= var21.wid || var231 + 1 < 0 || var231 + 1 >= var21.hei || var21.collisions[var218 + (var231 + 1) * var21.wid] & 1 != 0) {
                                                var57 = var218 >= 0 && var218 < var21.wid && var231 - 1 >= 0 && var231 - 1 < var21.hei && var21.collisions[var218 + (var231 - 1) * var21.wid] & 512 != 0;
                                            } else {
                                                var57 = true;
                                            }
                                        } else {
                                            var57 = false;
                                        }
                                    } else {
                                        var57 = false;
                                    }
                                } else {
                                    var57 = false;
                                }
                            }
                            if (!var57) {
                                if (this._level == null) {
                                    var430 = null;
                                } else {
                                    var430 = this._level.map;
                                }
                                var432 = cast(null, Int);
                                var435 = var218 + var231 * var430.wid;
                                if (var435 >= var430.fastSpots.length) {
                                    var58 = false;
                                } else {
                                    var440 = var430.fastSpots[var435];
                                    if (var440 != null) {
                                        if (var432 > 31) {
                                            var444 = var440.high;
                                        } else {
                                            var444 = var440.low;
                                        }
                                        var58 = var444 & 1 << var432 != 0;
                                    } else {
                                        var58 = false;
                                    }
                                }
                            } else {
                                var58 = true;
                            }
                            var449 = !var58;
                        } else {
                            var449 = true;
                        }
                        if (var449) {
                            var191 = false;
                        } else {
                            var452 = var231 - var209;
                            var453 = var218 - var196;
                            var455 = (var452 < 0 ? -var452 : var452);
                            var457 = (var453 < 0 ? -var453 : var453);
                            var458 = var455 > var457;
                            if (var455 > var457) {
                                var232 = var209;
                                var233 = var196;
                                var234 = var231;
                                var46 = var218;
                            }
                            if (var234 < var232) {
                                var459 = var232;
                                var232 = var234;
                                var234 = var459;
                                var460 = var233;
                                var233 = var46;
                                var46 = var460;
                            }
                            var461 = var234 - var232;
                            var462 = var46 - var233;
                            var464 = Math.floor((var46 - var233 < 0 ? -var462 : var462));
                            var468 = Math.floor(var461 / 2.0);
                            var62 = var233;
                            var63 = (var233 < var46 ? 1 : -1);
                            var469 = true;
                            if (var458) {
                                var65 = var234 + 1;
                                for (var470 in var232...var65) {
                                    if (this._level == null) {
                                        var472 = null;
                                    } else {
                                        var472 = this._level.map;
                                    }
                                    if (var62 >= 0 && var62 < var472.wid && var470 >= 0 && var470 < var472.hei) {
                                        if (var62 >= 0 && var62 < var472.wid && var470 >= 0 && var470 < var472.hei) {
                                            wid2 = var472.wid;
                                            var491 = var472.collisions[var62 + var470 * var472.wid] & 1 != 0;
                                        } else {
                                            var491 = true;
                                        }
                                        if (var491) {
                                            wid3 = var472.wid;
                                            if (var472.collisions[var62 + var470 * var472.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var505 = null;
                                                    } else {
                                                        var505 = this._level.map;
                                                    }
                                                    if (var62 >= 0 && var62 < var505.wid && var470 >= 0 && var470 < var505.hei) {
                                                        var511 = var505.collisions;
                                                        var512 = var505.wid;
                                                        var514 = var62 + var470 * var512;
                                                        var516 = var511[var514];
                                                        if (var516 & 8 != 0) {
                                                            if (var62 < 0 || var62 >= var505.wid || var470 + 1 < 0 || var470 + 1 >= var505.hei || var505.collisions[var62 + (var470 + 1) * var505.wid] & 1 != 0) {
                                                                var71 = var62 >= 0 && var62 < var505.wid && var470 - 1 >= 0 && var470 - 1 < var505.hei && var505.collisions[var62 + (var470 - 1) * var505.wid] & 512 != 0;
                                                            } else {
                                                                var71 = true;
                                                            }
                                                        } else {
                                                            var71 = false;
                                                        }
                                                    } else {
                                                        var71 = false;
                                                    }
                                                } else {
                                                    var71 = false;
                                                }
                                            } else {
                                                var71 = true;
                                            }
                                        } else {
                                            var71 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var505 = null;
                                            } else {
                                                var505 = this._level.map;
                                            }
                                            if (var62 >= 0 && var62 < var505.wid && var470 >= 0 && var470 < var505.hei) {
                                                var511 = var505.collisions;
                                                var512 = var505.wid;
                                                var514 = var62 + var470 * var512;
                                                var516 = var511[var514];
                                                if (var516 & 8 != 0) {
                                                    if (var62 < 0 || var62 >= var505.wid || var470 + 1 < 0 || var470 + 1 >= var505.hei || var505.collisions[var62 + (var470 + 1) * var505.wid] & 1 != 0) {
                                                        var71 = var62 >= 0 && var62 < var505.wid && var470 - 1 >= 0 && var470 - 1 < var505.hei && var505.collisions[var62 + (var470 - 1) * var505.wid] & 512 != 0;
                                                    } else {
                                                        var71 = true;
                                                    }
                                                } else {
                                                    var71 = false;
                                                }
                                            } else {
                                                var71 = false;
                                            }
                                        } else {
                                            var71 = false;
                                        }
                                    }
                                    if (!var71) {
                                        if (this._level == null) {
                                            var559 = null;
                                        } else {
                                            var559 = this._level.map;
                                        }
                                        var561 = cast(null, Int);
                                        wid4 = var559.wid;
                                        var564 = var62 + var470 * var559.wid;
                                        if (var564 >= var559.fastSpots.length) {
                                            var73 = false;
                                        } else {
                                            fastSpots2 = cast var559.fastSpots;
                                            var569 = var559.fastSpots[var564];
                                            if (var569 != null) {
                                                if (var561 > 31) {
                                                    var573 = var569.high;
                                                } else {
                                                    var573 = var569.low;
                                                }
                                                var73 = var573 & 1 << var561 != 0;
                                            } else {
                                                var73 = false;
                                            }
                                        }
                                    } else {
                                        var73 = true;
                                    }
                                    if (!var73) {
                                        var469 = false;
                                        break;
                                    }
                                    var579 = var468 - var464;
                                    var468 = var579;
                                    if (var579 < 0) {
                                        var62 += var63;
                                        var468 += var461;
                                    }
                                }
                            } else {
                                var585 = var234 + 1;
                                for (var586 in var232...var585) {
                                    if (this._level == null) {
                                        var588 = null;
                                    } else {
                                        var588 = this._level.map;
                                    }
                                    if (var586 >= 0 && var586 < var588.wid && var62 >= 0 && var62 < var588.hei) {
                                        if (var586 >= 0 && var586 < var588.wid && var62 >= 0 && var62 < var588.hei) {
                                            wid5 = var588.wid;
                                            var610 = var588.collisions[var586 + var62 * var588.wid] & 1 != 0;
                                        } else {
                                            var610 = true;
                                        }
                                        if (var610) {
                                            wid6 = var588.wid;
                                            if (var588.collisions[var586 + var62 * var588.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var624 = null;
                                                    } else {
                                                        var624 = this._level.map;
                                                    }
                                                    if (var586 >= 0 && var586 < var624.wid && var62 >= 0 && var62 < var624.hei) {
                                                        var630 = var624.collisions;
                                                        var631 = var624.wid;
                                                        var633 = var586 + var62 * var631;
                                                        var635 = var630[var633];
                                                        if (var635 & 8 != 0) {
                                                            if (var586 < 0 || var586 >= var624.wid || var62 + 1 < 0 || var62 + 1 >= var624.hei || var624.collisions[var586 + (var62 + 1) * var624.wid] & 1 != 0) {
                                                                var679 = var586 >= 0 && var586 < var624.wid && var62 - 1 >= 0 && var62 - 1 < var624.hei && var624.collisions[var586 + (var62 - 1) * var624.wid] & 512 != 0;
                                                            } else {
                                                                var679 = true;
                                                            }
                                                        } else {
                                                            var679 = false;
                                                        }
                                                    } else {
                                                        var679 = false;
                                                    }
                                                } else {
                                                    var679 = false;
                                                }
                                            } else {
                                                var679 = true;
                                            }
                                        } else {
                                            var679 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var624 = null;
                                            } else {
                                                var624 = this._level.map;
                                            }
                                            if (var586 >= 0 && var586 < var624.wid && var62 >= 0 && var62 < var624.hei) {
                                                var630 = var624.collisions;
                                                var631 = var624.wid;
                                                var633 = var586 + var62 * var631;
                                                var635 = var630[var633];
                                                if (var635 & 8 != 0) {
                                                    if (var586 < 0 || var586 >= var624.wid || var62 + 1 < 0 || var62 + 1 >= var624.hei || var624.collisions[var586 + (var62 + 1) * var624.wid] & 1 != 0) {
                                                        var679 = var586 >= 0 && var586 < var624.wid && var62 - 1 >= 0 && var62 - 1 < var624.hei && var624.collisions[var586 + (var62 - 1) * var624.wid] & 512 != 0;
                                                    } else {
                                                        var679 = true;
                                                    }
                                                } else {
                                                    var679 = false;
                                                }
                                            } else {
                                                var679 = false;
                                            }
                                        } else {
                                            var679 = false;
                                        }
                                    }
                                    if (!var679) {
                                        if (this._level == null) {
                                            var681 = null;
                                        } else {
                                            var681 = this._level.map;
                                        }
                                        var683 = cast(null, Int);
                                        wid7 = var681.wid;
                                        var686 = var586 + var62 * var681.wid;
                                        if (var686 >= var681.fastSpots.length) {
                                            var689 = false;
                                        } else {
                                            fastSpots3 = cast var681.fastSpots;
                                            var692 = var681.fastSpots[var686];
                                            if (var692 != null) {
                                                if (var683 > 31) {
                                                    var696 = var692.high;
                                                } else {
                                                    var696 = var692.low;
                                                }
                                                var689 = var696 & 1 << var683 != 0;
                                            } else {
                                                var689 = false;
                                            }
                                        }
                                    } else {
                                        var689 = true;
                                    }
                                    if (!var689) {
                                        var469 = false;
                                        break;
                                    }
                                    var702 = var468 - var464;
                                    var468 = var702;
                                    if (var702 < 0) {
                                        var62 += var63;
                                        var468 += var461;
                                    }
                                }
                            }
                            var191 = var469;
                        }
                    } else {
                        var706 = var196;
                        var707 = var209;
                        var708 = var218;
                        var709 = var231;
                        if (false) {
                            var74 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var74 = this.isPositionEmpty;
                        }
                        if (var74(var196, var209) && var74(var218, var231)) {
                            var713 = var231 - var209;
                            var714 = var218 - var196;
                            var716 = (var713 < 0 ? -var713 : var713);
                            var718 = (var714 < 0 ? -var714 : var714);
                            var719 = var716 > var718;
                            if (var716 > var718) {
                                var706 = var209;
                                var707 = var196;
                                var708 = var231;
                                var709 = var218;
                            }
                            if (var708 < var706) {
                                var720 = var706;
                                var706 = var708;
                                var708 = var720;
                                var721 = var707;
                                var707 = var709;
                                var709 = var721;
                            }
                            var722 = var708 - var706;
                            var723 = var709 - var707;
                            var727 = Math.floor((var709 - var707 < 0 ? -var723 : var723));
                            var731 = Math.floor(var722 / 2.0);
                            var732 = var707;
                            var733 = (var707 < var709 ? 1 : -1);
                            var734 = true;
                            if (var719) {
                                var737 = var708 + 1;
                                for (var738 in var706...var737) {
                                    var739 = var74(var732, var738);
                                    if (!var739) {
                                        var734 = false;
                                        break;
                                    }
                                    var741 = var731 - var727;
                                    var731 = var741;
                                    if (var741 < 0) {
                                        var732 += var733;
                                        var731 += var722;
                                    }
                                }
                            } else {
                                var747 = var708 + 1;
                                for (var748 in var706...var747) {
                                    var749 = var74(var748, var732);
                                    if (!var749) {
                                        var734 = false;
                                        break;
                                    }
                                    var751 = var731 - var727;
                                    var731 = var751;
                                    if (var751 < 0) {
                                        var732 += var733;
                                        var731 += var722;
                                    }
                                }
                            }
                            var191 = var734;
                        } else {
                            var191 = false;
                        }
                    }
                }
            } else {
                var191 = false;
            }
            if (var191) {
                if (super.lookAtDelayed(this.aTarget)) {
                    this.move.stop();
                }
            } else {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    var18 = 99999.0;
                } else {
                    if (aTarget4 == null) {
                        var761 = 99999.0;
                    } else {
                        var771 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var785 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                        var761 = var771 * var771 + var785 * var785;
                    }
                    var18 = Math.sqrt(var761);
                }
                if (cast(range, Float) < var18) {
                    aTarget5 = this.aTarget;
                    if (aTarget5 == null) {
                        var792 = this.dir;
                    } else {
                        var792 = ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    if (super.get_pf() == null) {
                        var806 = 0.0;
                    } else {
                        var810 = this.cx + this.xr;
                        if (var792 == -1) {
                            var813 = super.get_pf().left;
                        } else {
                            pf2 = super.get_pf();
                            var813 = pf2.left + pf2.wid - 1 + 1;
                        }
                        var822 = var810 - var813;
                        var806 = (var822 < 0.0 ? -var822 : var822);
                    }
                    if (var806 <= 1.0) {
                        super.lookAtDelayed(this.aTarget);
                        this.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                    } else {
                        move2 = this.move;
                        pf3 = super.get_pf();
                        aTarget6 = this.aTarget;
                        if (aTarget6 == null) {
                            var837 = this.dir;
                        } else {
                            var837 = ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        if (var837 == -1) {
                            var851 = pf3.left;
                        } else {
                            var851 = pf3.left + pf3.wid - 1;
                        }
                        pf = super.get_pf();
                        move2.goto(var851, pf.walkY);
                    }
                }
            }
        }
        if (!super.hasSkillCharging()) {
            if (this._level != null) {
                if (this._level == null) {
                    var861 = null;
                } else {
                    var861 = this._level.map;
                }
                if (var861 != null) {
                    if (this._level == null) {
                        var864 = null;
                    } else {
                        var864 = this._level.map;
                    }
                    cx4 = this.cx;
                    var869 = this.cy + 1;
                    if (cx4 < 0 || cx4 >= var864.wid || var869 < 0 || var869 >= var864.hei || var864.collisions[cx4 + var869 * var864.wid] & 1 != 0) {
                        yr3 = this.yr;
                        if (this._level == null) {
                            var889 = null;
                        } else {
                            var889 = this._level.map;
                        }
                        var18 = var889.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr3 >= var18 && this.dy == 0.0) {
                            var923 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var903 = null;
                                } else {
                                    var903 = this._level.map;
                                }
                                var905 = this.cx;
                                var906 = this.cy;
                                var923 = var905 >= 0 && var905 < var903.wid && var906 >= 0 && var906 < var903.hei && var903.collisions[var905 + var906 * var903.wid] & 512 != 0;
                            } else {
                                var923 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var903 = null;
                            } else {
                                var903 = this._level.map;
                            }
                            var905 = this.cx;
                            var906 = this.cy;
                            var923 = var905 >= 0 && var905 < var903.wid && var906 >= 0 && var906 < var903.hei && var903.collisions[var905 + var906 * var903.wid] & 512 != 0;
                        } else {
                            var923 = false;
                        }
                    }
                } else {
                    var923 = false;
                }
            } else {
                var923 = false;
            }
        } else {
            var923 = false;
        }
        if (var923 && !super.aiLocked()) {
            if (this.affects[23].length <= 0 && this.aTarget != null) {
                hitArea2 = this.hitArea;
                aTarget7 = this.aTarget;
                if (aTarget7.life > 0 && !aTarget7.destroyed) {
                    if (aTarget7.useRectHitbox) {
                        if (hitArea2.isCircle) {
                            if (hitArea2.relativeTo == null) {
                                var943 = hitArea2.x;
                            } else {
                                relativeTo2 = hitArea2.relativeTo;
                                var943 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            if (var943 >= (aTarget7.cx + aTarget7.xr) * 24.0 - aTarget7.radius - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (hitArea2.relativeTo == null) {
                                    var975 = hitArea2.x;
                                } else {
                                    relativeTo3 = hitArea2.relativeTo;
                                    var975 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var1006 = var975 < (aTarget7.cx + aTarget7.xr) * 24.0 + aTarget7.radius + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var1006 = false;
                            }
                            if (var1006) {
                                if (hitArea2.relativeTo == null) {
                                    var1008 = hitArea2.y;
                                } else {
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = hitArea2.relativeTo;
                                        var1008 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo5 = hitArea2.relativeTo;
                                        var1008 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                var1067 = var1008 >= (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 - aTarget7.hei * 0.5 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var1067 = false;
                            }
                            if (var1067) {
                                if (hitArea2.relativeTo == null) {
                                    var1069 = hitArea2.y;
                                } else {
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = hitArea2.relativeTo;
                                        var1069 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo7 = hitArea2.relativeTo;
                                        var1069 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                var939 = var1069 < (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 + aTarget7.hei * 0.5 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var939 = false;
                            }
                        } else {
                            if (hitArea2.relativeTo == null) {
                                var1131 = hitArea2.x;
                            } else {
                                relativeTo8 = hitArea2.relativeTo;
                                var1131 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            if (var1131 >= (aTarget7.cx + aTarget7.xr) * 24.0 - aTarget7.radius - hitArea2.widPx * 0.5) {
                                if (hitArea2.relativeTo == null) {
                                    var1157 = hitArea2.x;
                                } else {
                                    relativeTo9 = hitArea2.relativeTo;
                                    var1157 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var1182 = var1157 < (aTarget7.cx + aTarget7.xr) * 24.0 + aTarget7.radius + hitArea2.widPx * 0.5;
                            } else {
                                var1182 = false;
                            }
                            if (var1182) {
                                if (hitArea2.relativeTo == null) {
                                    var1184 = hitArea2.y;
                                } else {
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = hitArea2.relativeTo;
                                        var1184 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo11 = hitArea2.relativeTo;
                                        var1184 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                var1237 = var1184 >= (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 - aTarget7.hei * 0.5 - hitArea2.heiPx * 0.5;
                            } else {
                                var1237 = false;
                            }
                            if (var1237) {
                                if (hitArea2.relativeTo == null) {
                                    var1239 = hitArea2.y;
                                } else {
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = hitArea2.relativeTo;
                                        var1239 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo13 = hitArea2.relativeTo;
                                        var1239 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                var939 = var1239 < (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 + aTarget7.hei * 0.5 + hitArea2.heiPx * 0.5;
                            } else {
                                var939 = false;
                            }
                        }
                    } else {
                        if (hitArea2.isCircle) {
                            if (hitArea2.relativeTo == null) {
                                var1297 = hitArea2.x;
                            } else {
                                relativeTo14 = hitArea2.relativeTo;
                                var1297 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            if (hitArea2.relativeTo == null) {
                                var1313 = hitArea2.y;
                            } else {
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = hitArea2.relativeTo;
                                    var1313 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    relativeTo16 = hitArea2.relativeTo;
                                    var1313 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var1355 = (aTarget7.cx + aTarget7.xr) * 24.0;
                            var1365 = (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5;
                            var939 = (var1297 - var1355) * (var1297 - var1355) + (var1313 - var1365) * (var1313 - var1365) <= (hitArea2.widPx / 24.0 * 24.0 * 0.5 + aTarget7.radius) * (hitArea2.widPx / 24.0 * 24.0 * 0.5 + aTarget7.radius);
                        } else {
                            if (hitArea2.relativeTo == null) {
                                var1394 = hitArea2.x;
                            } else {
                                relativeTo17 = hitArea2.relativeTo;
                                var1394 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            if ((aTarget7.cx + aTarget7.xr) * 24.0 >= var1394 - hitArea2.widPx * 0.5 - aTarget7.radius * 0.75) {
                                if (hitArea2.relativeTo == null) {
                                    var1424 = hitArea2.x;
                                } else {
                                    relativeTo18 = hitArea2.relativeTo;
                                    var1424 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var1452 = (aTarget7.cx + aTarget7.xr) * 24.0 < var1424 + hitArea2.widPx * 0.5 + aTarget7.radius * 0.75;
                            } else {
                                var1452 = false;
                            }
                            if (var1452) {
                                if (hitArea2.relativeTo == null) {
                                    var1455 = hitArea2.y;
                                } else {
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = hitArea2.relativeTo;
                                        var1455 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo20 = hitArea2.relativeTo;
                                        var1455 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                var1510 = (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 >= var1455 - hitArea2.heiPx * 0.5 - aTarget7.radius * 0.75;
                            } else {
                                var1510 = false;
                            }
                            if (var1510) {
                                if (hitArea2.relativeTo == null) {
                                    var1513 = hitArea2.y;
                                } else {
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = hitArea2.relativeTo;
                                        var1513 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo22 = hitArea2.relativeTo;
                                        var1513 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                var939 = (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 < var1513 + hitArea2.heiPx * 0.5 + aTarget7.radius * 0.75;
                            } else {
                                var939 = false;
                            }
                        }
                    }
                } else {
                    var939 = false;
                }
            } else {
                var939 = false;
            }
        } else {
            var939 = false;
        }
        if (var939 && this.aTarget.canBeDetected() && this.bashAtk.isReady()) {
            this.bashAtk.prepare(null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        if (a.source != null && Std.is(a.source, en.active.Cannon)) {
            Achievements.setAchievement(EAchievement.FEAT_KILL_PIRATE_CANNON);
        }
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.PirateChief.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.PirateChief.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var maxHitCounts2: Int = this.maxHitCounts;
        if (maxHitCounts2 >= 0 && maxHitCounts2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = maxHitCounts2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), maxHitCounts2);
            @:privateAccess out4.pos += 4;
        }
        if (this.hitCounts == null) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 1;
            var hitCounts2: Int = cast(this.hitCounts, Int);
            if (hitCounts2 >= 0 && hitCounts2 < 128) {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = hitCounts2;
            } else {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b7 = (@:privateAccess out8.b);
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), hitCounts2);
                @:privateAccess out9.pos += 4;
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("maxHitCounts");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hitCounts");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.PirateChief.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.maxHitCounts = 0;
        this.animPlayed = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var10: Int = input2.get(inPos2);
        if (var10 == 128) {
            var10 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.maxHitCounts = var10;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var19: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var get2: Int = input3.get(inPos3);
        if (get2 == 0) {
            this.hitCounts = null;
        } else {
            var input4: haxe.io.Bytes = __ctx.input;
            var inPos4: Int = __ctx.inPos;
            var var25: Int = inPos4;
            __ctx.inPos = inPos4 + 1;
            var var27: Int = input4.get(inPos4);
            if (var27 == 128) {
                var27 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.hitCounts = var27;
        }
    }
}
