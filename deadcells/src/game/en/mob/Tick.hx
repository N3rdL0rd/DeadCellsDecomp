// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
class Tick extends en.Mob {
    public static var __eclids: Array<Int> = [10536, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Tick);

    public var nextShot: Float;
    public var shotRatio: Float;
    public var sprYOffset: Float;
    public var bossDoors: Array<en.inter.door.BossDoor>;
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Tick", dmgTier, lifeTier);
        this.hei = 144.0;
        this.radius = 60.0;
        super.setAffectResist(15, 0.25);
        super.setAffectResist(23, 0.25);
        super.setAffectResist(46, 0.25);
        super.setAffectResist(133, 0.5);
        super.setAffectResist(8, 0.25);
        super.setAffectResist(89, 0.35);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.35);
        this.allowHitOverlapAnims = false;
        super.hide(1.0);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Tick {
        var e: en.mob.Tick = new en.mob.Tick(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.hidden = false;
        super.enableRepelling();
        this.visible = true;
    }

    public override function init(): Void {
        super.init();
        this.fillBossDoor();
    }

    public function fillBossDoor(): Void {
        this.bossDoors = ([] : Array<en.inter.door.BossDoor>);
        for (d in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
            if (d.cx < this.cx) {
                d.closeAndLock(null);
            }
            this.bossDoors.push(d);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var fxTick: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxTick);
        if (fxTick != null) {
            if (fxTick.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxTick.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_ROOM_MAIN_FX);
        }
        var get2: SpriteLib = Assets.lib.get("atlas/Tick.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Tick0_n.png", hxd.res.Image) : hxd.res.Image)));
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
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadSlash1", "idleLoadSlash1", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadSlash2", "idleLoadSlash2", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadAtk1", "idleLoadAtk1", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadAtk2", "idleLoadAtk2", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadJump1", "idleLoadJump1", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadJump2", "idleLoadJump2", null, null, null);
        this.spr.get_anim().registerTransition("Jump1", "idle", "jump1Idle", null, null, null);
        this.spr.get_anim().registerTransition("Jump2", "idle", "jump2Idle", null, null, null);
    }

    public override function eliteAnger(enableBump: Bool = false): Void {
        var e: tool.Team.TeamIterator;
        var var67: tool.Team;
        var e1: Entity;
        if (this.affects[35].length > 0) {
            return;
        }
        Boot.ME.slowMo(0.4, 0.2, null, null);
        var var41: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        this.sprScaleX = this.sprScaleY = var41 + 0.05;
        this._level.fx.eliteAnger((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        super.setAffectS(34, 99999.0, 0.0, null);
        super.setAffectS(8, 1.0, 0.0, null);
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_elite_phase.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        if (enableBump) {
            if (this._team == null) {
                e = null;
            } else {
                var67 = this._team;
                e = var67.opponentsIterator.reset(var67);
            }
            while (e.hasNext()) {
                e1 = e.next();
                e1.setAffectS(8, 0.35, 0.0, null);
                e1.bumpAwayFrom(this, 1.6, null);
            }
        }
    }

    public function initSlash(id: String, fxId: String, followUp: Bool = false, canTurn: Bool = true): Void {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(id);
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        var w: Float = inf.radius * 24.0;
        var h: Float = cast(inf.props.height, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos(this, w * 0.5 + cast(inf.props.x, Float) * 24.0, this.hei * 0.5 - h * 0.5);
        atk.areas.push(a);
        atk.dynOnChargeStart = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        if (canTurn) {
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            this.lookAt(this.aTarget);
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = () -> {
        var fx2: Fx = this._level.fx;
        var sbFx2: HSpriteBatch = this.sbFx;
        var var25: Float = this.cx + this.xr;
        var var32: Float = this.cy + this.yr;
        var dir2: Int = this.dir;
        var castSpeed: Float = atk.getCastSpeed();
        fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxTick, fxId, var25 * 24.0, var32 * 24.0, dir2, false, 90, 1.0, castSpeed);
        return;
    };
        atk.dynOnTouchEntity = (this_) -> {
        var propsBump: Float;
        var var14: Int;
        var var27: Float;
        var propsBump2: Float;
        var var40: Float;
        var var46: Float;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        if (atk.hitResult != HitResult.Miss) {
            var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = inf.props;
            if (props2.bump != null) {
                propsBump = cast(inf.props.bump, Float);
                if (propsBump > 0.0) {
                    if (this_ == null) {
                        var14 = this.dir;
                    } else {
                        var27 = this.cx + this.xr;
                        var14 = ((this_.cx + this_.xr) * 24.0 < var27 * 24.0 ? -1 : 1);
                    }
                    propsBump2 = cast(inf.props.bump, Float);
                    var40 = var14 * propsBump2;
                    var46 = -0.1 * cast(inf.props.bump, Float);
                    this_.bump(var40, var46, null);
                }
            }
        }
        return;
    };
        if (followUp) {
            atk.dynOnExecute = (this_) -> {
        var var11: String = "followUp_" + id;
        var oldSkill: OldSkill = this.getOldSkill(var11);
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + var11;
        }
        var var9: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var9, false, null);
        return;
    };
        }
    }

    public override function onLand(floors: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onLand(floors);
        this.spr.get_anim().stopWithStateAnims();
        var cd2: tool.Cooldown = this.cd;
        var var21: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(65011712);
        if (get2 == null || var21 >= get2.frames || !false) {
            if (var21 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var21;
                } else {
                    cdInst = new tool.Cooldown.CdInst(65011712, var21);
                    cd2.fastCheck.set(65011712, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        super.resetQueuedOldSkill();
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.initSlash("highSlash", "fxTickAtk1", true);
        this.initSlash("followUp_highSlash", "fxTickAtk2", false, false);
        this.initSlash("longSlash", "fxTickSlash1/fxTickSlash1", true);
        this.initSlash("followUp_longSlash", "fxTickSlash2/fxTickSlash2");
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jumpOver");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        var sfx: hxd.res.Sound = hxd.Res.load(inf.sfxCharge).toSound();
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        this.shotRatio = 1.0 / (cast(inf.props.count, Int) + 1) * cast(inf.props.tick, Float);
        atk.dynOnChargeStart = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        this.lookAt(this.aTarget);
        this.setAffectS(63, 99999.0, 0.0, null);
        this._level.lAudio.playEvent(sfx, null, null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = () -> {
        var cdInst: tool.Cooldown.CdInst;
        this.get_mvWalk().hJump(this.dir * cast(inf.props.distance, Float), cast(inf.props.height, Float), cast(inf.props.speed, Float), false);
        var cd2: tool.Cooldown = this.cd;
        var var39: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1956642816);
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
                    cdInst = new tool.Cooldown.CdInst(1956642816, var39);
                    cd2.fastCheck.set(1956642816, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.nextShot = this.shotRatio;
        return;
    };
        atk.dynOnInterrupt = function(_arg: Float) {
        var arg0Cd: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1956642816);
        if (get2 != null) {
            arg0Cd.cdList.remove(get2);
            get2.frames = 0.0;
            arg0Cd.fastCheck.remove(get2.k);
        }
    };
        atk.canUse = () -> {
        var var3: Float;
        var var16: Float;
        var var24: Float;
        var var40: Float;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var3 = 99999.0;
        } else {
            if (aTarget2 == null) {
                var16 = 99999.0;
            } else {
                var24 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                var40 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                var16 = var24 * var24 + var40 * var40;
            }
            var3 = Math.sqrt(var16);
        }
        return var3 > cast(inf.props.range, Int);
    };
    }

    public function shoot(power: Dynamic, speed: Float, ang: Float): Void {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, null);
        var bullet: en.bu.PoisonSpit = new en.bu.PoisonSpit(this, atk, ang, 16573697, 9967360, 11518754, 13887744, 10192384, 11837440);
        bullet.init();
        var loadCache2: hxd.res.Resource = hxd.Res.get_loader().loadCache("sfx/weapon/hit_blood.wav", hxd.res.Sound);
        bullet.hitSound = bullet.blockSound = (cast loadCache2 : hxd.res.Sound);
        bullet.maxDist = (cast 11) * 1.5 * 24.0;
        this._level.fx.playAnimOld("shot", (bullet.cx + bullet.xr) * 24.0, (bullet.cy + bullet.yr) * 24.0 - bullet.hei * 0.5, this.dir, null, null, null);
        this._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, 7819992);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1956642816);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
    }

    public override function fixedUpdate(): Void {
        var var8: Float;
        var var7: Bool;
        var var23: Float;
        var var11: Bool;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1956642816)) {
            var mvWalk: tool.mv.MobWalk = super.get_mvWalk();
            if (mvWalk.curJump != null) {
                var8 = mvWalk.curJump.ratio;
            } else {
                var8 = -1.0;
            }
            var7 = var8 >= this.nextShot;
        } else {
            var7 = false;
        }
        if (var7) {
            var mvWalk2: tool.mv.MobWalk = super.get_mvWalk();
            if (mvWalk2.curJump != null) {
                var23 = mvWalk2.curJump.ratio;
            } else {
                var23 = -1.0;
            }
            var11 = var23 <= 0.8;
        } else {
            var11 = false;
        }
        if (var11) {
            this.nextShot += this.shotRatio;
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jumpOver");
            this.shoot(inf.power, cast(inf.props.speed, Float), Math.PI / 2.0);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        if (this.hidden) {
            return;
        }
        super.onDamage(a);
    }

    public override function reveal(): Void {
        var var5: Int;
        var var58: Float;
        var cdInst: tool.Cooldown.CdInst;
        if (!this.hidden) {
            return;
        }
        this.hidden = false;
        super.enableRepelling();
        if (this.revealer != null) {
            var revealer2: Entity = this.revealer;
            if (revealer2 == null) {
                var5 = this.dir;
            } else {
                var5 = ((revealer2.cx + revealer2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var47: Int = (var5 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var47) {
                this.onDirChange(var47);
            }
            this.dir = var47;
            super.addThreat(this.revealer, 100.0);
        }
        this.visible = true;
        super.lockAiS(this.revealDurationS);
        this.spr.get_anim().play("appear", null, null);
        pr.Game.ME.curLevel.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_tick_rising.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(262144000);
        if (get2 == null) {
            var58 = 0.0;
        } else {
            var58 = get2.frames;
        }
        var var70: Float = Math.ffloor(var58 / this.cd.baseFps * 0.75 * cd3.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(260046848);
        if (get3 == null || var70 >= get3.frames || !false) {
            if (var70 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var70;
                } else {
                    cdInst = new tool.Cooldown.CdInst(260046848, var70);
                    cd2.fastCheck.set(260046848, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onDetectRevealer(h: en.Hero): Void {
        var var13: Room;
        var var14: LevelMap;
        var children2: Array<Dynamic>;
        var var26: Room;
        var var28: LevelMap;
        var indexOf2: Int;
        var var35: Room;
        var var37: LevelMap;
        var parent2: Room;
        var var16: Room;
        var var44: LevelMap;
        super.onDetectRevealer(h);
        for (d in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
            if (this._level == null) {
                var13 = null;
            } else {
                if (this._level == null) {
                    var14 = null;
                } else {
                    var14 = this._level.map;
                }
                var13 = var14.getRoomAt(this.cx, this.cy);
            }
            children2 = var13.children;
            if (d._level == null) {
                var26 = null;
            } else {
                if (d._level == null) {
                    var28 = null;
                } else {
                    var28 = d._level.map;
                }
                var26 = var28.getRoomAt(d.cx, d.cy);
            }
            indexOf2 = children2.indexOf(var26, null);
            if (indexOf2 == -1) {
                if (this._level == null) {
                    var35 = null;
                } else {
                    if (this._level == null) {
                        var37 = null;
                    } else {
                        var37 = this._level.map;
                    }
                    var35 = var37.getRoomAt(this.cx, this.cy);
                }
                parent2 = var35.parent;
                if (d._level == null) {
                    var16 = null;
                } else {
                    if (d._level == null) {
                        var44 = null;
                    } else {
                        var44 = d._level.map;
                    }
                    var16 = var44.getRoomAt(d.cx, d.cy);
                }
                if (parent2 != var16) {
                    continue;
                }
            }
            d.closeAndLock(null);
        }
    }

    public override function canBeRevealedBy(h: en.Hero): Bool {
        var var3: Float;
        var var16: Float;
        var var29: Float;
        if (!h.destroyed) {
            if (h == null) {
                var3 = 99999.0;
            } else {
                var16 = this.cx + this.xr - (h.cx + h.xr);
                var29 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                var3 = var16 * var16 + var29 * var29;
            }
        } else {
            return false;
        }
        return var3 <= 400.0;
    }

    public override function onDie(): Void {
        var var15: Room;
        var var17: LevelMap;
        var var33: Room;
        var var35: LevelMap;
        var var40: Int;
        super.onDie();
        Boot.ME.slowMo(0.5, 0.5, null, null);
        if (this.bossDoors == null || this.bossDoors.length == 0) {
            this.fillBossDoor();
        }
        for (d in this.bossDoors) {
            if (d._level == null) {
                var15 = null;
            } else {
                if (d._level == null) {
                    var17 = null;
                } else {
                    var17 = d._level.map;
                }
                var15 = var17.getRoomAt(d.cx, d.cy);
            }
            if (var15.parent.rGroup == 71) {
                if (d._level == null) {
                    var33 = null;
                } else {
                    if (d._level == null) {
                        var35 = null;
                    } else {
                        var35 = d._level.map;
                    }
                    var33 = var35.getRoomAt(d.cx, d.cy);
                }
                var40 = (var33.parent.rType == "Combat" ? 1 : -1);
            } else {
                var40 = -1;
            }
            d.openAndUnlock(var40);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
            this.sbFx = null;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Tick.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Tick.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out6: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out7: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out8: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var nextShot2: Float = this.nextShot;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), nextShot2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, nextShot2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var shotRatio2: Float = this.shotRatio;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), shotRatio2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, shotRatio2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var sprYOffset2: Float = this.sprYOffset;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), sprYOffset2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, sprYOffset2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var bossDoors2: Array<en.inter.door.BossDoor> = cast this.bossDoors;
        if (bossDoors2 == null) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out5.b);
            var pos2: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var101: Int = bossDoors2.length + 1;
            if (var101 >= 0 && var101 < 128) {
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b3 = (@:privateAccess out6.b);
                pos3 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos3 + 1;
                b3[pos3] = var101;
            } else {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b4 = (@:privateAccess out7.b);
                pos4 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos4 + 1;
                b4[pos4] = 128;
                out8 = __ctx.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var101);
                @:privateAccess out8.pos += 4;
            }
            for (var14 in bossDoors2) {
                __ctx.addKnownRef(var14);
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("nextShot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("shotRatio");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("sprYOffset");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bossDoors");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("en.inter.door.BossDoor") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Tick.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var11: Array<en.inter.door.BossDoor>;
        var e0: en.inter.door.BossDoor;
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.nextShot = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.shotRatio = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.sprYOffset = float3;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var35: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var37: Int = input2.get(inPos2);
        if (var37 == 128) {
            var37 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var37 == 0) {
            var11 = null;
        } else {
            var11 = ([] : Array<en.inter.door.BossDoor>);
            var var48: Int = var37 - 1;
            for (var14 in 0...var48) {
                e0 = (cast __ctx.getRef(en.inter.door.BossDoor, en.inter.door.BossDoor.__clid) : en.inter.door.BossDoor);
                var11[var14] = e0;
            }
        }
        this.bossDoors = var11;
    }
}
