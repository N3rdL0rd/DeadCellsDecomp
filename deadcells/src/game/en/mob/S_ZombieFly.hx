// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_13886;
class S_ZombieFly extends en.Mob {
    public static var __eclids: Array<Int> = [53100, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.S_ZombieFly);

    public var distance: Float;
    public var angle: Float;
    public var angSpeedFctr: Float;
    public var linked: en.mob.S_ZombieFly;
    public var arcSkill: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var attach: tool.FPoint;
    public var wander: tool.FPoint;
    public var flee: OldSkill;
    public var side: Int;
    public var scale: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "S_ZombieFly", dmgTier, lifeTier);
        super.setPosCase(x, y, null, null);
        this.radius = 16.799999999999997;
        this.hei = 0.0;
        super.disableAllPhysics(true);
        this.baseWeight = 1.0;
        this.frict = 0.92;
        this.circularRepel = 0.02;
        this.wander = new tool.FPoint(0.0, 0.0);
        this.side = 0;
        this.scale = 0.75 + Math.random() * 0.25;
        this.attach = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.S_ZombieFly {
        var e: en.mob.S_ZombieFly = new en.mob.S_ZombieFly(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static function preloadGfx(): SpriteLib {
        return Assets.lib.get("atlas/macFly.atlas");
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        return Std.is(e, en.mob.Fly);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/zombieFly.atlas");
        var var6: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "fly", 0.5, 0.5, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/zombieFly_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fly", 0, 0.5, null, true, null);
        var var35: Float = Math.random() * 0.10000000000000009;
        this.sprScaleX = this.sprScaleY = 0.7 + var35;
        super.colorize(11577190, 0.7);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !this.cd.fastCheck.exists(559939584);
        var r: Float = inf.radius * 24.0;
        var a: tool.Area = new tool.Area(r, null);
        a.setRelativePos(this, r, -r * 0.3);
        atk.areas.push(a);
        atk.canUse = function(): Bool {
        var var8: Bool;
        var var12: Bool;
        if (this.linked != null) {
            var arg0Linked: en.mob.S_ZombieFly = this.linked;
            var8 = arg0Linked.life > 0 && !arg0Linked.destroyed;
        } else {
            var8 = false;
        }
        if (var8 && this.parent != null) {
            var arg0Parent: Entity = this.parent;
            var12 = arg0Parent.life > 0 && !arg0Parent.destroyed;
        } else {
            var12 = false;
        }
        return !var12;
    };
        atk.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play("atkLoad", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.2;
        }
        this.move.stop();
        var var34: en.mob.S_ZombieFly = this;
        var34.dx *= 0.1;
        var var37: en.mob.S_ZombieFly = this;
        var37.dy *= 0.1;
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = (__anon_28608).bind(__ClosureCtx_13886.Ctx(atk, this));
        atk.dynOnTouchEntity = (this_) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("flee");
        this.flee = new OldSkill(inf1.id, this, this.onFlee);
        this.flee.setTimers(inf1.charge, inf1.coolDown, null);
        this.arcSkill = super.getOldSkillInfos("arc");
    }

    public override function reduceThreat(source: Entity, loss: Float): Void {
        loss *= 0.2;
        super.reduceThreat(source, loss);
    }

    public function onFlee(r: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var42: Float;
        var cd2: tool.Cooldown = this.cd;
        var var28: Float = Math.ffloor((1.2 + Math.random() * 1.0000000000000002) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(559939584);
        if (get2 == null || var28 >= get2.frames || !false) {
            if (var28 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var28;
                } else {
                    cdInst = new tool.Cooldown.CdInst(559939584, var28);
                    cd2.fastCheck.set(559939584, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        super.cancelVelocities();
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var42 = 0.0;
        } else {
            var42 = Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget2.cx + aTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        }
        var a: Float = 3.14 + var42 + Math.random() * 0.4 * (Std.random(2) * 2 - 1);
        var s: Float = 0.35 + Math.random() * 0.15000000000000002;
        super.bump(Math.cos(a) * s, Math.sin(a) * s, null);
    }

    public override function onDie(): Void {
        super.onDie();
        for (e in this._team.asMobs) {
            if (e != this && e.type == this.type && e.aTarget != null) {
                (cast e : en.mob.S_ZombieFly).tryToFlee();
            }
        }
        if (this.parent == null || this.parent.life <= 0) {
            return;
        }
        if (Std.is(this.parent, en.mob.FlyZombie)) {
            var zombie: en.mob.FlyZombie = (cast this.parent : en.mob.FlyZombie);
            zombie.removeChildren(this);
            zombie.resetBirdCageCooldown();
            zombie.reorganizeFlies();
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        for (e in this._team.asMobs) {
            if (e != this && e.type == this.type && e.aTarget != null && Std.random(100) < 25) {
                (cast e : en.mob.S_ZombieFly).tryToFlee();
            }
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function behaviourAi(): Void {
        var cd2: tool.Cooldown;
        var var52: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var aTarget4: Entity;
        var aTarget2: Entity;
        var aTarget5: Entity;
        var var104: Float;
        var a: Float;
        var d: Float;
        var moveSpeedMul: Float;
        var move2: tool.AutoMove;
        var aTarget6: Entity;
        var var171: Float;
        var aTarget3: Entity;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var var229: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var wander2: tool.FPoint;
        var var259: Float;
        var var264: Float;
        var moveSpeedMul2: Float;
        if (this.parent != null && this.parent.life > 0) {
            var move3: tool.AutoMove = this.move;
            var parent2: Entity = this.parent;
            var var324: Float = (parent2.cx + parent2.xr) * 24.0 + this.distance * Math.cos(this.angle);
            var parent3: Entity = this.parent;
            move3.gotoPixel(var324, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5 + this.distance * Math.sin(this.angle));
            var var346: Int = (this.parent.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var346) {
                this.onDirChange(var346);
            }
            this.dir = var346;
            if (!this.cd.fastCheck.exists(-2069889024)) {
                this.angle -= 3.14 * this.angSpeedFctr;
            }
        } else {
            if (super.hasSkillCharging()) {
                this.dx *= 0.3;
                this.dy *= 0.3;
                return;
            }
            if (this.aTarget != null) {
                if (!this.cd.fastCheck.exists(559939584) && super.lookAtDelayed(this.aTarget)) {
                    if (!this.cd.fastCheck.exists(650117120)) {
                        cd2 = this.cd;
                        var52 = Math.ffloor((2.0 + Math.random()) * this.cd.baseFps * 1000.0) / 1000.0;
                        get2 = cd2.fastCheck.get(650117120);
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
                                    cdInst = new tool.Cooldown.CdInst(650117120, var52);
                                    cd2.fastCheck.set(650117120, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        this.side = Std.random(2) * 2 - 1;
                    }
                    super.get_mvFly().speed = super.getMoveSpeedMul();
                    aTarget4 = this.aTarget;
                    aTarget2 = this.aTarget;
                    this.move.gotoPixel((aTarget4.cx + aTarget4.xr) * 24.0 + this.side * 25, (aTarget2.cy + aTarget2.yr) * 24.0 - (20.0 + Math.random() * 10.0));
                }
                if (this.cd.fastCheck.exists(559939584)) {
                    aTarget5 = this.aTarget;
                    if (aTarget5 == null) {
                        var104 = 0.0;
                    } else {
                        var104 = Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                    }
                    a = 3.14 + var104 + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                    d = (4.0 + Math.random() * 3.0) * 24.0;
                    moveSpeedMul = super.getMoveSpeedMul();
                    super.get_mvFly().speed = 0.7 * moveSpeedMul;
                    move2 = this.move;
                    aTarget6 = this.aTarget;
                    var171 = (aTarget6.cx + aTarget6.xr) * 24.0 + Math.cos(a) * d;
                    aTarget3 = this.aTarget;
                    move2.gotoPixel(var171, (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 + Math.sin(a) * d);
                }
            } else {
                if (this.attach == null) {
                    this.attach = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                    cd3 = this.cd;
                    get3 = cd3.fastCheck.get(645922816);
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                }
                if (!this.cd.fastCheck.exists(645922816)) {
                    cd4 = this.cd;
                    var229 = Math.ffloor((1.5 + Math.random() * 1.5) * this.cd.baseFps * 1000.0) / 1000.0;
                    get4 = cd4.fastCheck.get(645922816);
                    if (get4 == null || var229 >= get4.frames || !false) {
                        if (var229 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var229;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(645922816, var229);
                                cd4.fastCheck.set(645922816, cdInst2);
                                cd4.cdList.push(cdInst2);
                            }
                        }
                    }
                    a = Math.random() * 6.28;
                    d = 2.0 + Math.random() * 18.0;
                    wander2 = this.wander;
                    var259 = this.attach.x + Math.cos(a) * d;
                    var264 = this.attach.y + Math.sin(a) * d;
                    wander2.x = var259;
                    wander2.y = var264;
                    super.setDirDelayed(((this.cx + this.xr) * 24.0 < this.wander.x ? 1 : -1));
                }
                moveSpeedMul2 = super.getMoveSpeedMul();
                super.get_mvFly().speed = 0.3 * moveSpeedMul2;
                this.move.gotoPixel(this.wander.x, this.wander.y);
                this.dx += Math.random() * 0.02 * (Std.random(2) * 2 - 1);
                this.dy += Math.random() * 0.02 * (Std.random(2) * 2 - 1);
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var14: Float;
        var var60: Float;
        var var73: Float;
        var var21: Bool;
        var d: Float;
        var var84: Float;
        var var94: Float;
        var var100: Float;
        var var110: Float;
        var r: Int;
        var a: Float;
        var base: Float;
        var var176: Bool;
        var var180: Bool;
        var e: tool.Team.TeamIterator;
        var var322: Float;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var parent3: Entity;
        var parent4: Entity;
        var ang: Float;
        var var474: Float;
        var var482: Float;
        super.fixedUpdate();
        var flyRadius: Int = 24;
        for (e1001 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 53100) : Array<en.mob.S_ZombieFly>)) {
            if (e1001 != this && !e1001.destroyed) {
                if (e1001 == null) {
                    var14 = 99999.0;
                } else {
                    var60 = this.cx + this.xr - (e1001.cx + e1001.xr);
                    var73 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1001.cy + e1001.yr - 0.020833333333333332 * e1001.hei);
                    var14 = var60 * var60 + var73 * var73;
                }
                var21 = var14 <= 36.0;
            } else {
                var21 = false;
            }
            if (var21) {
                if (e1001 == null) {
                    d = 99999.0;
                } else {
                    var84 = (this.cx + this.xr) * 24.0;
                    var94 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var100 = (e1001.cx + e1001.xr) * 24.0;
                    var110 = (e1001.cy + e1001.yr) * 24.0 - e1001.hei * 0.5;
                    d = (var84 - var100) * (var84 - var100) + (var94 - var110) * (var94 - var110);
                }
                r = flyRadius * 2;
                if (r * r >= d) {
                    a = Math.atan2((e1001.cy + e1001.yr) * 24.0 - e1001.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e1001.cx + e1001.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                    base = 0.04 * (r - Math.sqrt(d)) / 24.0;
                    this.dx -= Math.cos(a) * base * 0.5;
                    e1001.dx += Math.cos(a) * base * 0.5;
                }
            }
        }
        if (this.linked != null) {
            var linked5: en.mob.S_ZombieFly = this.linked;
            var176 = linked5.life > 0 && !linked5.destroyed;
        } else {
            var176 = false;
        }
        if (var176 && this.parent != null) {
            var parent5: Entity = this.parent;
            var180 = parent5.life > 0 && !parent5.destroyed;
        } else {
            var180 = false;
        }
        if (!var180 || this.cd.fastCheck.exists(-2069889024)) {
            return;
        }
        var parent6: Entity = this.parent;
        var linked6: en.mob.S_ZombieFly = this.linked;
        var parent2: Entity = this.parent;
        var dirCompare: Int = (((parent6.cx + parent6.xr) * 24.0 - (this.cx + this.xr) * 24.0) * ((linked6.cy + linked6.yr) * 24.0 - linked6.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) - ((parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) * ((this.linked.cx + this.linked.xr) * 24.0 - (this.cx + this.xr) * 24.0) >= 0.0 ? 1 : -1);
        if (this._team == null) {
            e = null;
        } else {
            var var258: tool.Team = this._team;
            e = var258.opponentsIterator.reset(var258);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var267: Float = (e1.cx + e1.xr) * 24.0;
            var var277: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var var283: Float = (this.cx + this.xr) * 24.0;
            var var293: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var linked2: en.mob.S_ZombieFly = this.linked;
            var var299: Float = (linked2.cx + linked2.xr) * 24.0;
            var linked3: en.mob.S_ZombieFly = this.linked;
            var var309: Float = (linked3.cy + linked3.yr) * 24.0 - linked3.hei * 0.5;
            var var315: Float = (var283 - var299) * (var283 - var299) + (var293 - var309) * (var293 - var309);
            if ((var283 - var299) * (var283 - var299) + (var293 - var309) * (var293 - var309) == 0.0) {
                var322 = (var267 - var283) * (var267 - var283) + (var277 - var293) * (var277 - var293);
            } else {
                var var330: Float = ((var267 - var283) * (var299 - var283) + (var277 - var293) * (var309 - var293)) / var315;
                var var332: Float = (var330 < 0.0 ? 0.0 : (var330 > 1.0 ? 1.0 : var330));
                var var334: Float = var283 + var332 * (var299 - var283);
                var322 = (var267 - var334) * (var267 - var334) + (var277 - (var293 + var332 * (var309 - var293))) * (var277 - (var293 + var332 * (var309 - var293)));
            }
            d = Math.sqrt(var322);
            if (d < this.arcSkill.radius * 24.0) {
                var linked4: en.mob.S_ZombieFly = this.linked;
                var dir: Int = (((e1.cx + e1.xr) * 24.0 - (this.cx + this.xr) * 24.0) * ((linked4.cy + linked4.yr) * 24.0 - linked4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) - ((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) * ((this.linked.cx + this.linked.xr) * 24.0 - (this.cx + this.xr) * 24.0) >= 0.0 ? 1 : -1);
                var var418: Int = (dir == dirCompare ? 1 : -1);
                dir = var418;
                if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this) && tool.atk.AttackUtils.createFromMobAndHit(this, this.arcSkill.power, null, e1).isSuccess()) {
                    cd2 = this.cd;
                    get2 = cd2.fastCheck.get(480247808);
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                    e1.cancelVelocities();
                    parent3 = this.parent;
                    parent4 = this.parent;
                    ang = Math.atan2((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - ((parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5), (e1.cx + e1.xr) * 24.0 - (parent4.cx + parent4.xr) * 24.0);
                    var474 = Math.cos(ang) * dir * cast(this.arcSkill.props.bump, Float);
                    var482 = Math.sin(ang) * dir * cast(this.arcSkill.props.bump, Float);
                    e1.bump(var474, var482, null);
                }
            }
        }
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
    }

    public override function inDetectArea(e: Entity): Bool {
        var var3: Float;
        var var62: Float;
        var var68: Float;
        var var81: Float;
        var var12: Bool;
        var var13: Null<Int>;
        var var2: Entity;
        var var20: Bool;
        var var17: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var163: LevelMap;
        var var23: LevelMap;
        var var38: Bool;
        var var249: LevelMap;
        var var251: Int;
        var var254: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var259: Int;
        var var265: LevelMap;
        var var36: LevelMap;
        var var44: Bool;
        var var356: LevelMap;
        var var358: Int;
        var var361: Int;
        var var45: Bool;
        var var366: SpotFlags;
        var var370: Int;
        var var375: Bool;
        var var385: Int;
        var var386: Int;
        var var52: Int;
        var var398: LevelMap;
        var wid2: Int;
        var var417: Bool;
        var wid3: Int;
        var var431: LevelMap;
        var var58: Bool;
        var var485: LevelMap;
        var var487: Int;
        var wid4: Int;
        var var490: Int;
        var var60: Bool;
        var var495: SpotFlags;
        var var499: Int;
        var var505: Int;
        var var511: Int;
        var var514: LevelMap;
        var wid5: Int;
        var var536: Bool;
        var wid6: Int;
        var var550: LevelMap;
        var var605: Bool;
        var var607: LevelMap;
        var var609: Int;
        var wid7: Int;
        var var612: Int;
        var var615: Bool;
        var var618: SpotFlags;
        var var622: Int;
        var var628: Int;
        var var61: ((Int, Int) -> Bool);
        var var640: Int;
        var var642: Int;
        var var667: Int;
        var var677: Int;
        if (e == null) {
            var3 = 99999.0;
        } else {
            if (e == null) {
                var62 = 99999.0;
            } else {
                var68 = this.cx + this.xr - (e.cx + e.xr);
                var81 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var62 = var68 * var68 + var81 * var81;
            }
            var3 = Math.sqrt(var62);
        }
        if (var3 < (cast 15) * 0.6) {
            var12 = false;
            var13 = null;
            var2 = this;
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
        } else {
            return false;
        }
        if (var20) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return super.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var125: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var138: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var147: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var160: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var13 != null) {
            var var161: Int = var125;
            var var30: Int = var138;
            var var31: Int = var147;
            var var32: Int = var160;
            if (this._level == null) {
                var163 = null;
            } else {
                var163 = this._level.map;
            }
            if (var125 >= 0 && var125 < var163.wid && var138 >= 0 && var138 < var163.hei) {
                if (var125 < 0 || var125 >= var163.wid || var138 < 0 || var138 >= var163.hei || var163.collisions[var125 + var138 * var163.wid] & 1 != 0 && var163.collisions[var125 + var138 * var163.wid] & 4 == 0) {
                    if (var12) {
                        if (this._level == null) {
                            var23 = null;
                        } else {
                            var23 = this._level.map;
                        }
                        if (var125 >= 0 && var125 < var23.wid && var138 >= 0 && var138 < var23.hei) {
                            if (var23.collisions[var125 + var138 * var23.wid] & 8 != 0) {
                                if (var125 < 0 || var125 >= var23.wid || var138 + 1 < 0 || var138 + 1 >= var23.hei || var23.collisions[var125 + (var138 + 1) * var23.wid] & 1 != 0) {
                                    var38 = var125 >= 0 && var125 < var23.wid && var138 - 1 >= 0 && var138 - 1 < var23.hei && var23.collisions[var125 + (var138 - 1) * var23.wid] & 512 != 0;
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
                if (var12) {
                    if (this._level == null) {
                        var23 = null;
                    } else {
                        var23 = this._level.map;
                    }
                    if (var125 >= 0 && var125 < var23.wid && var138 >= 0 && var138 < var23.hei) {
                        if (var23.collisions[var125 + var138 * var23.wid] & 8 != 0) {
                            if (var125 < 0 || var125 >= var23.wid || var138 + 1 < 0 || var138 + 1 >= var23.hei || var23.collisions[var125 + (var138 + 1) * var23.wid] & 1 != 0) {
                                var38 = var125 >= 0 && var125 < var23.wid && var138 - 1 >= 0 && var138 - 1 < var23.hei && var23.collisions[var125 + (var138 - 1) * var23.wid] & 512 != 0;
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
                    var249 = null;
                } else {
                    var249 = this._level.map;
                }
                var251 = cast(var13, Int);
                var254 = var125 + var138 * var249.wid;
                if (var254 >= var249.fastSpots.length) {
                    var41 = false;
                } else {
                    var42 = var249.fastSpots[var254];
                    if (var42 != null) {
                        if (var251 > 31) {
                            var259 = var42.high;
                        } else {
                            var259 = var42.low;
                        }
                        var41 = var259 & 1 << var251 != 0;
                    } else {
                        var41 = false;
                    }
                }
            } else {
                var41 = true;
            }
            if (var41) {
                if (this._level == null) {
                    var265 = null;
                } else {
                    var265 = this._level.map;
                }
                if (var147 >= 0 && var147 < var265.wid && var160 >= 0 && var160 < var265.hei) {
                    if (var147 < 0 || var147 >= var265.wid || var160 < 0 || var160 >= var265.hei || var265.collisions[var147 + var160 * var265.wid] & 1 != 0 && var265.collisions[var147 + var160 * var265.wid] & 4 == 0) {
                        if (var12) {
                            if (this._level == null) {
                                var36 = null;
                            } else {
                                var36 = this._level.map;
                            }
                            if (var147 >= 0 && var147 < var36.wid && var160 >= 0 && var160 < var36.hei) {
                                if (var36.collisions[var147 + var160 * var36.wid] & 8 != 0) {
                                    if (var147 < 0 || var147 >= var36.wid || var160 + 1 < 0 || var160 + 1 >= var36.hei || var36.collisions[var147 + (var160 + 1) * var36.wid] & 1 != 0) {
                                        var44 = var147 >= 0 && var147 < var36.wid && var160 - 1 >= 0 && var160 - 1 < var36.hei && var36.collisions[var147 + (var160 - 1) * var36.wid] & 512 != 0;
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
                            var44 = false;
                        }
                    } else {
                        var44 = true;
                    }
                } else {
                    if (var12) {
                        if (this._level == null) {
                            var36 = null;
                        } else {
                            var36 = this._level.map;
                        }
                        if (var147 >= 0 && var147 < var36.wid && var160 >= 0 && var160 < var36.hei) {
                            if (var36.collisions[var147 + var160 * var36.wid] & 8 != 0) {
                                if (var147 < 0 || var147 >= var36.wid || var160 + 1 < 0 || var160 + 1 >= var36.hei || var36.collisions[var147 + (var160 + 1) * var36.wid] & 1 != 0) {
                                    var44 = var147 >= 0 && var147 < var36.wid && var160 - 1 >= 0 && var160 - 1 < var36.hei && var36.collisions[var147 + (var160 - 1) * var36.wid] & 512 != 0;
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
                        var44 = false;
                    }
                }
                if (!var44) {
                    if (this._level == null) {
                        var356 = null;
                    } else {
                        var356 = this._level.map;
                    }
                    var358 = cast(var13, Int);
                    var361 = var147 + var160 * var356.wid;
                    if (var361 >= var356.fastSpots.length) {
                        var45 = false;
                    } else {
                        var366 = var356.fastSpots[var361];
                        if (var366 != null) {
                            if (var358 > 31) {
                                var370 = var366.high;
                            } else {
                                var370 = var366.low;
                            }
                            var45 = var370 & 1 << var358 != 0;
                        } else {
                            var45 = false;
                        }
                    }
                } else {
                    var45 = true;
                }
                var375 = !var45;
            } else {
                var375 = true;
            }
            if (var375) {
                return false;
            }
            var var378: Int = var160 - var138;
            var var379: Int = var147 - var125;
            var var381: Int = (var378 < 0 ? -var378 : var378);
            var var383: Int = (var379 < 0 ? -var379 : var379);
            var var384: Bool = var381 > var383;
            if (var381 > var383) {
                var161 = var138;
                var30 = var125;
                var31 = var160;
                var32 = var147;
            }
            if (var31 < var161) {
                var385 = var161;
                var161 = var31;
                var31 = var385;
                var386 = var30;
                var30 = var32;
                var32 = var386;
            }
            var var387: Int = var31 - var161;
            var var388: Int = var32 - var30;
            var var390: Int = Math.floor((var32 - var30 < 0 ? -var388 : var388));
            var var394: Int = Math.floor(var387 / 2.0);
            var var49: Int = var30;
            var var50: Int = (var30 < var32 ? 1 : -1);
            var var395: Bool = true;
            if (var384) {
                var52 = var31 + 1;
                for (var396 in var161...var52) {
                    if (var2._level == null) {
                        var398 = null;
                    } else {
                        var398 = var2._level.map;
                    }
                    if (var49 >= 0 && var49 < var398.wid && var396 >= 0 && var396 < var398.hei) {
                        if (var49 >= 0 && var49 < var398.wid && var396 >= 0 && var396 < var398.hei) {
                            wid2 = var398.wid;
                            var417 = var398.collisions[var49 + var396 * var398.wid] & 1 != 0;
                        } else {
                            var417 = true;
                        }
                        if (var417) {
                            wid3 = var398.wid;
                            if (var398.collisions[var49 + var396 * var398.wid] & 4 == 0) {
                                if (var12) {
                                    if (var2._level == null) {
                                        var431 = null;
                                    } else {
                                        var431 = var2._level.map;
                                    }
                                    if (var49 >= 0 && var49 < var431.wid && var396 >= 0 && var396 < var431.hei) {
                                        if (var431.collisions[var49 + var396 * var431.wid] & 8 != 0) {
                                            if (var49 < 0 || var49 >= var431.wid || var396 + 1 < 0 || var396 + 1 >= var431.hei || var431.collisions[var49 + (var396 + 1) * var431.wid] & 1 != 0) {
                                                var58 = var49 >= 0 && var49 < var431.wid && var396 - 1 >= 0 && var396 - 1 < var431.hei && var431.collisions[var49 + (var396 - 1) * var431.wid] & 512 != 0;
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
                                    var58 = false;
                                }
                            } else {
                                var58 = true;
                            }
                        } else {
                            var58 = true;
                        }
                    } else {
                        if (var12) {
                            if (var2._level == null) {
                                var431 = null;
                            } else {
                                var431 = var2._level.map;
                            }
                            if (var49 >= 0 && var49 < var431.wid && var396 >= 0 && var396 < var431.hei) {
                                if (var431.collisions[var49 + var396 * var431.wid] & 8 != 0) {
                                    if (var49 < 0 || var49 >= var431.wid || var396 + 1 < 0 || var396 + 1 >= var431.hei || var431.collisions[var49 + (var396 + 1) * var431.wid] & 1 != 0) {
                                        var58 = var49 >= 0 && var49 < var431.wid && var396 - 1 >= 0 && var396 - 1 < var431.hei && var431.collisions[var49 + (var396 - 1) * var431.wid] & 512 != 0;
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
                            var58 = false;
                        }
                    }
                    if (!var58) {
                        if (var2._level == null) {
                            var485 = null;
                        } else {
                            var485 = var2._level.map;
                        }
                        var487 = cast(var13, Int);
                        wid4 = var485.wid;
                        var490 = var49 + var396 * var485.wid;
                        if (var490 >= var485.fastSpots.length) {
                            var60 = false;
                        } else {
                            var495 = var485.fastSpots[var490];
                            if (var495 != null) {
                                if (var487 > 31) {
                                    var499 = var495.high;
                                } else {
                                    var499 = var495.low;
                                }
                                var60 = var499 & 1 << var487 != 0;
                            } else {
                                var60 = false;
                            }
                        }
                    } else {
                        var60 = true;
                    }
                    if (!var60) {
                        var395 = false;
                        break;
                    }
                    var505 = var394 - var390;
                    var394 = var505;
                    if (var505 < 0) {
                        var49 += var50;
                        var394 += var387;
                    }
                }
            } else {
                var511 = var31 + 1;
                for (var512 in var161...var511) {
                    if (var2._level == null) {
                        var514 = null;
                    } else {
                        var514 = var2._level.map;
                    }
                    if (var512 >= 0 && var512 < var514.wid && var49 >= 0 && var49 < var514.hei) {
                        if (var512 >= 0 && var512 < var514.wid && var49 >= 0 && var49 < var514.hei) {
                            wid5 = var514.wid;
                            var536 = var514.collisions[var512 + var49 * var514.wid] & 1 != 0;
                        } else {
                            var536 = true;
                        }
                        if (var536) {
                            wid6 = var514.wid;
                            if (var514.collisions[var512 + var49 * var514.wid] & 4 == 0) {
                                if (var12) {
                                    if (var2._level == null) {
                                        var550 = null;
                                    } else {
                                        var550 = var2._level.map;
                                    }
                                    if (var512 >= 0 && var512 < var550.wid && var49 >= 0 && var49 < var550.hei) {
                                        if (var550.collisions[var512 + var49 * var550.wid] & 8 != 0) {
                                            if (var512 < 0 || var512 >= var550.wid || var49 + 1 < 0 || var49 + 1 >= var550.hei || var550.collisions[var512 + (var49 + 1) * var550.wid] & 1 != 0) {
                                                var605 = var512 >= 0 && var512 < var550.wid && var49 - 1 >= 0 && var49 - 1 < var550.hei && var550.collisions[var512 + (var49 - 1) * var550.wid] & 512 != 0;
                                            } else {
                                                var605 = true;
                                            }
                                        } else {
                                            var605 = false;
                                        }
                                    } else {
                                        var605 = false;
                                    }
                                } else {
                                    var605 = false;
                                }
                            } else {
                                var605 = true;
                            }
                        } else {
                            var605 = true;
                        }
                    } else {
                        if (var12) {
                            if (var2._level == null) {
                                var550 = null;
                            } else {
                                var550 = var2._level.map;
                            }
                            if (var512 >= 0 && var512 < var550.wid && var49 >= 0 && var49 < var550.hei) {
                                if (var550.collisions[var512 + var49 * var550.wid] & 8 != 0) {
                                    if (var512 < 0 || var512 >= var550.wid || var49 + 1 < 0 || var49 + 1 >= var550.hei || var550.collisions[var512 + (var49 + 1) * var550.wid] & 1 != 0) {
                                        var605 = var512 >= 0 && var512 < var550.wid && var49 - 1 >= 0 && var49 - 1 < var550.hei && var550.collisions[var512 + (var49 - 1) * var550.wid] & 512 != 0;
                                    } else {
                                        var605 = true;
                                    }
                                } else {
                                    var605 = false;
                                }
                            } else {
                                var605 = false;
                            }
                        } else {
                            var605 = false;
                        }
                    }
                    if (!var605) {
                        if (var2._level == null) {
                            var607 = null;
                        } else {
                            var607 = var2._level.map;
                        }
                        var609 = cast(var13, Int);
                        wid7 = var607.wid;
                        var612 = var512 + var49 * var607.wid;
                        if (var612 >= var607.fastSpots.length) {
                            var615 = false;
                        } else {
                            var618 = var607.fastSpots[var612];
                            if (var618 != null) {
                                if (var609 > 31) {
                                    var622 = var618.high;
                                } else {
                                    var622 = var618.low;
                                }
                                var615 = var622 & 1 << var609 != 0;
                            } else {
                                var615 = false;
                            }
                        }
                    } else {
                        var615 = true;
                    }
                    if (!var615) {
                        var395 = false;
                        break;
                    }
                    var628 = var394 - var390;
                    var394 = var628;
                    if (var628 < 0) {
                        var49 += var50;
                        var394 += var387;
                    }
                }
            }
            return var395;
        }
        var var632: Int = var125;
        var var633: Int = var138;
        var var634: Int = var147;
        var var635: Int = var160;
        if (var12) {
            var61 = this.isPositionEmptyWithoutOneWay;
        } else {
            var61 = this.isPositionEmpty;
        }
        if (var61(var125, var138) && var61(var147, var160)) {
            var var639: Int = var160 - var138;
            var640 = var147 - var125;
            var642 = (var639 < 0 ? -var639 : var639);
        } else {
            return false;
        }
        var var644: Int = (var640 < 0 ? -var640 : var640);
        var var645: Bool = var642 > var644;
        if (var642 > var644) {
            var632 = var138;
            var633 = var125;
            var634 = var160;
            var635 = var147;
        }
        if (var634 < var632) {
            var var646: Int = var632;
            var632 = var634;
            var634 = var646;
            var var647: Int = var633;
            var633 = var635;
            var635 = var647;
        }
        var var648: Int = var634 - var632;
        var var649: Int = var635 - var633;
        var var653: Int = Math.floor((var635 - var633 < 0 ? -var649 : var649));
        var var657: Int = Math.floor(var648 / 2.0);
        var var658: Int = var633;
        var var659: Int = (var633 < var635 ? 1 : -1);
        var var660: Bool = true;
        if (var645) {
            var var663: Int = var634 + 1;
            for (var664 in var632...var663) {
                if (!var61(var658, var664)) {
                    var660 = false;
                    break;
                }
                var667 = var657 - var653;
                var657 = var667;
                if (var667 < 0) {
                    var658 += var659;
                    var657 += var648;
                }
            }
        } else {
            var var673: Int = var634 + 1;
            for (var674 in var632...var673) {
                if (!var61(var674, var658)) {
                    var660 = false;
                    break;
                }
                var677 = var657 - var653;
                var657 = var677;
                if (var677 < 0) {
                    var658 += var659;
                    var657 += var648;
                }
            }
        }
        return var660;
    }

    public override function postUpdate(): Void {
        var var53: Bool;
        var var58: Bool;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var y2: Float = spr2.y;
        var random2: Float = Math.random();
        spr2.posChanged = true;
        spr2.y = y2 - random2;
        if (this.cd.fastCheck.exists(377487360)) {
            this._level.fx.tailLine(this, 5075891, 1.0, 2.0, null);
        }
        if (this.aTarget != null && !super.hasSkillCharging()) {
            if (this.cd.fastCheck.exists(559939584)) {
                this._level.fx.tailLine(this, 5075891, 0.5, 1.0, null);
            } else {
                this._level.fx.tailLine(this, 16711680, 0.5, 1.0, null);
            }
        }
        if (this.linked != null) {
            var linked3: en.mob.S_ZombieFly = this.linked;
            var53 = linked3.life > 0 && !linked3.destroyed;
        } else {
            var53 = false;
        }
        if (var53 && this.parent != null) {
            var parent2: Entity = this.parent;
            var58 = parent2.life > 0 && !parent2.destroyed;
        } else {
            var58 = false;
        }
        if (var58 && !this.cd.fastCheck.exists(-2069889024)) {
            var linked4: en.mob.S_ZombieFly = this.linked;
            var linked2: en.mob.S_ZombieFly = this.linked;
            this._level.fx.lightningWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (linked4.cx + linked4.xr) * 24.0, (linked2.cy + linked2.yr) * 24.0 - linked2.hei * 0.5, 0.0, 0.0, 7569860, 4478114, null, null);
        }
    }

    public override function onAttackTargetChange(old: Entity): Void {
        var var14: Float;
        var var39: Float;
        var var52: Float;
        var var21: Bool;
        super.onAttackTargetChange(old);
        if (this.aTarget != null) {
            for (e in this._team.asMobs) {
                if (e != this && e.aTarget == null && e.type == this.type) {
                    if (e == null) {
                        var14 = 99999.0;
                    } else {
                        var39 = this.cx + this.xr - (e.cx + e.xr);
                        var52 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var14 = var39 * var39 + var52 * var52;
                    }
                    var21 = var14 <= 4.0;
                } else {
                    var21 = false;
                }
                if (var21) {
                    e.addThreat(this.aTarget, (cast 3) / 30.0, cast 25);
                }
            }
            this._level.fx.batWakeUp(this);
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_bat_trigger.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public function tryToFlee(): Bool {
        if (this.flee.isReady() && !super.isUnconscious() && !super.moveBlocked() && Math.random() < cast(super.getOldSkillInfos("flee").props.chance, Float)) {
            super.interruptSkills();
            super.unlockAi();
            this.flee.prepare(null);
            return true;
        }
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_ZombieFly.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.S_ZombieFly.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out6: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out7: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out8: haxe.io.BytesBuffer;
        var bytesAlignBuffer4: hl.Bytes;
        var bytesAlignBuffer5: hl.Bytes;
        var vChargeAnim: String;
        var out13: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ofString2: haxe.io.Bytes;
        var var256: Int;
        var out14: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out15: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out16: haxe.io.BytesBuffer;
        var out17: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out18: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var vChargeAnimSpd: Float;
        var out19: haxe.io.BytesBuffer;
        var bytesAlignBuffer6: hl.Bytes;
        var bytesAlignBuffer7: hl.Bytes;
        var vExecAnim: String;
        var out22: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ofString3: haxe.io.Bytes;
        var var395: Int;
        var out23: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var out24: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out25: haxe.io.BytesBuffer;
        var out26: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out27: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var vExecAnimSpd: Float;
        var out28: haxe.io.BytesBuffer;
        var bytesAlignBuffer8: hl.Bytes;
        var vFxId: String;
        var out29: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var ofString4: haxe.io.Bytes;
        var var497: Int;
        var out30: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out31: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var out32: haxe.io.BytesBuffer;
        var out33: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var out34: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var out35: haxe.io.BytesBuffer;
        var vId: String;
        var out36: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var ofString5: haxe.io.Bytes;
        var var580: Int;
        var out37: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var out38: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var out39: haxe.io.BytesBuffer;
        var bytesAlignBuffer9: hl.Bytes;
        var v1: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var out43: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var fbits1: Int;
        var var770: Int;
        var out44: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var out45: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos30: Int;
        var out46: haxe.io.BytesBuffer;
        var out47: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var out48: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var v1Ang: Float;
        var out49: haxe.io.BytesBuffer;
        var bytesAlignBuffer10: hl.Bytes;
        var out50: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var out51: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var v1Bump: Float;
        var out52: haxe.io.BytesBuffer;
        var bytesAlignBuffer11: hl.Bytes;
        var out53: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var out54: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        var var924: Int;
        var out55: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos37: Int;
        var out56: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos38: Int;
        var out57: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos39: Int;
        var var957: Int;
        var out58: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos40: Int;
        var out59: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos41: Int;
        var out60: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos42: Int;
        var v1Chance: Float;
        var out61: haxe.io.BytesBuffer;
        var bytesAlignBuffer12: hl.Bytes;
        var out62: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos43: Int;
        var out63: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos44: Int;
        var v1Count: Int;
        var out64: haxe.io.BytesBuffer;
        var b45: hl.Bytes;
        var pos45: Int;
        var out65: haxe.io.BytesBuffer;
        var b46: hl.Bytes;
        var pos46: Int;
        var out66: haxe.io.BytesBuffer;
        var out67: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos47: Int;
        var out68: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos48: Int;
        var v1Delay: Float;
        var out69: haxe.io.BytesBuffer;
        var bytesAlignBuffer13: hl.Bytes;
        var out70: haxe.io.BytesBuffer;
        var b49: hl.Bytes;
        var pos49: Int;
        var out71: haxe.io.BytesBuffer;
        var b50: hl.Bytes;
        var pos50: Int;
        var v1Distance: Float;
        var out72: haxe.io.BytesBuffer;
        var bytesAlignBuffer14: hl.Bytes;
        var out73: haxe.io.BytesBuffer;
        var b51: hl.Bytes;
        var pos51: Int;
        var out74: haxe.io.BytesBuffer;
        var b52: hl.Bytes;
        var pos52: Int;
        var v1Dps: Int;
        var out75: haxe.io.BytesBuffer;
        var b53: hl.Bytes;
        var pos53: Int;
        var out76: haxe.io.BytesBuffer;
        var b54: hl.Bytes;
        var pos54: Int;
        var out77: haxe.io.BytesBuffer;
        var out78: haxe.io.BytesBuffer;
        var b55: hl.Bytes;
        var pos55: Int;
        var out79: haxe.io.BytesBuffer;
        var b56: hl.Bytes;
        var pos56: Int;
        var v1Duration: Float;
        var out80: haxe.io.BytesBuffer;
        var bytesAlignBuffer15: hl.Bytes;
        var out81: haxe.io.BytesBuffer;
        var b57: hl.Bytes;
        var pos57: Int;
        var out82: haxe.io.BytesBuffer;
        var b58: hl.Bytes;
        var pos58: Int;
        var v1Duration2: Float;
        var out83: haxe.io.BytesBuffer;
        var bytesAlignBuffer16: hl.Bytes;
        var out84: haxe.io.BytesBuffer;
        var b59: hl.Bytes;
        var pos59: Int;
        var out85: haxe.io.BytesBuffer;
        var b60: hl.Bytes;
        var pos60: Int;
        var v1EffectCD: Float;
        var out86: haxe.io.BytesBuffer;
        var bytesAlignBuffer17: hl.Bytes;
        var out87: haxe.io.BytesBuffer;
        var b61: hl.Bytes;
        var pos61: Int;
        var out88: haxe.io.BytesBuffer;
        var b62: hl.Bytes;
        var pos62: Int;
        var v1Frict: Float;
        var out89: haxe.io.BytesBuffer;
        var bytesAlignBuffer18: hl.Bytes;
        var out90: haxe.io.BytesBuffer;
        var b63: hl.Bytes;
        var pos63: Int;
        var out91: haxe.io.BytesBuffer;
        var b64: hl.Bytes;
        var pos64: Int;
        var v1Height: Float;
        var out92: haxe.io.BytesBuffer;
        var bytesAlignBuffer19: hl.Bytes;
        var out93: haxe.io.BytesBuffer;
        var b65: hl.Bytes;
        var pos65: Int;
        var out94: haxe.io.BytesBuffer;
        var b66: hl.Bytes;
        var pos66: Int;
        var v1Life: Float;
        var out95: haxe.io.BytesBuffer;
        var bytesAlignBuffer20: hl.Bytes;
        var out96: haxe.io.BytesBuffer;
        var b67: hl.Bytes;
        var pos67: Int;
        var out97: haxe.io.BytesBuffer;
        var b68: hl.Bytes;
        var pos68: Int;
        var v1Lock: Float;
        var out98: haxe.io.BytesBuffer;
        var bytesAlignBuffer21: hl.Bytes;
        var out99: haxe.io.BytesBuffer;
        var b69: hl.Bytes;
        var pos69: Int;
        var out100: haxe.io.BytesBuffer;
        var b70: hl.Bytes;
        var pos70: Int;
        var v1Max: Int;
        var out101: haxe.io.BytesBuffer;
        var b71: hl.Bytes;
        var pos71: Int;
        var out102: haxe.io.BytesBuffer;
        var b72: hl.Bytes;
        var pos72: Int;
        var out103: haxe.io.BytesBuffer;
        var v1Mob: String;
        var out104: haxe.io.BytesBuffer;
        var b73: hl.Bytes;
        var pos73: Int;
        var ofString6: haxe.io.Bytes;
        var var1645: Int;
        var out105: haxe.io.BytesBuffer;
        var b74: hl.Bytes;
        var pos74: Int;
        var out106: haxe.io.BytesBuffer;
        var b75: hl.Bytes;
        var pos75: Int;
        var out107: haxe.io.BytesBuffer;
        var out108: haxe.io.BytesBuffer;
        var b76: hl.Bytes;
        var pos76: Int;
        var out109: haxe.io.BytesBuffer;
        var b77: hl.Bytes;
        var pos77: Int;
        var v1Move: Float;
        var out110: haxe.io.BytesBuffer;
        var bytesAlignBuffer22: hl.Bytes;
        var out111: haxe.io.BytesBuffer;
        var b78: hl.Bytes;
        var pos78: Int;
        var out112: haxe.io.BytesBuffer;
        var b79: hl.Bytes;
        var pos79: Int;
        var v1Range: Int;
        var out113: haxe.io.BytesBuffer;
        var b80: hl.Bytes;
        var pos80: Int;
        var out114: haxe.io.BytesBuffer;
        var b81: hl.Bytes;
        var pos81: Int;
        var out115: haxe.io.BytesBuffer;
        var out116: haxe.io.BytesBuffer;
        var b82: hl.Bytes;
        var pos82: Int;
        var out117: haxe.io.BytesBuffer;
        var b83: hl.Bytes;
        var pos83: Int;
        var v1Speed: Float;
        var out118: haxe.io.BytesBuffer;
        var bytesAlignBuffer23: hl.Bytes;
        var out119: haxe.io.BytesBuffer;
        var b84: hl.Bytes;
        var pos84: Int;
        var out120: haxe.io.BytesBuffer;
        var b85: hl.Bytes;
        var pos85: Int;
        var v1StayDuration: Float;
        var out121: haxe.io.BytesBuffer;
        var bytesAlignBuffer24: hl.Bytes;
        var out122: haxe.io.BytesBuffer;
        var b86: hl.Bytes;
        var pos86: Int;
        var out123: haxe.io.BytesBuffer;
        var b87: hl.Bytes;
        var pos87: Int;
        var v1StunTime: Float;
        var out124: haxe.io.BytesBuffer;
        var bytesAlignBuffer25: hl.Bytes;
        var out125: haxe.io.BytesBuffer;
        var b88: hl.Bytes;
        var pos88: Int;
        var out126: haxe.io.BytesBuffer;
        var b89: hl.Bytes;
        var pos89: Int;
        var v1Tick: Float;
        var out127: haxe.io.BytesBuffer;
        var bytesAlignBuffer26: hl.Bytes;
        var out128: haxe.io.BytesBuffer;
        var b90: hl.Bytes;
        var pos90: Int;
        var out129: haxe.io.BytesBuffer;
        var b91: hl.Bytes;
        var pos91: Int;
        var v1TriggerDelay: Float;
        var out130: haxe.io.BytesBuffer;
        var bytesAlignBuffer27: hl.Bytes;
        var out131: haxe.io.BytesBuffer;
        var b92: hl.Bytes;
        var pos92: Int;
        var out132: haxe.io.BytesBuffer;
        var b93: hl.Bytes;
        var pos93: Int;
        var v1TriggerDelay2: Float;
        var out133: haxe.io.BytesBuffer;
        var bytesAlignBuffer28: hl.Bytes;
        var out134: haxe.io.BytesBuffer;
        var b94: hl.Bytes;
        var pos94: Int;
        var out135: haxe.io.BytesBuffer;
        var b95: hl.Bytes;
        var pos95: Int;
        var v1TriggerDistance: Float;
        var out136: haxe.io.BytesBuffer;
        var bytesAlignBuffer29: hl.Bytes;
        var out137: haxe.io.BytesBuffer;
        var b96: hl.Bytes;
        var pos96: Int;
        var out138: haxe.io.BytesBuffer;
        var b97: hl.Bytes;
        var pos97: Int;
        var v1Width: Float;
        var out139: haxe.io.BytesBuffer;
        var bytesAlignBuffer30: hl.Bytes;
        var out140: haxe.io.BytesBuffer;
        var b98: hl.Bytes;
        var pos98: Int;
        var out141: haxe.io.BytesBuffer;
        var b99: hl.Bytes;
        var pos99: Int;
        var v1X: Float;
        var out142: haxe.io.BytesBuffer;
        var bytesAlignBuffer31: hl.Bytes;
        var out143: haxe.io.BytesBuffer;
        var b100: hl.Bytes;
        var pos100: Int;
        var out144: haxe.io.BytesBuffer;
        var b101: hl.Bytes;
        var pos101: Int;
        var v1Y: Float;
        var out145: haxe.io.BytesBuffer;
        var bytesAlignBuffer32: hl.Bytes;
        var bytesAlignBuffer33: hl.Bytes;
        var vSfxCharge: String;
        var out147: haxe.io.BytesBuffer;
        var b102: hl.Bytes;
        var pos102: Int;
        var ofString7: haxe.io.Bytes;
        var var2332: Int;
        var out148: haxe.io.BytesBuffer;
        var b103: hl.Bytes;
        var pos103: Int;
        var out149: haxe.io.BytesBuffer;
        var b104: hl.Bytes;
        var pos104: Int;
        var out150: haxe.io.BytesBuffer;
        var vSfxHit: String;
        var out151: haxe.io.BytesBuffer;
        var b105: hl.Bytes;
        var pos105: Int;
        var ofString8: haxe.io.Bytes;
        var var2384: Int;
        var out152: haxe.io.BytesBuffer;
        var b106: hl.Bytes;
        var pos106: Int;
        var out153: haxe.io.BytesBuffer;
        var b107: hl.Bytes;
        var pos107: Int;
        var out154: haxe.io.BytesBuffer;
        var vSfxRelease: String;
        var out155: haxe.io.BytesBuffer;
        var b108: hl.Bytes;
        var pos108: Int;
        var ofString9: haxe.io.Bytes;
        var var2436: Int;
        var out156: haxe.io.BytesBuffer;
        var b109: hl.Bytes;
        var pos109: Int;
        var out157: haxe.io.BytesBuffer;
        var b110: hl.Bytes;
        var pos110: Int;
        var out158: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var distance2: Float = this.distance;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), distance2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, distance2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var angle2: Float = this.angle;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), angle2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, angle2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var angSpeedFctr2: Float = this.angSpeedFctr;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), angSpeedFctr2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, angSpeedFctr2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        __ctx.addKnownRef(this.linked);
        var v: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.arcSkill;
        if (v == null) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out5.b);
            var pos2: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var fbits: Int = 0;
            if (v.chargeAnim != null) {
                fbits = fbits | 1;
            }
            if (v.chargeAnimSpd != null) {
                fbits = fbits | 2;
            }
            if (v.execAnim != null) {
                fbits = fbits | 4;
            }
            if (v.execAnimSpd != null) {
                fbits = fbits | 8;
            }
            if (v.fxId != null) {
                fbits = fbits | 16;
            }
            if (v.id != null) {
                fbits = fbits | 32;
            }
            if (v.power != null) {
                fbits = fbits | 64;
            }
            if (v.props != null) {
                fbits = fbits | 128;
            }
            if (v.sfxCharge != null) {
                fbits = fbits | 256;
            }
            if (v.sfxHit != null) {
                fbits = fbits | 512;
            }
            if (v.sfxRelease != null) {
                fbits = fbits | 1024;
            }
            var var139: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b3 = (@:privateAccess out6.b);
                pos3 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos3 + 1;
                b3[pos3] = var139;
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
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var139);
                @:privateAccess out8.pos += 4;
            }
            var var168: Int = (v.allowInAir ? 1 : 0);
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out9.b);
            var pos5: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos5 + 1;
            b5[pos5] = var168;
            var var178: Int = (v.allowSameSkillNearby ? 1 : 0);
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out10.b);
            var pos6: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos6 + 1;
            b6[pos6] = var178;
            var vBreachResistance: Float = v.breachResistance;
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                (@:privateAccess out11.__expand(0));
            }
            if ((@:privateAccess out11.pos) & 3 == 0) {
                (@:privateAccess out11.b).setF32((@:privateAccess out11.pos), vBreachResistance);
            } else {
                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer4.setF32(0, vBreachResistance);
                ((@:privateAccess out11.b)).blit((@:privateAccess out11.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out11.pos += 4;
            var vCharge: Float = v.charge;
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            if ((@:privateAccess out12.pos) & 3 == 0) {
                (@:privateAccess out12.b).setF32((@:privateAccess out12.pos), vCharge);
            } else {
                bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer5.setF32(0, vCharge);
                ((@:privateAccess out12.b)).blit((@:privateAccess out12.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out12.pos += 4;
            if (fbits & 1 != 0) {
                vChargeAnim = v.chargeAnim;
                if (vChargeAnim == null) {
                    out13 = __ctx.out;
                    if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                        (@:privateAccess out13.__expand(0));
                    }
                    b7 = (@:privateAccess out13.b);
                    pos7 = (@:privateAccess out13.pos);
                    @:privateAccess out13.pos = pos7 + 1;
                    b7[pos7] = 0;
                } else {
                    ofString2 = haxe.io.Bytes.ofString(vChargeAnim, null);
                    var256 = ofString2.length + 1;
                    if (var256 >= 0 && var256 < 128) {
                        out14 = __ctx.out;
                        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                            (@:privateAccess out14.__expand(0));
                        }
                        b8 = (@:privateAccess out14.b);
                        pos8 = (@:privateAccess out14.pos);
                        @:privateAccess out14.pos = pos8 + 1;
                        b8[pos8] = var256;
                    } else {
                        out15 = __ctx.out;
                        if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                            (@:privateAccess out15.__expand(0));
                        }
                        b9 = (@:privateAccess out15.b);
                        pos9 = (@:privateAccess out15.pos);
                        @:privateAccess out15.pos = pos9 + 1;
                        b9[pos9] = 128;
                        out16 = __ctx.out;
                        if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                            (@:privateAccess out16.__expand(0));
                        }
                        (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), var256);
                        @:privateAccess out16.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
            }
            if (fbits & 2 != 0) {
                if (v.chargeAnimSpd == null) {
                    out17 = __ctx.out;
                    if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                        (@:privateAccess out17.__expand(0));
                    }
                    b10 = (@:privateAccess out17.b);
                    pos10 = (@:privateAccess out17.pos);
                    @:privateAccess out17.pos = pos10 + 1;
                    b10[pos10] = 0;
                } else {
                    out18 = __ctx.out;
                    if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                        (@:privateAccess out18.__expand(0));
                    }
                    b11 = (@:privateAccess out18.b);
                    pos11 = (@:privateAccess out18.pos);
                    @:privateAccess out18.pos = pos11 + 1;
                    b11[pos11] = 1;
                    vChargeAnimSpd = cast(v.chargeAnimSpd, Float);
                    out19 = __ctx.out;
                    if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                        (@:privateAccess out19.__expand(0));
                    }
                    if ((@:privateAccess out19.pos) & 3 == 0) {
                        (@:privateAccess out19.b).setF32((@:privateAccess out19.pos), vChargeAnimSpd);
                    } else {
                        bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer6.setF32(0, vChargeAnimSpd);
                        ((@:privateAccess out19.b)).blit((@:privateAccess out19.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out19.pos += 4;
                }
            }
            var vCoolDown: Float = v.coolDown;
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
                (@:privateAccess out20.__expand(0));
            }
            if ((@:privateAccess out20.pos) & 3 == 0) {
                (@:privateAccess out20.b).setF32((@:privateAccess out20.pos), vCoolDown);
            } else {
                bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer7.setF32(0, vCoolDown);
                ((@:privateAccess out20.b)).blit((@:privateAccess out20.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out20.pos += 4;
            var var369: Int = (v.disableAnnounceFx ? 1 : 0);
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out21.b);
            var pos12: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos12 + 1;
            b12[pos12] = var369;
            if (fbits & 4 != 0) {
                vExecAnim = v.execAnim;
                if (vExecAnim == null) {
                    out22 = __ctx.out;
                    if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                        (@:privateAccess out22.__expand(0));
                    }
                    b13 = (@:privateAccess out22.b);
                    pos13 = (@:privateAccess out22.pos);
                    @:privateAccess out22.pos = pos13 + 1;
                    b13[pos13] = 0;
                } else {
                    ofString3 = haxe.io.Bytes.ofString(vExecAnim, null);
                    var395 = ofString3.length + 1;
                    if (var395 >= 0 && var395 < 128) {
                        out23 = __ctx.out;
                        if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                            (@:privateAccess out23.__expand(0));
                        }
                        b14 = (@:privateAccess out23.b);
                        pos14 = (@:privateAccess out23.pos);
                        @:privateAccess out23.pos = pos14 + 1;
                        b14[pos14] = var395;
                    } else {
                        out24 = __ctx.out;
                        if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                            (@:privateAccess out24.__expand(0));
                        }
                        b15 = (@:privateAccess out24.b);
                        pos15 = (@:privateAccess out24.pos);
                        @:privateAccess out24.pos = pos15 + 1;
                        b15[pos15] = 128;
                        out25 = __ctx.out;
                        if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                            (@:privateAccess out25.__expand(0));
                        }
                        (@:privateAccess out25.b).setI32((@:privateAccess out25.pos), var395);
                        @:privateAccess out25.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                }
            }
            if (fbits & 8 != 0) {
                if (v.execAnimSpd == null) {
                    out26 = __ctx.out;
                    if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                        (@:privateAccess out26.__expand(0));
                    }
                    b16 = (@:privateAccess out26.b);
                    pos16 = (@:privateAccess out26.pos);
                    @:privateAccess out26.pos = pos16 + 1;
                    b16[pos16] = 0;
                } else {
                    out27 = __ctx.out;
                    if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                        (@:privateAccess out27.__expand(0));
                    }
                    b17 = (@:privateAccess out27.b);
                    pos17 = (@:privateAccess out27.pos);
                    @:privateAccess out27.pos = pos17 + 1;
                    b17[pos17] = 1;
                    vExecAnimSpd = cast(v.execAnimSpd, Float);
                    out28 = __ctx.out;
                    if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
                        (@:privateAccess out28.__expand(0));
                    }
                    if ((@:privateAccess out28.pos) & 3 == 0) {
                        (@:privateAccess out28.b).setF32((@:privateAccess out28.pos), vExecAnimSpd);
                    } else {
                        bytesAlignBuffer8 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer8.setF32(0, vExecAnimSpd);
                        ((@:privateAccess out28.b)).blit((@:privateAccess out28.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out28.pos += 4;
                }
            }
            if (fbits & 16 != 0) {
                vFxId = v.fxId;
                if (vFxId == null) {
                    out29 = __ctx.out;
                    if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                        (@:privateAccess out29.__expand(0));
                    }
                    b18 = (@:privateAccess out29.b);
                    pos18 = (@:privateAccess out29.pos);
                    @:privateAccess out29.pos = pos18 + 1;
                    b18[pos18] = 0;
                } else {
                    ofString4 = haxe.io.Bytes.ofString(vFxId, null);
                    var497 = ofString4.length + 1;
                    if (var497 >= 0 && var497 < 128) {
                        out30 = __ctx.out;
                        if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                            (@:privateAccess out30.__expand(0));
                        }
                        b19 = (@:privateAccess out30.b);
                        pos19 = (@:privateAccess out30.pos);
                        @:privateAccess out30.pos = pos19 + 1;
                        b19[pos19] = var497;
                    } else {
                        out31 = __ctx.out;
                        if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                            (@:privateAccess out31.__expand(0));
                        }
                        b20 = (@:privateAccess out31.b);
                        pos20 = (@:privateAccess out31.pos);
                        @:privateAccess out31.pos = pos20 + 1;
                        b20[pos20] = 128;
                        out32 = __ctx.out;
                        if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 4) {
                            (@:privateAccess out32.__expand(0));
                        }
                        (@:privateAccess out32.b).setI32((@:privateAccess out32.pos), var497);
                        @:privateAccess out32.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                }
            }
            var vHitFrame: Int = v.hitFrame;
            if (vHitFrame >= 0 && vHitFrame < 128) {
                out33 = __ctx.out;
                if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                    (@:privateAccess out33.__expand(0));
                }
                b21 = (@:privateAccess out33.b);
                pos21 = (@:privateAccess out33.pos);
                @:privateAccess out33.pos = pos21 + 1;
                b21[pos21] = vHitFrame;
            } else {
                out34 = __ctx.out;
                if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                    (@:privateAccess out34.__expand(0));
                }
                b22 = (@:privateAccess out34.b);
                pos22 = (@:privateAccess out34.pos);
                @:privateAccess out34.pos = pos22 + 1;
                b22[pos22] = 128;
                out35 = __ctx.out;
                if ((@:privateAccess out35.size) < (@:privateAccess out35.pos) + 4) {
                    (@:privateAccess out35.__expand(0));
                }
                (@:privateAccess out35.b).setI32((@:privateAccess out35.pos), vHitFrame);
                @:privateAccess out35.pos += 4;
            }
            if (fbits & 32 != 0) {
                vId = v.id;
                if (vId == null) {
                    out36 = __ctx.out;
                    if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                        (@:privateAccess out36.__expand(0));
                    }
                    b23 = (@:privateAccess out36.b);
                    pos23 = (@:privateAccess out36.pos);
                    @:privateAccess out36.pos = pos23 + 1;
                    b23[pos23] = 0;
                } else {
                    ofString5 = haxe.io.Bytes.ofString(vId, null);
                    var580 = ofString5.length + 1;
                    if (var580 >= 0 && var580 < 128) {
                        out37 = __ctx.out;
                        if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                            (@:privateAccess out37.__expand(0));
                        }
                        b24 = (@:privateAccess out37.b);
                        pos24 = (@:privateAccess out37.pos);
                        @:privateAccess out37.pos = pos24 + 1;
                        b24[pos24] = var580;
                    } else {
                        out38 = __ctx.out;
                        if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                            (@:privateAccess out38.__expand(0));
                        }
                        b25 = (@:privateAccess out38.b);
                        pos25 = (@:privateAccess out38.pos);
                        @:privateAccess out38.pos = pos25 + 1;
                        b25[pos25] = 128;
                        out39 = __ctx.out;
                        if ((@:privateAccess out39.size) < (@:privateAccess out39.pos) + 4) {
                            (@:privateAccess out39.__expand(0));
                        }
                        (@:privateAccess out39.b).setI32((@:privateAccess out39.pos), var580);
                        @:privateAccess out39.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                }
            }
            var var616: Int = (v.ignoreGlobalCD ? 1 : 0);
            var out40: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                (@:privateAccess out40.__expand(0));
            }
            var b26: hl.Bytes = (@:privateAccess out40.b);
            var pos26: Int = (@:privateAccess out40.pos);
            @:privateAccess out40.pos = pos26 + 1;
            b26[pos26] = var616;
            var vLockAiAfter: Float = v.lockAiAfter;
            var out41: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out41.size) < (@:privateAccess out41.pos) + 4) {
                (@:privateAccess out41.__expand(0));
            }
            if ((@:privateAccess out41.pos) & 3 == 0) {
                (@:privateAccess out41.b).setF32((@:privateAccess out41.pos), vLockAiAfter);
            } else {
                bytesAlignBuffer9 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer9.setF32(0, vLockAiAfter);
                ((@:privateAccess out41.b)).blit((@:privateAccess out41.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out41.pos += 4;
            var var653: Int = (v.manual ? 1 : 0);
            var out42: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                (@:privateAccess out42.__expand(0));
            }
            var b27: hl.Bytes = (@:privateAccess out42.b);
            var pos27: Int = (@:privateAccess out42.pos);
            @:privateAccess out42.pos = pos27 + 1;
            b27[pos27] = var653;
            if (fbits & 64 != 0) {
                __ctx.addDynamic(v.power);
            }
            if (fbits & 128 != 0) {
                v1 = v.props;
                if (v1 == null) {
                    out43 = __ctx.out;
                    if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                        (@:privateAccess out43.__expand(0));
                    }
                    b28 = (@:privateAccess out43.b);
                    pos28 = (@:privateAccess out43.pos);
                    @:privateAccess out43.pos = pos28 + 1;
                    b28[pos28] = 0;
                } else {
                    fbits1 = 0;
                    if (v1.ang != null) {
                        fbits1 = fbits1 | 1;
                    }
                    if (v1.bump != null) {
                        fbits1 = fbits1 | 2;
                    }
                    if (v1.canCancelOtherSkills != null) {
                        fbits1 = fbits1 | 4;
                    }
                    if (v1.canTriggerThroughWall != null) {
                        fbits1 = fbits1 | 8;
                    }
                    if (v1.chance != null) {
                        fbits1 = fbits1 | 16;
                    }
                    if (v1.count != null) {
                        fbits1 = fbits1 | 32;
                    }
                    if (v1.delay != null) {
                        fbits1 = fbits1 | 64;
                    }
                    if (v1.distance != null) {
                        fbits1 = fbits1 | 128;
                    }
                    if (v1.dps != null) {
                        fbits1 = fbits1 | 256;
                    }
                    if (v1.duration != null) {
                        fbits1 = fbits1 | 512;
                    }
                    if (v1.duration2 != null) {
                        fbits1 = fbits1 | 1024;
                    }
                    if (v1.effectCD != null) {
                        fbits1 = fbits1 | 2048;
                    }
                    if (v1.frict != null) {
                        fbits1 = fbits1 | 4096;
                    }
                    if (v1.height != null) {
                        fbits1 = fbits1 | 8192;
                    }
                    if (v1.life != null) {
                        fbits1 = fbits1 | 16384;
                    }
                    if (v1.lock != null) {
                        fbits1 = fbits1 | 32768;
                    }
                    if (v1.max != null) {
                        fbits1 = fbits1 | 65536;
                    }
                    if (v1.mob != null) {
                        fbits1 = fbits1 | 131072;
                    }
                    if (v1.move != null) {
                        fbits1 = fbits1 | 262144;
                    }
                    if (v1.power2 != null) {
                        fbits1 = fbits1 | 524288;
                    }
                    if (v1.range != null) {
                        fbits1 = fbits1 | 1048576;
                    }
                    if (v1.speed != null) {
                        fbits1 = fbits1 | 2097152;
                    }
                    if (v1.stayDuration != null) {
                        fbits1 = fbits1 | 4194304;
                    }
                    if (v1.stunTime != null) {
                        fbits1 = fbits1 | 8388608;
                    }
                    if (v1.tick != null) {
                        fbits1 = fbits1 | 16777216;
                    }
                    if (v1.triggerDelay != null) {
                        fbits1 = fbits1 | 33554432;
                    }
                    if (v1.triggerDelay2 != null) {
                        fbits1 = fbits1 | 67108864;
                    }
                    if (v1.triggerDistance != null) {
                        fbits1 = fbits1 | 134217728;
                    }
                    if (v1.width != null) {
                        fbits1 = fbits1 | 268435456;
                    }
                    if (v1.x != null) {
                        fbits1 = fbits1 | 536870912;
                    }
                    if (v1.y != null) {
                        fbits1 = fbits1 | 1073741824;
                    }
                    var770 = fbits1 + 1;
                    if (fbits1 + 1 >= 0 && fbits1 + 1 < 128) {
                        out44 = __ctx.out;
                        if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                            (@:privateAccess out44.__expand(0));
                        }
                        b29 = (@:privateAccess out44.b);
                        pos29 = (@:privateAccess out44.pos);
                        @:privateAccess out44.pos = pos29 + 1;
                        b29[pos29] = var770;
                    } else {
                        out45 = __ctx.out;
                        if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                            (@:privateAccess out45.__expand(0));
                        }
                        b30 = (@:privateAccess out45.b);
                        pos30 = (@:privateAccess out45.pos);
                        @:privateAccess out45.pos = pos30 + 1;
                        b30[pos30] = 128;
                        out46 = __ctx.out;
                        if ((@:privateAccess out46.size) < (@:privateAccess out46.pos) + 4) {
                            (@:privateAccess out46.__expand(0));
                        }
                        (@:privateAccess out46.b).setI32((@:privateAccess out46.pos), var770);
                        @:privateAccess out46.pos += 4;
                    }
                    if (fbits1 & 1 != 0) {
                        if (v1.ang == null) {
                            out47 = __ctx.out;
                            if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                                (@:privateAccess out47.__expand(0));
                            }
                            b31 = (@:privateAccess out47.b);
                            pos31 = (@:privateAccess out47.pos);
                            @:privateAccess out47.pos = pos31 + 1;
                            b31[pos31] = 0;
                        } else {
                            out48 = __ctx.out;
                            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                                (@:privateAccess out48.__expand(0));
                            }
                            b32 = (@:privateAccess out48.b);
                            pos32 = (@:privateAccess out48.pos);
                            @:privateAccess out48.pos = pos32 + 1;
                            b32[pos32] = 1;
                            v1Ang = cast(v1.ang, Float);
                            out49 = __ctx.out;
                            if ((@:privateAccess out49.size) < (@:privateAccess out49.pos) + 4) {
                                (@:privateAccess out49.__expand(0));
                            }
                            if ((@:privateAccess out49.pos) & 3 == 0) {
                                (@:privateAccess out49.b).setF32((@:privateAccess out49.pos), v1Ang);
                            } else {
                                bytesAlignBuffer10 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer10.setF32(0, v1Ang);
                                ((@:privateAccess out49.b)).blit((@:privateAccess out49.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out49.pos += 4;
                        }
                    }
                    if (fbits1 & 2 != 0) {
                        if (v1.bump == null) {
                            out50 = __ctx.out;
                            if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                                (@:privateAccess out50.__expand(0));
                            }
                            b33 = (@:privateAccess out50.b);
                            pos33 = (@:privateAccess out50.pos);
                            @:privateAccess out50.pos = pos33 + 1;
                            b33[pos33] = 0;
                        } else {
                            out51 = __ctx.out;
                            if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                                (@:privateAccess out51.__expand(0));
                            }
                            b34 = (@:privateAccess out51.b);
                            pos34 = (@:privateAccess out51.pos);
                            @:privateAccess out51.pos = pos34 + 1;
                            b34[pos34] = 1;
                            v1Bump = cast(v1.bump, Float);
                            out52 = __ctx.out;
                            if ((@:privateAccess out52.size) < (@:privateAccess out52.pos) + 4) {
                                (@:privateAccess out52.__expand(0));
                            }
                            if ((@:privateAccess out52.pos) & 3 == 0) {
                                (@:privateAccess out52.b).setF32((@:privateAccess out52.pos), v1Bump);
                            } else {
                                bytesAlignBuffer11 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer11.setF32(0, v1Bump);
                                ((@:privateAccess out52.b)).blit((@:privateAccess out52.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out52.pos += 4;
                        }
                    }
                    if (fbits1 & 4 != 0) {
                        if (v1.canCancelOtherSkills == null) {
                            out53 = __ctx.out;
                            if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                                (@:privateAccess out53.__expand(0));
                            }
                            b35 = (@:privateAccess out53.b);
                            pos35 = (@:privateAccess out53.pos);
                            @:privateAccess out53.pos = pos35 + 1;
                            b35[pos35] = 0;
                        } else {
                            out54 = __ctx.out;
                            if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                                (@:privateAccess out54.__expand(0));
                            }
                            b36 = (@:privateAccess out54.b);
                            pos36 = (@:privateAccess out54.pos);
                            @:privateAccess out54.pos = pos36 + 1;
                            b36[pos36] = 1;
                            var924 = (cast(v1.canCancelOtherSkills, Bool) ? 1 : 0);
                            out55 = __ctx.out;
                            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                                (@:privateAccess out55.__expand(0));
                            }
                            b37 = (@:privateAccess out55.b);
                            pos37 = (@:privateAccess out55.pos);
                            @:privateAccess out55.pos = pos37 + 1;
                            b37[pos37] = var924;
                        }
                    }
                    if (fbits1 & 8 != 0) {
                        if (v1.canTriggerThroughWall == null) {
                            out56 = __ctx.out;
                            if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                                (@:privateAccess out56.__expand(0));
                            }
                            b38 = (@:privateAccess out56.b);
                            pos38 = (@:privateAccess out56.pos);
                            @:privateAccess out56.pos = pos38 + 1;
                            b38[pos38] = 0;
                        } else {
                            out57 = __ctx.out;
                            if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                                (@:privateAccess out57.__expand(0));
                            }
                            b39 = (@:privateAccess out57.b);
                            pos39 = (@:privateAccess out57.pos);
                            @:privateAccess out57.pos = pos39 + 1;
                            b39[pos39] = 1;
                            var957 = (cast(v1.canTriggerThroughWall, Bool) ? 1 : 0);
                            out58 = __ctx.out;
                            if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                                (@:privateAccess out58.__expand(0));
                            }
                            b40 = (@:privateAccess out58.b);
                            pos40 = (@:privateAccess out58.pos);
                            @:privateAccess out58.pos = pos40 + 1;
                            b40[pos40] = var957;
                        }
                    }
                    if (fbits1 & 16 != 0) {
                        if (v1.chance == null) {
                            out59 = __ctx.out;
                            if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                                (@:privateAccess out59.__expand(0));
                            }
                            b41 = (@:privateAccess out59.b);
                            pos41 = (@:privateAccess out59.pos);
                            @:privateAccess out59.pos = pos41 + 1;
                            b41[pos41] = 0;
                        } else {
                            out60 = __ctx.out;
                            if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                                (@:privateAccess out60.__expand(0));
                            }
                            b42 = (@:privateAccess out60.b);
                            pos42 = (@:privateAccess out60.pos);
                            @:privateAccess out60.pos = pos42 + 1;
                            b42[pos42] = 1;
                            v1Chance = cast(v1.chance, Float);
                            out61 = __ctx.out;
                            if ((@:privateAccess out61.size) < (@:privateAccess out61.pos) + 4) {
                                (@:privateAccess out61.__expand(0));
                            }
                            if ((@:privateAccess out61.pos) & 3 == 0) {
                                (@:privateAccess out61.b).setF32((@:privateAccess out61.pos), v1Chance);
                            } else {
                                bytesAlignBuffer12 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer12.setF32(0, v1Chance);
                                ((@:privateAccess out61.b)).blit((@:privateAccess out61.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out61.pos += 4;
                        }
                    }
                    if (fbits1 & 32 != 0) {
                        if (v1.count == null) {
                            out62 = __ctx.out;
                            if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                                (@:privateAccess out62.__expand(0));
                            }
                            b43 = (@:privateAccess out62.b);
                            pos43 = (@:privateAccess out62.pos);
                            @:privateAccess out62.pos = pos43 + 1;
                            b43[pos43] = 0;
                        } else {
                            out63 = __ctx.out;
                            if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
                                (@:privateAccess out63.__expand(0));
                            }
                            b44 = (@:privateAccess out63.b);
                            pos44 = (@:privateAccess out63.pos);
                            @:privateAccess out63.pos = pos44 + 1;
                            b44[pos44] = 1;
                            v1Count = cast(v1.count, Int);
                            if (v1Count >= 0 && v1Count < 128) {
                                out64 = __ctx.out;
                                if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                                    (@:privateAccess out64.__expand(0));
                                }
                                b45 = (@:privateAccess out64.b);
                                pos45 = (@:privateAccess out64.pos);
                                @:privateAccess out64.pos = pos45 + 1;
                                b45[pos45] = v1Count;
                            } else {
                                out65 = __ctx.out;
                                if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                                    (@:privateAccess out65.__expand(0));
                                }
                                b46 = (@:privateAccess out65.b);
                                pos46 = (@:privateAccess out65.pos);
                                @:privateAccess out65.pos = pos46 + 1;
                                b46[pos46] = 128;
                                out66 = __ctx.out;
                                if ((@:privateAccess out66.size) < (@:privateAccess out66.pos) + 4) {
                                    (@:privateAccess out66.__expand(0));
                                }
                                (@:privateAccess out66.b).setI32((@:privateAccess out66.pos), v1Count);
                                @:privateAccess out66.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 64 != 0) {
                        if (v1.delay == null) {
                            out67 = __ctx.out;
                            if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                                (@:privateAccess out67.__expand(0));
                            }
                            b47 = (@:privateAccess out67.b);
                            pos47 = (@:privateAccess out67.pos);
                            @:privateAccess out67.pos = pos47 + 1;
                            b47[pos47] = 0;
                        } else {
                            out68 = __ctx.out;
                            if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                                (@:privateAccess out68.__expand(0));
                            }
                            b48 = (@:privateAccess out68.b);
                            pos48 = (@:privateAccess out68.pos);
                            @:privateAccess out68.pos = pos48 + 1;
                            b48[pos48] = 1;
                            v1Delay = cast(v1.delay, Float);
                            out69 = __ctx.out;
                            if ((@:privateAccess out69.size) < (@:privateAccess out69.pos) + 4) {
                                (@:privateAccess out69.__expand(0));
                            }
                            if ((@:privateAccess out69.pos) & 3 == 0) {
                                (@:privateAccess out69.b).setF32((@:privateAccess out69.pos), v1Delay);
                            } else {
                                bytesAlignBuffer13 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer13.setF32(0, v1Delay);
                                ((@:privateAccess out69.b)).blit((@:privateAccess out69.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out69.pos += 4;
                        }
                    }
                    if (fbits1 & 128 != 0) {
                        if (v1.distance == null) {
                            out70 = __ctx.out;
                            if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                                (@:privateAccess out70.__expand(0));
                            }
                            b49 = (@:privateAccess out70.b);
                            pos49 = (@:privateAccess out70.pos);
                            @:privateAccess out70.pos = pos49 + 1;
                            b49[pos49] = 0;
                        } else {
                            out71 = __ctx.out;
                            if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                                (@:privateAccess out71.__expand(0));
                            }
                            b50 = (@:privateAccess out71.b);
                            pos50 = (@:privateAccess out71.pos);
                            @:privateAccess out71.pos = pos50 + 1;
                            b50[pos50] = 1;
                            v1Distance = cast(v1.distance, Float);
                            out72 = __ctx.out;
                            if ((@:privateAccess out72.size) < (@:privateAccess out72.pos) + 4) {
                                (@:privateAccess out72.__expand(0));
                            }
                            if ((@:privateAccess out72.pos) & 3 == 0) {
                                (@:privateAccess out72.b).setF32((@:privateAccess out72.pos), v1Distance);
                            } else {
                                bytesAlignBuffer14 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer14.setF32(0, v1Distance);
                                ((@:privateAccess out72.b)).blit((@:privateAccess out72.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out72.pos += 4;
                        }
                    }
                    if (fbits1 & 256 != 0) {
                        if (v1.dps == null) {
                            out73 = __ctx.out;
                            if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                                (@:privateAccess out73.__expand(0));
                            }
                            b51 = (@:privateAccess out73.b);
                            pos51 = (@:privateAccess out73.pos);
                            @:privateAccess out73.pos = pos51 + 1;
                            b51[pos51] = 0;
                        } else {
                            out74 = __ctx.out;
                            if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
                                (@:privateAccess out74.__expand(0));
                            }
                            b52 = (@:privateAccess out74.b);
                            pos52 = (@:privateAccess out74.pos);
                            @:privateAccess out74.pos = pos52 + 1;
                            b52[pos52] = 1;
                            v1Dps = cast(v1.dps, Int);
                            if (v1Dps >= 0 && v1Dps < 128) {
                                out75 = __ctx.out;
                                if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                                    (@:privateAccess out75.__expand(0));
                                }
                                b53 = (@:privateAccess out75.b);
                                pos53 = (@:privateAccess out75.pos);
                                @:privateAccess out75.pos = pos53 + 1;
                                b53[pos53] = v1Dps;
                            } else {
                                out76 = __ctx.out;
                                if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                                    (@:privateAccess out76.__expand(0));
                                }
                                b54 = (@:privateAccess out76.b);
                                pos54 = (@:privateAccess out76.pos);
                                @:privateAccess out76.pos = pos54 + 1;
                                b54[pos54] = 128;
                                out77 = __ctx.out;
                                if ((@:privateAccess out77.size) < (@:privateAccess out77.pos) + 4) {
                                    (@:privateAccess out77.__expand(0));
                                }
                                (@:privateAccess out77.b).setI32((@:privateAccess out77.pos), v1Dps);
                                @:privateAccess out77.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 512 != 0) {
                        if (v1.duration == null) {
                            out78 = __ctx.out;
                            if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
                                (@:privateAccess out78.__expand(0));
                            }
                            b55 = (@:privateAccess out78.b);
                            pos55 = (@:privateAccess out78.pos);
                            @:privateAccess out78.pos = pos55 + 1;
                            b55[pos55] = 0;
                        } else {
                            out79 = __ctx.out;
                            if ((@:privateAccess out79.pos) == (@:privateAccess out79.size)) {
                                (@:privateAccess out79.__expand(0));
                            }
                            b56 = (@:privateAccess out79.b);
                            pos56 = (@:privateAccess out79.pos);
                            @:privateAccess out79.pos = pos56 + 1;
                            b56[pos56] = 1;
                            v1Duration = cast(v1.duration, Float);
                            out80 = __ctx.out;
                            if ((@:privateAccess out80.size) < (@:privateAccess out80.pos) + 4) {
                                (@:privateAccess out80.__expand(0));
                            }
                            if ((@:privateAccess out80.pos) & 3 == 0) {
                                (@:privateAccess out80.b).setF32((@:privateAccess out80.pos), v1Duration);
                            } else {
                                bytesAlignBuffer15 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer15.setF32(0, v1Duration);
                                ((@:privateAccess out80.b)).blit((@:privateAccess out80.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out80.pos += 4;
                        }
                    }
                    if (fbits1 & 1024 != 0) {
                        if (v1.duration2 == null) {
                            out81 = __ctx.out;
                            if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                                (@:privateAccess out81.__expand(0));
                            }
                            b57 = (@:privateAccess out81.b);
                            pos57 = (@:privateAccess out81.pos);
                            @:privateAccess out81.pos = pos57 + 1;
                            b57[pos57] = 0;
                        } else {
                            out82 = __ctx.out;
                            if ((@:privateAccess out82.pos) == (@:privateAccess out82.size)) {
                                (@:privateAccess out82.__expand(0));
                            }
                            b58 = (@:privateAccess out82.b);
                            pos58 = (@:privateAccess out82.pos);
                            @:privateAccess out82.pos = pos58 + 1;
                            b58[pos58] = 1;
                            v1Duration2 = cast(v1.duration2, Float);
                            out83 = __ctx.out;
                            if ((@:privateAccess out83.size) < (@:privateAccess out83.pos) + 4) {
                                (@:privateAccess out83.__expand(0));
                            }
                            if ((@:privateAccess out83.pos) & 3 == 0) {
                                (@:privateAccess out83.b).setF32((@:privateAccess out83.pos), v1Duration2);
                            } else {
                                bytesAlignBuffer16 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer16.setF32(0, v1Duration2);
                                ((@:privateAccess out83.b)).blit((@:privateAccess out83.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out83.pos += 4;
                        }
                    }
                    if (fbits1 & 2048 != 0) {
                        if (v1.effectCD == null) {
                            out84 = __ctx.out;
                            if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                                (@:privateAccess out84.__expand(0));
                            }
                            b59 = (@:privateAccess out84.b);
                            pos59 = (@:privateAccess out84.pos);
                            @:privateAccess out84.pos = pos59 + 1;
                            b59[pos59] = 0;
                        } else {
                            out85 = __ctx.out;
                            if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                                (@:privateAccess out85.__expand(0));
                            }
                            b60 = (@:privateAccess out85.b);
                            pos60 = (@:privateAccess out85.pos);
                            @:privateAccess out85.pos = pos60 + 1;
                            b60[pos60] = 1;
                            v1EffectCD = cast(v1.effectCD, Float);
                            out86 = __ctx.out;
                            if ((@:privateAccess out86.size) < (@:privateAccess out86.pos) + 4) {
                                (@:privateAccess out86.__expand(0));
                            }
                            if ((@:privateAccess out86.pos) & 3 == 0) {
                                (@:privateAccess out86.b).setF32((@:privateAccess out86.pos), v1EffectCD);
                            } else {
                                bytesAlignBuffer17 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer17.setF32(0, v1EffectCD);
                                ((@:privateAccess out86.b)).blit((@:privateAccess out86.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out86.pos += 4;
                        }
                    }
                    if (fbits1 & 4096 != 0) {
                        if (v1.frict == null) {
                            out87 = __ctx.out;
                            if ((@:privateAccess out87.pos) == (@:privateAccess out87.size)) {
                                (@:privateAccess out87.__expand(0));
                            }
                            b61 = (@:privateAccess out87.b);
                            pos61 = (@:privateAccess out87.pos);
                            @:privateAccess out87.pos = pos61 + 1;
                            b61[pos61] = 0;
                        } else {
                            out88 = __ctx.out;
                            if ((@:privateAccess out88.pos) == (@:privateAccess out88.size)) {
                                (@:privateAccess out88.__expand(0));
                            }
                            b62 = (@:privateAccess out88.b);
                            pos62 = (@:privateAccess out88.pos);
                            @:privateAccess out88.pos = pos62 + 1;
                            b62[pos62] = 1;
                            v1Frict = cast(v1.frict, Float);
                            out89 = __ctx.out;
                            if ((@:privateAccess out89.size) < (@:privateAccess out89.pos) + 4) {
                                (@:privateAccess out89.__expand(0));
                            }
                            if ((@:privateAccess out89.pos) & 3 == 0) {
                                (@:privateAccess out89.b).setF32((@:privateAccess out89.pos), v1Frict);
                            } else {
                                bytesAlignBuffer18 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer18.setF32(0, v1Frict);
                                ((@:privateAccess out89.b)).blit((@:privateAccess out89.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out89.pos += 4;
                        }
                    }
                    if (fbits1 & 8192 != 0) {
                        if (v1.height == null) {
                            out90 = __ctx.out;
                            if ((@:privateAccess out90.pos) == (@:privateAccess out90.size)) {
                                (@:privateAccess out90.__expand(0));
                            }
                            b63 = (@:privateAccess out90.b);
                            pos63 = (@:privateAccess out90.pos);
                            @:privateAccess out90.pos = pos63 + 1;
                            b63[pos63] = 0;
                        } else {
                            out91 = __ctx.out;
                            if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                                (@:privateAccess out91.__expand(0));
                            }
                            b64 = (@:privateAccess out91.b);
                            pos64 = (@:privateAccess out91.pos);
                            @:privateAccess out91.pos = pos64 + 1;
                            b64[pos64] = 1;
                            v1Height = cast(v1.height, Float);
                            out92 = __ctx.out;
                            if ((@:privateAccess out92.size) < (@:privateAccess out92.pos) + 4) {
                                (@:privateAccess out92.__expand(0));
                            }
                            if ((@:privateAccess out92.pos) & 3 == 0) {
                                (@:privateAccess out92.b).setF32((@:privateAccess out92.pos), v1Height);
                            } else {
                                bytesAlignBuffer19 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer19.setF32(0, v1Height);
                                ((@:privateAccess out92.b)).blit((@:privateAccess out92.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out92.pos += 4;
                        }
                    }
                    if (fbits1 & 16384 != 0) {
                        if (v1.life == null) {
                            out93 = __ctx.out;
                            if ((@:privateAccess out93.pos) == (@:privateAccess out93.size)) {
                                (@:privateAccess out93.__expand(0));
                            }
                            b65 = (@:privateAccess out93.b);
                            pos65 = (@:privateAccess out93.pos);
                            @:privateAccess out93.pos = pos65 + 1;
                            b65[pos65] = 0;
                        } else {
                            out94 = __ctx.out;
                            if ((@:privateAccess out94.pos) == (@:privateAccess out94.size)) {
                                (@:privateAccess out94.__expand(0));
                            }
                            b66 = (@:privateAccess out94.b);
                            pos66 = (@:privateAccess out94.pos);
                            @:privateAccess out94.pos = pos66 + 1;
                            b66[pos66] = 1;
                            v1Life = cast(v1.life, Float);
                            out95 = __ctx.out;
                            if ((@:privateAccess out95.size) < (@:privateAccess out95.pos) + 4) {
                                (@:privateAccess out95.__expand(0));
                            }
                            if ((@:privateAccess out95.pos) & 3 == 0) {
                                (@:privateAccess out95.b).setF32((@:privateAccess out95.pos), v1Life);
                            } else {
                                bytesAlignBuffer20 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer20.setF32(0, v1Life);
                                ((@:privateAccess out95.b)).blit((@:privateAccess out95.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out95.pos += 4;
                        }
                    }
                    if (fbits1 & 32768 != 0) {
                        if (v1.lock == null) {
                            out96 = __ctx.out;
                            if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                                (@:privateAccess out96.__expand(0));
                            }
                            b67 = (@:privateAccess out96.b);
                            pos67 = (@:privateAccess out96.pos);
                            @:privateAccess out96.pos = pos67 + 1;
                            b67[pos67] = 0;
                        } else {
                            out97 = __ctx.out;
                            if ((@:privateAccess out97.pos) == (@:privateAccess out97.size)) {
                                (@:privateAccess out97.__expand(0));
                            }
                            b68 = (@:privateAccess out97.b);
                            pos68 = (@:privateAccess out97.pos);
                            @:privateAccess out97.pos = pos68 + 1;
                            b68[pos68] = 1;
                            v1Lock = cast(v1.lock, Float);
                            out98 = __ctx.out;
                            if ((@:privateAccess out98.size) < (@:privateAccess out98.pos) + 4) {
                                (@:privateAccess out98.__expand(0));
                            }
                            if ((@:privateAccess out98.pos) & 3 == 0) {
                                (@:privateAccess out98.b).setF32((@:privateAccess out98.pos), v1Lock);
                            } else {
                                bytesAlignBuffer21 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer21.setF32(0, v1Lock);
                                ((@:privateAccess out98.b)).blit((@:privateAccess out98.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out98.pos += 4;
                        }
                    }
                    if (fbits1 & 65536 != 0) {
                        if (v1.max == null) {
                            out99 = __ctx.out;
                            if ((@:privateAccess out99.pos) == (@:privateAccess out99.size)) {
                                (@:privateAccess out99.__expand(0));
                            }
                            b69 = (@:privateAccess out99.b);
                            pos69 = (@:privateAccess out99.pos);
                            @:privateAccess out99.pos = pos69 + 1;
                            b69[pos69] = 0;
                        } else {
                            out100 = __ctx.out;
                            if ((@:privateAccess out100.pos) == (@:privateAccess out100.size)) {
                                (@:privateAccess out100.__expand(0));
                            }
                            b70 = (@:privateAccess out100.b);
                            pos70 = (@:privateAccess out100.pos);
                            @:privateAccess out100.pos = pos70 + 1;
                            b70[pos70] = 1;
                            v1Max = cast(v1.max, Int);
                            if (v1Max >= 0 && v1Max < 128) {
                                out101 = __ctx.out;
                                if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                                    (@:privateAccess out101.__expand(0));
                                }
                                b71 = (@:privateAccess out101.b);
                                pos71 = (@:privateAccess out101.pos);
                                @:privateAccess out101.pos = pos71 + 1;
                                b71[pos71] = v1Max;
                            } else {
                                out102 = __ctx.out;
                                if ((@:privateAccess out102.pos) == (@:privateAccess out102.size)) {
                                    (@:privateAccess out102.__expand(0));
                                }
                                b72 = (@:privateAccess out102.b);
                                pos72 = (@:privateAccess out102.pos);
                                @:privateAccess out102.pos = pos72 + 1;
                                b72[pos72] = 128;
                                out103 = __ctx.out;
                                if ((@:privateAccess out103.size) < (@:privateAccess out103.pos) + 4) {
                                    (@:privateAccess out103.__expand(0));
                                }
                                (@:privateAccess out103.b).setI32((@:privateAccess out103.pos), v1Max);
                                @:privateAccess out103.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 131072 != 0) {
                        v1Mob = v1.mob;
                        if (v1Mob == null) {
                            out104 = __ctx.out;
                            if ((@:privateAccess out104.pos) == (@:privateAccess out104.size)) {
                                (@:privateAccess out104.__expand(0));
                            }
                            b73 = (@:privateAccess out104.b);
                            pos73 = (@:privateAccess out104.pos);
                            @:privateAccess out104.pos = pos73 + 1;
                            b73[pos73] = 0;
                        } else {
                            ofString6 = haxe.io.Bytes.ofString(v1Mob, null);
                            var1645 = ofString6.length + 1;
                            if (var1645 >= 0 && var1645 < 128) {
                                out105 = __ctx.out;
                                if ((@:privateAccess out105.pos) == (@:privateAccess out105.size)) {
                                    (@:privateAccess out105.__expand(0));
                                }
                                b74 = (@:privateAccess out105.b);
                                pos74 = (@:privateAccess out105.pos);
                                @:privateAccess out105.pos = pos74 + 1;
                                b74[pos74] = var1645;
                            } else {
                                out106 = __ctx.out;
                                if ((@:privateAccess out106.pos) == (@:privateAccess out106.size)) {
                                    (@:privateAccess out106.__expand(0));
                                }
                                b75 = (@:privateAccess out106.b);
                                pos75 = (@:privateAccess out106.pos);
                                @:privateAccess out106.pos = pos75 + 1;
                                b75[pos75] = 128;
                                out107 = __ctx.out;
                                if ((@:privateAccess out107.size) < (@:privateAccess out107.pos) + 4) {
                                    (@:privateAccess out107.__expand(0));
                                }
                                (@:privateAccess out107.b).setI32((@:privateAccess out107.pos), var1645);
                                @:privateAccess out107.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                        }
                    }
                    if (fbits1 & 262144 != 0) {
                        if (v1.move == null) {
                            out108 = __ctx.out;
                            if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                                (@:privateAccess out108.__expand(0));
                            }
                            b76 = (@:privateAccess out108.b);
                            pos76 = (@:privateAccess out108.pos);
                            @:privateAccess out108.pos = pos76 + 1;
                            b76[pos76] = 0;
                        } else {
                            out109 = __ctx.out;
                            if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                                (@:privateAccess out109.__expand(0));
                            }
                            b77 = (@:privateAccess out109.b);
                            pos77 = (@:privateAccess out109.pos);
                            @:privateAccess out109.pos = pos77 + 1;
                            b77[pos77] = 1;
                            v1Move = cast(v1.move, Float);
                            out110 = __ctx.out;
                            if ((@:privateAccess out110.size) < (@:privateAccess out110.pos) + 4) {
                                (@:privateAccess out110.__expand(0));
                            }
                            if ((@:privateAccess out110.pos) & 3 == 0) {
                                (@:privateAccess out110.b).setF32((@:privateAccess out110.pos), v1Move);
                            } else {
                                bytesAlignBuffer22 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer22.setF32(0, v1Move);
                                ((@:privateAccess out110.b)).blit((@:privateAccess out110.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out110.pos += 4;
                        }
                    }
                    if (fbits1 & 524288 != 0) {
                        __ctx.addDynamic(v1.power2);
                    }
                    if (fbits1 & 1048576 != 0) {
                        if (v1.range == null) {
                            out111 = __ctx.out;
                            if ((@:privateAccess out111.pos) == (@:privateAccess out111.size)) {
                                (@:privateAccess out111.__expand(0));
                            }
                            b78 = (@:privateAccess out111.b);
                            pos78 = (@:privateAccess out111.pos);
                            @:privateAccess out111.pos = pos78 + 1;
                            b78[pos78] = 0;
                        } else {
                            out112 = __ctx.out;
                            if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                                (@:privateAccess out112.__expand(0));
                            }
                            b79 = (@:privateAccess out112.b);
                            pos79 = (@:privateAccess out112.pos);
                            @:privateAccess out112.pos = pos79 + 1;
                            b79[pos79] = 1;
                            v1Range = cast(v1.range, Int);
                            if (v1Range >= 0 && v1Range < 128) {
                                out113 = __ctx.out;
                                if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                                    (@:privateAccess out113.__expand(0));
                                }
                                b80 = (@:privateAccess out113.b);
                                pos80 = (@:privateAccess out113.pos);
                                @:privateAccess out113.pos = pos80 + 1;
                                b80[pos80] = v1Range;
                            } else {
                                out114 = __ctx.out;
                                if ((@:privateAccess out114.pos) == (@:privateAccess out114.size)) {
                                    (@:privateAccess out114.__expand(0));
                                }
                                b81 = (@:privateAccess out114.b);
                                pos81 = (@:privateAccess out114.pos);
                                @:privateAccess out114.pos = pos81 + 1;
                                b81[pos81] = 128;
                                out115 = __ctx.out;
                                if ((@:privateAccess out115.size) < (@:privateAccess out115.pos) + 4) {
                                    (@:privateAccess out115.__expand(0));
                                }
                                (@:privateAccess out115.b).setI32((@:privateAccess out115.pos), v1Range);
                                @:privateAccess out115.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 2097152 != 0) {
                        if (v1.speed == null) {
                            out116 = __ctx.out;
                            if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                                (@:privateAccess out116.__expand(0));
                            }
                            b82 = (@:privateAccess out116.b);
                            pos82 = (@:privateAccess out116.pos);
                            @:privateAccess out116.pos = pos82 + 1;
                            b82[pos82] = 0;
                        } else {
                            out117 = __ctx.out;
                            if ((@:privateAccess out117.pos) == (@:privateAccess out117.size)) {
                                (@:privateAccess out117.__expand(0));
                            }
                            b83 = (@:privateAccess out117.b);
                            pos83 = (@:privateAccess out117.pos);
                            @:privateAccess out117.pos = pos83 + 1;
                            b83[pos83] = 1;
                            v1Speed = cast(v1.speed, Float);
                            out118 = __ctx.out;
                            if ((@:privateAccess out118.size) < (@:privateAccess out118.pos) + 4) {
                                (@:privateAccess out118.__expand(0));
                            }
                            if ((@:privateAccess out118.pos) & 3 == 0) {
                                (@:privateAccess out118.b).setF32((@:privateAccess out118.pos), v1Speed);
                            } else {
                                bytesAlignBuffer23 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer23.setF32(0, v1Speed);
                                ((@:privateAccess out118.b)).blit((@:privateAccess out118.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out118.pos += 4;
                        }
                    }
                    if (fbits1 & 4194304 != 0) {
                        if (v1.stayDuration == null) {
                            out119 = __ctx.out;
                            if ((@:privateAccess out119.pos) == (@:privateAccess out119.size)) {
                                (@:privateAccess out119.__expand(0));
                            }
                            b84 = (@:privateAccess out119.b);
                            pos84 = (@:privateAccess out119.pos);
                            @:privateAccess out119.pos = pos84 + 1;
                            b84[pos84] = 0;
                        } else {
                            out120 = __ctx.out;
                            if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                                (@:privateAccess out120.__expand(0));
                            }
                            b85 = (@:privateAccess out120.b);
                            pos85 = (@:privateAccess out120.pos);
                            @:privateAccess out120.pos = pos85 + 1;
                            b85[pos85] = 1;
                            v1StayDuration = cast(v1.stayDuration, Float);
                            out121 = __ctx.out;
                            if ((@:privateAccess out121.size) < (@:privateAccess out121.pos) + 4) {
                                (@:privateAccess out121.__expand(0));
                            }
                            if ((@:privateAccess out121.pos) & 3 == 0) {
                                (@:privateAccess out121.b).setF32((@:privateAccess out121.pos), v1StayDuration);
                            } else {
                                bytesAlignBuffer24 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer24.setF32(0, v1StayDuration);
                                ((@:privateAccess out121.b)).blit((@:privateAccess out121.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out121.pos += 4;
                        }
                    }
                    if (fbits1 & 8388608 != 0) {
                        if (v1.stunTime == null) {
                            out122 = __ctx.out;
                            if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                                (@:privateAccess out122.__expand(0));
                            }
                            b86 = (@:privateAccess out122.b);
                            pos86 = (@:privateAccess out122.pos);
                            @:privateAccess out122.pos = pos86 + 1;
                            b86[pos86] = 0;
                        } else {
                            out123 = __ctx.out;
                            if ((@:privateAccess out123.pos) == (@:privateAccess out123.size)) {
                                (@:privateAccess out123.__expand(0));
                            }
                            b87 = (@:privateAccess out123.b);
                            pos87 = (@:privateAccess out123.pos);
                            @:privateAccess out123.pos = pos87 + 1;
                            b87[pos87] = 1;
                            v1StunTime = cast(v1.stunTime, Float);
                            out124 = __ctx.out;
                            if ((@:privateAccess out124.size) < (@:privateAccess out124.pos) + 4) {
                                (@:privateAccess out124.__expand(0));
                            }
                            if ((@:privateAccess out124.pos) & 3 == 0) {
                                (@:privateAccess out124.b).setF32((@:privateAccess out124.pos), v1StunTime);
                            } else {
                                bytesAlignBuffer25 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer25.setF32(0, v1StunTime);
                                ((@:privateAccess out124.b)).blit((@:privateAccess out124.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out124.pos += 4;
                        }
                    }
                    if (fbits1 & 16777216 != 0) {
                        if (v1.tick == null) {
                            out125 = __ctx.out;
                            if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                                (@:privateAccess out125.__expand(0));
                            }
                            b88 = (@:privateAccess out125.b);
                            pos88 = (@:privateAccess out125.pos);
                            @:privateAccess out125.pos = pos88 + 1;
                            b88[pos88] = 0;
                        } else {
                            out126 = __ctx.out;
                            if ((@:privateAccess out126.pos) == (@:privateAccess out126.size)) {
                                (@:privateAccess out126.__expand(0));
                            }
                            b89 = (@:privateAccess out126.b);
                            pos89 = (@:privateAccess out126.pos);
                            @:privateAccess out126.pos = pos89 + 1;
                            b89[pos89] = 1;
                            v1Tick = cast(v1.tick, Float);
                            out127 = __ctx.out;
                            if ((@:privateAccess out127.size) < (@:privateAccess out127.pos) + 4) {
                                (@:privateAccess out127.__expand(0));
                            }
                            if ((@:privateAccess out127.pos) & 3 == 0) {
                                (@:privateAccess out127.b).setF32((@:privateAccess out127.pos), v1Tick);
                            } else {
                                bytesAlignBuffer26 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer26.setF32(0, v1Tick);
                                ((@:privateAccess out127.b)).blit((@:privateAccess out127.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out127.pos += 4;
                        }
                    }
                    if (fbits1 & 33554432 != 0) {
                        if (v1.triggerDelay == null) {
                            out128 = __ctx.out;
                            if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                                (@:privateAccess out128.__expand(0));
                            }
                            b90 = (@:privateAccess out128.b);
                            pos90 = (@:privateAccess out128.pos);
                            @:privateAccess out128.pos = pos90 + 1;
                            b90[pos90] = 0;
                        } else {
                            out129 = __ctx.out;
                            if ((@:privateAccess out129.pos) == (@:privateAccess out129.size)) {
                                (@:privateAccess out129.__expand(0));
                            }
                            b91 = (@:privateAccess out129.b);
                            pos91 = (@:privateAccess out129.pos);
                            @:privateAccess out129.pos = pos91 + 1;
                            b91[pos91] = 1;
                            v1TriggerDelay = cast(v1.triggerDelay, Float);
                            out130 = __ctx.out;
                            if ((@:privateAccess out130.size) < (@:privateAccess out130.pos) + 4) {
                                (@:privateAccess out130.__expand(0));
                            }
                            if ((@:privateAccess out130.pos) & 3 == 0) {
                                (@:privateAccess out130.b).setF32((@:privateAccess out130.pos), v1TriggerDelay);
                            } else {
                                bytesAlignBuffer27 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer27.setF32(0, v1TriggerDelay);
                                ((@:privateAccess out130.b)).blit((@:privateAccess out130.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out130.pos += 4;
                        }
                    }
                    if (fbits1 & 67108864 != 0) {
                        if (v1.triggerDelay2 == null) {
                            out131 = __ctx.out;
                            if ((@:privateAccess out131.pos) == (@:privateAccess out131.size)) {
                                (@:privateAccess out131.__expand(0));
                            }
                            b92 = (@:privateAccess out131.b);
                            pos92 = (@:privateAccess out131.pos);
                            @:privateAccess out131.pos = pos92 + 1;
                            b92[pos92] = 0;
                        } else {
                            out132 = __ctx.out;
                            if ((@:privateAccess out132.pos) == (@:privateAccess out132.size)) {
                                (@:privateAccess out132.__expand(0));
                            }
                            b93 = (@:privateAccess out132.b);
                            pos93 = (@:privateAccess out132.pos);
                            @:privateAccess out132.pos = pos93 + 1;
                            b93[pos93] = 1;
                            v1TriggerDelay2 = cast(v1.triggerDelay2, Float);
                            out133 = __ctx.out;
                            if ((@:privateAccess out133.size) < (@:privateAccess out133.pos) + 4) {
                                (@:privateAccess out133.__expand(0));
                            }
                            if ((@:privateAccess out133.pos) & 3 == 0) {
                                (@:privateAccess out133.b).setF32((@:privateAccess out133.pos), v1TriggerDelay2);
                            } else {
                                bytesAlignBuffer28 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer28.setF32(0, v1TriggerDelay2);
                                ((@:privateAccess out133.b)).blit((@:privateAccess out133.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out133.pos += 4;
                        }
                    }
                    if (fbits1 & 134217728 != 0) {
                        if (v1.triggerDistance == null) {
                            out134 = __ctx.out;
                            if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                                (@:privateAccess out134.__expand(0));
                            }
                            b94 = (@:privateAccess out134.b);
                            pos94 = (@:privateAccess out134.pos);
                            @:privateAccess out134.pos = pos94 + 1;
                            b94[pos94] = 0;
                        } else {
                            out135 = __ctx.out;
                            if ((@:privateAccess out135.pos) == (@:privateAccess out135.size)) {
                                (@:privateAccess out135.__expand(0));
                            }
                            b95 = (@:privateAccess out135.b);
                            pos95 = (@:privateAccess out135.pos);
                            @:privateAccess out135.pos = pos95 + 1;
                            b95[pos95] = 1;
                            v1TriggerDistance = cast(v1.triggerDistance, Float);
                            out136 = __ctx.out;
                            if ((@:privateAccess out136.size) < (@:privateAccess out136.pos) + 4) {
                                (@:privateAccess out136.__expand(0));
                            }
                            if ((@:privateAccess out136.pos) & 3 == 0) {
                                (@:privateAccess out136.b).setF32((@:privateAccess out136.pos), v1TriggerDistance);
                            } else {
                                bytesAlignBuffer29 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer29.setF32(0, v1TriggerDistance);
                                ((@:privateAccess out136.b)).blit((@:privateAccess out136.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out136.pos += 4;
                        }
                    }
                    if (fbits1 & 268435456 != 0) {
                        if (v1.width == null) {
                            out137 = __ctx.out;
                            if ((@:privateAccess out137.pos) == (@:privateAccess out137.size)) {
                                (@:privateAccess out137.__expand(0));
                            }
                            b96 = (@:privateAccess out137.b);
                            pos96 = (@:privateAccess out137.pos);
                            @:privateAccess out137.pos = pos96 + 1;
                            b96[pos96] = 0;
                        } else {
                            out138 = __ctx.out;
                            if ((@:privateAccess out138.pos) == (@:privateAccess out138.size)) {
                                (@:privateAccess out138.__expand(0));
                            }
                            b97 = (@:privateAccess out138.b);
                            pos97 = (@:privateAccess out138.pos);
                            @:privateAccess out138.pos = pos97 + 1;
                            b97[pos97] = 1;
                            v1Width = cast(v1.width, Float);
                            out139 = __ctx.out;
                            if ((@:privateAccess out139.size) < (@:privateAccess out139.pos) + 4) {
                                (@:privateAccess out139.__expand(0));
                            }
                            if ((@:privateAccess out139.pos) & 3 == 0) {
                                (@:privateAccess out139.b).setF32((@:privateAccess out139.pos), v1Width);
                            } else {
                                bytesAlignBuffer30 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer30.setF32(0, v1Width);
                                ((@:privateAccess out139.b)).blit((@:privateAccess out139.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out139.pos += 4;
                        }
                    }
                    if (fbits1 & 536870912 != 0) {
                        if (v1.x == null) {
                            out140 = __ctx.out;
                            if ((@:privateAccess out140.pos) == (@:privateAccess out140.size)) {
                                (@:privateAccess out140.__expand(0));
                            }
                            b98 = (@:privateAccess out140.b);
                            pos98 = (@:privateAccess out140.pos);
                            @:privateAccess out140.pos = pos98 + 1;
                            b98[pos98] = 0;
                        } else {
                            out141 = __ctx.out;
                            if ((@:privateAccess out141.pos) == (@:privateAccess out141.size)) {
                                (@:privateAccess out141.__expand(0));
                            }
                            b99 = (@:privateAccess out141.b);
                            pos99 = (@:privateAccess out141.pos);
                            @:privateAccess out141.pos = pos99 + 1;
                            b99[pos99] = 1;
                            v1X = cast(v1.x, Float);
                            out142 = __ctx.out;
                            if ((@:privateAccess out142.size) < (@:privateAccess out142.pos) + 4) {
                                (@:privateAccess out142.__expand(0));
                            }
                            if ((@:privateAccess out142.pos) & 3 == 0) {
                                (@:privateAccess out142.b).setF32((@:privateAccess out142.pos), v1X);
                            } else {
                                bytesAlignBuffer31 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer31.setF32(0, v1X);
                                ((@:privateAccess out142.b)).blit((@:privateAccess out142.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out142.pos += 4;
                        }
                    }
                    if (fbits1 & 1073741824 != 0) {
                        if (v1.y == null) {
                            out143 = __ctx.out;
                            if ((@:privateAccess out143.pos) == (@:privateAccess out143.size)) {
                                (@:privateAccess out143.__expand(0));
                            }
                            b100 = (@:privateAccess out143.b);
                            pos100 = (@:privateAccess out143.pos);
                            @:privateAccess out143.pos = pos100 + 1;
                            b100[pos100] = 0;
                        } else {
                            out144 = __ctx.out;
                            if ((@:privateAccess out144.pos) == (@:privateAccess out144.size)) {
                                (@:privateAccess out144.__expand(0));
                            }
                            b101 = (@:privateAccess out144.b);
                            pos101 = (@:privateAccess out144.pos);
                            @:privateAccess out144.pos = pos101 + 1;
                            b101[pos101] = 1;
                            v1Y = cast(v1.y, Float);
                            out145 = __ctx.out;
                            if ((@:privateAccess out145.size) < (@:privateAccess out145.pos) + 4) {
                                (@:privateAccess out145.__expand(0));
                            }
                            if ((@:privateAccess out145.pos) & 3 == 0) {
                                (@:privateAccess out145.b).setF32((@:privateAccess out145.pos), v1Y);
                            } else {
                                bytesAlignBuffer32 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer32.setF32(0, v1Y);
                                ((@:privateAccess out145.b)).blit((@:privateAccess out145.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out145.pos += 4;
                        }
                    }
                }
            }
            var vRadius: Float = v.radius;
            var out146: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out146.size) < (@:privateAccess out146.pos) + 4) {
                (@:privateAccess out146.__expand(0));
            }
            if ((@:privateAccess out146.pos) & 3 == 0) {
                (@:privateAccess out146.b).setF32((@:privateAccess out146.pos), vRadius);
            } else {
                bytesAlignBuffer33 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer33.setF32(0, vRadius);
                ((@:privateAccess out146.b)).blit((@:privateAccess out146.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out146.pos += 4;
            if (fbits & 256 != 0) {
                vSfxCharge = v.sfxCharge;
                if (vSfxCharge == null) {
                    out147 = __ctx.out;
                    if ((@:privateAccess out147.pos) == (@:privateAccess out147.size)) {
                        (@:privateAccess out147.__expand(0));
                    }
                    b102 = (@:privateAccess out147.b);
                    pos102 = (@:privateAccess out147.pos);
                    @:privateAccess out147.pos = pos102 + 1;
                    b102[pos102] = 0;
                } else {
                    ofString7 = haxe.io.Bytes.ofString(vSfxCharge, null);
                    var2332 = ofString7.length + 1;
                    if (var2332 >= 0 && var2332 < 128) {
                        out148 = __ctx.out;
                        if ((@:privateAccess out148.pos) == (@:privateAccess out148.size)) {
                            (@:privateAccess out148.__expand(0));
                        }
                        b103 = (@:privateAccess out148.b);
                        pos103 = (@:privateAccess out148.pos);
                        @:privateAccess out148.pos = pos103 + 1;
                        b103[pos103] = var2332;
                    } else {
                        out149 = __ctx.out;
                        if ((@:privateAccess out149.pos) == (@:privateAccess out149.size)) {
                            (@:privateAccess out149.__expand(0));
                        }
                        b104 = (@:privateAccess out149.b);
                        pos104 = (@:privateAccess out149.pos);
                        @:privateAccess out149.pos = pos104 + 1;
                        b104[pos104] = 128;
                        out150 = __ctx.out;
                        if ((@:privateAccess out150.size) < (@:privateAccess out150.pos) + 4) {
                            (@:privateAccess out150.__expand(0));
                        }
                        (@:privateAccess out150.b).setI32((@:privateAccess out150.pos), var2332);
                        @:privateAccess out150.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
                }
            }
            if (fbits & 512 != 0) {
                vSfxHit = v.sfxHit;
                if (vSfxHit == null) {
                    out151 = __ctx.out;
                    if ((@:privateAccess out151.pos) == (@:privateAccess out151.size)) {
                        (@:privateAccess out151.__expand(0));
                    }
                    b105 = (@:privateAccess out151.b);
                    pos105 = (@:privateAccess out151.pos);
                    @:privateAccess out151.pos = pos105 + 1;
                    b105[pos105] = 0;
                } else {
                    ofString8 = haxe.io.Bytes.ofString(vSfxHit, null);
                    var2384 = ofString8.length + 1;
                    if (var2384 >= 0 && var2384 < 128) {
                        out152 = __ctx.out;
                        if ((@:privateAccess out152.pos) == (@:privateAccess out152.size)) {
                            (@:privateAccess out152.__expand(0));
                        }
                        b106 = (@:privateAccess out152.b);
                        pos106 = (@:privateAccess out152.pos);
                        @:privateAccess out152.pos = pos106 + 1;
                        b106[pos106] = var2384;
                    } else {
                        out153 = __ctx.out;
                        if ((@:privateAccess out153.pos) == (@:privateAccess out153.size)) {
                            (@:privateAccess out153.__expand(0));
                        }
                        b107 = (@:privateAccess out153.b);
                        pos107 = (@:privateAccess out153.pos);
                        @:privateAccess out153.pos = pos107 + 1;
                        b107[pos107] = 128;
                        out154 = __ctx.out;
                        if ((@:privateAccess out154.size) < (@:privateAccess out154.pos) + 4) {
                            (@:privateAccess out154.__expand(0));
                        }
                        (@:privateAccess out154.b).setI32((@:privateAccess out154.pos), var2384);
                        @:privateAccess out154.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
                }
            }
            if (fbits & 1024 != 0) {
                vSfxRelease = v.sfxRelease;
                if (vSfxRelease == null) {
                    out155 = __ctx.out;
                    if ((@:privateAccess out155.pos) == (@:privateAccess out155.size)) {
                        (@:privateAccess out155.__expand(0));
                    }
                    b108 = (@:privateAccess out155.b);
                    pos108 = (@:privateAccess out155.pos);
                    @:privateAccess out155.pos = pos108 + 1;
                    b108[pos108] = 0;
                } else {
                    ofString9 = haxe.io.Bytes.ofString(vSfxRelease, null);
                    var2436 = ofString9.length + 1;
                    if (var2436 >= 0 && var2436 < 128) {
                        out156 = __ctx.out;
                        if ((@:privateAccess out156.pos) == (@:privateAccess out156.size)) {
                            (@:privateAccess out156.__expand(0));
                        }
                        b109 = (@:privateAccess out156.b);
                        pos109 = (@:privateAccess out156.pos);
                        @:privateAccess out156.pos = pos109 + 1;
                        b109[pos109] = var2436;
                    } else {
                        out157 = __ctx.out;
                        if ((@:privateAccess out157.pos) == (@:privateAccess out157.size)) {
                            (@:privateAccess out157.__expand(0));
                        }
                        b110 = (@:privateAccess out157.b);
                        pos110 = (@:privateAccess out157.pos);
                        @:privateAccess out157.pos = pos110 + 1;
                        b110[pos110] = 128;
                        out158 = __ctx.out;
                        if ((@:privateAccess out158.size) < (@:privateAccess out158.pos) + 4) {
                            (@:privateAccess out158.__expand(0));
                        }
                        (@:privateAccess out158.b).setI32((@:privateAccess out158.pos), var2436);
                        @:privateAccess out158.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
                }
            }
        }
        __ctx.addKnownRef(this.attach);
        __ctx.addKnownRef(this.wander);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("distance");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("angle");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("angSpeedFctr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("linked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.S_ZombieFly"));
        schema.fieldsNames.push("arcSkill");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(22);
        var7[0] = cast { name: "allowInAir", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[1] = cast { name: "allowSameSkillNearby", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[2] = cast { name: "breachResistance", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[3] = cast { name: "charge", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[4] = cast { name: "chargeAnim", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[5] = cast { name: "chargeAnimSpd", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var7[6] = cast { name: "coolDown", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[7] = cast { name: "disableAnnounceFx", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[8] = cast { name: "execAnim", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[9] = cast { name: "execAnimSpd", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var7[10] = cast { name: "fxId", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[11] = cast { name: "hitFrame", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[12] = cast { name: "id", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[13] = cast { name: "ignoreGlobalCD", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[14] = cast { name: "lockAiAfter", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[15] = cast { name: "manual", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[16] = cast { name: "power", opt: false, type: hxbit.PropTypeDesc.PDynamic };
        var var125: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var125.name = "props";
        var125.opt = false;
        var var11: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(31);
        var11[0] = cast { name: "ang", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[1] = cast { name: "bump", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[2] = cast { name: "canCancelOtherSkills", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var11[3] = cast { name: "canTriggerThroughWall", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var11[4] = cast { name: "chance", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[5] = cast { name: "count", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[6] = cast { name: "delay", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[7] = cast { name: "distance", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[8] = cast { name: "dps", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[9] = cast { name: "duration", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[10] = cast { name: "duration2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[11] = cast { name: "effectCD", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[12] = cast { name: "frict", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[13] = cast { name: "height", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[14] = cast { name: "life", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[15] = cast { name: "lock", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[16] = cast { name: "max", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[17] = cast { name: "mob", opt: false, type: hxbit.PropTypeDesc.PString };
        var11[18] = cast { name: "move", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[19] = cast { name: "power2", opt: false, type: hxbit.PropTypeDesc.PDynamic };
        var11[20] = cast { name: "range", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[21] = cast { name: "speed", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[22] = cast { name: "stayDuration", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[23] = cast { name: "stunTime", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[24] = cast { name: "tick", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[25] = cast { name: "triggerDelay", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[26] = cast { name: "triggerDelay2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[27] = cast { name: "triggerDistance", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[28] = cast { name: "width", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[29] = cast { name: "x", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[30] = cast { name: "y", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var125.type = hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var11));
        var7[17] = var125;
        var7[18] = cast { name: "radius", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[19] = cast { name: "sfxCharge", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[20] = cast { name: "sfxHit", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[21] = cast { name: "sfxRelease", opt: false, type: hxbit.PropTypeDesc.PString };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.fieldsNames.push("attach");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.FPoint"));
        schema.fieldsNames.push("wander");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.FPoint"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.S_ZombieFly.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var v0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var input5: haxe.io.Bytes;
        var inPos5: Int;
        var var136: Int;
        var var138: Int;
        var var33: String;
        var input6: haxe.io.Bytes;
        var inPos6: Int;
        var var156: Int;
        var float4: Float;
        var input8: haxe.io.Bytes;
        var inPos8: Int;
        var var182: Int;
        var var184: Int;
        var var194: String;
        var input9: haxe.io.Bytes;
        var inPos9: Int;
        var var206: Int;
        var float5: Float;
        var input10: haxe.io.Bytes;
        var inPos10: Int;
        var var222: Int;
        var var224: Int;
        var var234: String;
        var input12: haxe.io.Bytes;
        var inPos12: Int;
        var var257: Int;
        var var259: Int;
        var var267: String;
        var input15: haxe.io.Bytes;
        var inPos15: Int;
        var var299: Int;
        var var301: Int;
        var fbits1: Int;
        var y: Null<Float>;
        var x: Null<Float>;
        var width: Null<Float>;
        var triggerDistance: Null<Float>;
        var triggerDelay2: Null<Float>;
        var triggerDelay: Null<Float>;
        var tick: Null<Float>;
        var stunTime: Null<Float>;
        var stayDuration: Null<Float>;
        var speed: Null<Float>;
        var range: Null<Int>;
        var power2: Dynamic;
        var move: Null<Float>;
        var mob: String;
        var max: Null<Int>;
        var lock: Null<Float>;
        var life: Null<Float>;
        var height: Null<Float>;
        var frict: Null<Float>;
        var effectCD: Null<Float>;
        var duration2: Null<Float>;
        var duration: Null<Float>;
        var dps: Null<Int>;
        var distance: Null<Float>;
        var delay: Null<Float>;
        var count: Null<Int>;
        var chance: Null<Float>;
        var canTriggerThroughWall: Null<Bool>;
        var canCancelOtherSkills: Null<Bool>;
        var bump: Null<Float>;
        var ang: Null<Float>;
        var input16: haxe.io.Bytes;
        var inPos16: Int;
        var var315: Int;
        var float6: Float;
        var input17: haxe.io.Bytes;
        var inPos17: Int;
        var var330: Int;
        var float7: Float;
        var input18: haxe.io.Bytes;
        var inPos18: Int;
        var var347: Int;
        var get2: Int;
        var input19: haxe.io.Bytes;
        var inPos19: Int;
        var input20: haxe.io.Bytes;
        var inPos20: Int;
        var var363: Int;
        var get3: Int;
        var input21: haxe.io.Bytes;
        var inPos21: Int;
        var input22: haxe.io.Bytes;
        var inPos22: Int;
        var var381: Int;
        var float8: Float;
        var input23: haxe.io.Bytes;
        var inPos23: Int;
        var var398: Int;
        var get4: Int;
        var input24: haxe.io.Bytes;
        var inPos24: Int;
        var var404: Int;
        var var406: Int;
        var input25: haxe.io.Bytes;
        var inPos25: Int;
        var var419: Int;
        var float9: Float;
        var input26: haxe.io.Bytes;
        var inPos26: Int;
        var var436: Int;
        var float10: Float;
        var input27: haxe.io.Bytes;
        var inPos27: Int;
        var var453: Int;
        var get5: Int;
        var input28: haxe.io.Bytes;
        var inPos28: Int;
        var var460: Int;
        var var462: Int;
        var input29: haxe.io.Bytes;
        var inPos29: Int;
        var var476: Int;
        var float11: Float;
        var input30: haxe.io.Bytes;
        var inPos30: Int;
        var var493: Int;
        var float12: Float;
        var input31: haxe.io.Bytes;
        var inPos31: Int;
        var var510: Int;
        var float13: Float;
        var input32: haxe.io.Bytes;
        var inPos32: Int;
        var var527: Int;
        var float14: Float;
        var input33: haxe.io.Bytes;
        var inPos33: Int;
        var var544: Int;
        var float15: Float;
        var input34: haxe.io.Bytes;
        var inPos34: Int;
        var var561: Int;
        var float16: Float;
        var input35: haxe.io.Bytes;
        var inPos35: Int;
        var var578: Int;
        var float17: Float;
        var input36: haxe.io.Bytes;
        var inPos36: Int;
        var var595: Int;
        var get6: Int;
        var input37: haxe.io.Bytes;
        var inPos37: Int;
        var var602: Int;
        var var604: Int;
        var input38: haxe.io.Bytes;
        var inPos38: Int;
        var var618: Int;
        var var620: Int;
        var var35: String;
        var input39: haxe.io.Bytes;
        var inPos39: Int;
        var var640: Int;
        var float18: Float;
        var input40: haxe.io.Bytes;
        var inPos40: Int;
        var var660: Int;
        var get7: Int;
        var input41: haxe.io.Bytes;
        var inPos41: Int;
        var var667: Int;
        var var669: Int;
        var input42: haxe.io.Bytes;
        var inPos42: Int;
        var var683: Int;
        var float19: Float;
        var input43: haxe.io.Bytes;
        var inPos43: Int;
        var var700: Int;
        var float20: Float;
        var input44: haxe.io.Bytes;
        var inPos44: Int;
        var var717: Int;
        var float21: Float;
        var input45: haxe.io.Bytes;
        var inPos45: Int;
        var var734: Int;
        var float22: Float;
        var input46: haxe.io.Bytes;
        var inPos46: Int;
        var var751: Int;
        var float23: Float;
        var input47: haxe.io.Bytes;
        var inPos47: Int;
        var var768: Int;
        var float24: Float;
        var input48: haxe.io.Bytes;
        var inPos48: Int;
        var var785: Int;
        var float25: Float;
        var input49: haxe.io.Bytes;
        var inPos49: Int;
        var var802: Int;
        var float26: Float;
        var input50: haxe.io.Bytes;
        var inPos50: Int;
        var var819: Int;
        var float27: Float;
        var input51: haxe.io.Bytes;
        var inPos51: Int;
        var var836: Int;
        var float28: Float;
        var input52: haxe.io.Bytes;
        var inPos52: Int;
        var var859: Int;
        var var861: Int;
        var var871: String;
        var input53: haxe.io.Bytes;
        var inPos53: Int;
        var var883: Int;
        var var885: Int;
        var var895: String;
        var input54: haxe.io.Bytes;
        var inPos54: Int;
        var var907: Int;
        var var909: Int;
        var var919: String;
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.distance = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.angle = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.angSpeedFctr = float3;
        this.linked = (cast __ctx.getRef(en.mob.S_ZombieFly, en.mob.S_ZombieFly.__clid) : en.mob.S_ZombieFly);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var100: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var102: Int = input2.get(inPos2);
        if (var102 == 128) {
            var102 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var102;
        if (var102 == 0) {
            v0 = null;
        } else {
            fbits--;
            var sfxRelease: String = null;
            var sfxHit: String = null;
            var sfxCharge: String = null;
            var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = null;
            var power: Dynamic = null;
            var id: String = null;
            var fxId: String = null;
            var execAnimSpd: Null<Float> = null;
            var execAnim: String = null;
            var chargeAnimSpd: Null<Float> = null;
            var chargeAnim: String = null;
            var input3: haxe.io.Bytes = __ctx.input;
            var inPos3: Int = __ctx.inPos;
            __ctx.inPos = inPos3 + 1;
            var allowInAir: Bool = input3.get(inPos3) != 0;
            var input4: haxe.io.Bytes = __ctx.input;
            var inPos4: Int = __ctx.inPos;
            __ctx.inPos = inPos4 + 1;
            var allowSameSkillNearby: Bool = input4.get(inPos4) != 0;
            var breachResistance: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var charge: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            if (fbits & 1 != 0) {
                input5 = __ctx.input;
                inPos5 = __ctx.inPos;
                var136 = inPos5;
                __ctx.inPos = inPos5 + 1;
                var138 = input5.get(inPos5);
                if (var138 == 128) {
                    var138 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var138 == 0) {
                    var33 = null;
                } else {
                    var33 = __ctx.input.getString(__ctx.inPos, var138 - 1, null);
                    __ctx.inPos += var138 - 1;
                }
                chargeAnim = var33;
            }
            if (fbits & 2 != 0) {
                input6 = __ctx.input;
                inPos6 = __ctx.inPos;
                var156 = inPos6;
                __ctx.inPos = inPos6 + 1;
                if (input6.get(inPos6) == 0) {
                    chargeAnimSpd = null;
                } else {
                    float4 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    chargeAnimSpd = float4;
                }
            }
            var coolDown: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var input7: haxe.io.Bytes = __ctx.input;
            var inPos7: Int = __ctx.inPos;
            __ctx.inPos = inPos7 + 1;
            var disableAnnounceFx: Bool = input7.get(inPos7) != 0;
            if (fbits & 4 != 0) {
                input8 = __ctx.input;
                inPos8 = __ctx.inPos;
                var182 = inPos8;
                __ctx.inPos = inPos8 + 1;
                var184 = input8.get(inPos8);
                if (var184 == 128) {
                    var184 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var184 == 0) {
                    var194 = null;
                } else {
                    var194 = __ctx.input.getString(__ctx.inPos, var184 - 1, null);
                    __ctx.inPos += var184 - 1;
                }
                execAnim = var194;
            }
            if (fbits & 8 != 0) {
                input9 = __ctx.input;
                inPos9 = __ctx.inPos;
                var206 = inPos9;
                __ctx.inPos = inPos9 + 1;
                if (input9.get(inPos9) == 0) {
                    execAnimSpd = null;
                } else {
                    float5 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    execAnimSpd = float5;
                }
            }
            if (fbits & 16 != 0) {
                input10 = __ctx.input;
                inPos10 = __ctx.inPos;
                var222 = inPos10;
                __ctx.inPos = inPos10 + 1;
                var224 = input10.get(inPos10);
                if (var224 == 128) {
                    var224 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var224 == 0) {
                    var234 = null;
                } else {
                    var234 = __ctx.input.getString(__ctx.inPos, var224 - 1, null);
                    __ctx.inPos += var224 - 1;
                }
                fxId = var234;
            }
            var input11: haxe.io.Bytes = __ctx.input;
            var inPos11: Int = __ctx.inPos;
            var var243: Int = inPos11;
            __ctx.inPos = inPos11 + 1;
            var hitFrame: Int = input11.get(inPos11);
            if (hitFrame == 128) {
                hitFrame = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            if (fbits & 32 != 0) {
                input12 = __ctx.input;
                inPos12 = __ctx.inPos;
                var257 = inPos12;
                __ctx.inPos = inPos12 + 1;
                var259 = input12.get(inPos12);
                if (var259 == 128) {
                    var259 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var259 == 0) {
                    var267 = null;
                } else {
                    var267 = __ctx.input.getString(__ctx.inPos, var259 - 1, null);
                    __ctx.inPos += var259 - 1;
                }
                id = var267;
            }
            var input13: haxe.io.Bytes = __ctx.input;
            var inPos13: Int = __ctx.inPos;
            __ctx.inPos = inPos13 + 1;
            var ignoreGlobalCD: Bool = input13.get(inPos13) != 0;
            var lockAiAfter: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var input14: haxe.io.Bytes = __ctx.input;
            var inPos14: Int = __ctx.inPos;
            __ctx.inPos = inPos14 + 1;
            var manual: Bool = input14.get(inPos14) != 0;
            if (fbits & 64 != 0) {
                power = __ctx.getDynamic();
            }
            if (fbits & 128 != 0) {
                input15 = __ctx.input;
                inPos15 = __ctx.inPos;
                var299 = inPos15;
                __ctx.inPos = inPos15 + 1;
                var301 = input15.get(inPos15);
                if (var301 == 128) {
                    var301 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                fbits1 = var301;
                if (var301 == 0) {
                    props = null;
                } else {
                    fbits1--;
                    y = null;
                    x = null;
                    width = null;
                    triggerDistance = null;
                    triggerDelay2 = null;
                    triggerDelay = null;
                    tick = null;
                    stunTime = null;
                    stayDuration = null;
                    speed = null;
                    range = null;
                    power2 = null;
                    move = null;
                    mob = null;
                    max = null;
                    lock = null;
                    life = null;
                    height = null;
                    frict = null;
                    effectCD = null;
                    duration2 = null;
                    duration = null;
                    dps = null;
                    distance = null;
                    delay = null;
                    count = null;
                    chance = null;
                    canTriggerThroughWall = null;
                    canCancelOtherSkills = null;
                    bump = null;
                    ang = null;
                    if (fbits1 & 1 != 0) {
                        input16 = __ctx.input;
                        inPos16 = __ctx.inPos;
                        var315 = inPos16;
                        __ctx.inPos = inPos16 + 1;
                        if (input16.get(inPos16) == 0) {
                            ang = null;
                        } else {
                            float6 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            ang = float6;
                        }
                    }
                    if (fbits1 & 2 != 0) {
                        input17 = __ctx.input;
                        inPos17 = __ctx.inPos;
                        var330 = inPos17;
                        __ctx.inPos = inPos17 + 1;
                        if (input17.get(inPos17) == 0) {
                            bump = null;
                        } else {
                            float7 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            bump = float7;
                        }
                    }
                    if (fbits1 & 4 != 0) {
                        input18 = __ctx.input;
                        inPos18 = __ctx.inPos;
                        var347 = inPos18;
                        __ctx.inPos = inPos18 + 1;
                        get2 = input18.get(inPos18);
                        if (get2 == 0) {
                            canCancelOtherSkills = null;
                        } else {
                            input19 = __ctx.input;
                            inPos19 = __ctx.inPos;
                            __ctx.inPos = inPos19 + 1;
                            canCancelOtherSkills = input19.get(inPos19) != 0;
                        }
                    }
                    if (fbits1 & 8 != 0) {
                        input20 = __ctx.input;
                        inPos20 = __ctx.inPos;
                        var363 = inPos20;
                        __ctx.inPos = inPos20 + 1;
                        get3 = input20.get(inPos20);
                        if (get3 == 0) {
                            canTriggerThroughWall = null;
                        } else {
                            input21 = __ctx.input;
                            inPos21 = __ctx.inPos;
                            __ctx.inPos = inPos21 + 1;
                            canTriggerThroughWall = input21.get(inPos21) != 0;
                        }
                    }
                    if (fbits1 & 16 != 0) {
                        input22 = __ctx.input;
                        inPos22 = __ctx.inPos;
                        var381 = inPos22;
                        __ctx.inPos = inPos22 + 1;
                        if (input22.get(inPos22) == 0) {
                            chance = null;
                        } else {
                            float8 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            chance = float8;
                        }
                    }
                    if (fbits1 & 32 != 0) {
                        input23 = __ctx.input;
                        inPos23 = __ctx.inPos;
                        var398 = inPos23;
                        __ctx.inPos = inPos23 + 1;
                        get4 = input23.get(inPos23);
                        if (get4 == 0) {
                            count = null;
                        } else {
                            input24 = __ctx.input;
                            inPos24 = __ctx.inPos;
                            var404 = inPos24;
                            __ctx.inPos = inPos24 + 1;
                            var406 = input24.get(inPos24);
                            if (var406 == 128) {
                                var406 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            count = var406;
                        }
                    }
                    if (fbits1 & 64 != 0) {
                        input25 = __ctx.input;
                        inPos25 = __ctx.inPos;
                        var419 = inPos25;
                        __ctx.inPos = inPos25 + 1;
                        if (input25.get(inPos25) == 0) {
                            delay = null;
                        } else {
                            float9 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            delay = float9;
                        }
                    }
                    if (fbits1 & 128 != 0) {
                        input26 = __ctx.input;
                        inPos26 = __ctx.inPos;
                        var436 = inPos26;
                        __ctx.inPos = inPos26 + 1;
                        if (input26.get(inPos26) == 0) {
                            distance = null;
                        } else {
                            float10 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            distance = float10;
                        }
                    }
                    if (fbits1 & 256 != 0) {
                        input27 = __ctx.input;
                        inPos27 = __ctx.inPos;
                        var453 = inPos27;
                        __ctx.inPos = inPos27 + 1;
                        get5 = input27.get(inPos27);
                        if (get5 == 0) {
                            dps = null;
                        } else {
                            input28 = __ctx.input;
                            inPos28 = __ctx.inPos;
                            var460 = inPos28;
                            __ctx.inPos = inPos28 + 1;
                            var462 = input28.get(inPos28);
                            if (var462 == 128) {
                                var462 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            dps = var462;
                        }
                    }
                    if (fbits1 & 512 != 0) {
                        input29 = __ctx.input;
                        inPos29 = __ctx.inPos;
                        var476 = inPos29;
                        __ctx.inPos = inPos29 + 1;
                        if (input29.get(inPos29) == 0) {
                            duration = null;
                        } else {
                            float11 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            duration = float11;
                        }
                    }
                    if (fbits1 & 1024 != 0) {
                        input30 = __ctx.input;
                        inPos30 = __ctx.inPos;
                        var493 = inPos30;
                        __ctx.inPos = inPos30 + 1;
                        if (input30.get(inPos30) == 0) {
                            duration2 = null;
                        } else {
                            float12 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            duration2 = float12;
                        }
                    }
                    if (fbits1 & 2048 != 0) {
                        input31 = __ctx.input;
                        inPos31 = __ctx.inPos;
                        var510 = inPos31;
                        __ctx.inPos = inPos31 + 1;
                        if (input31.get(inPos31) == 0) {
                            effectCD = null;
                        } else {
                            float13 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            effectCD = float13;
                        }
                    }
                    if (fbits1 & 4096 != 0) {
                        input32 = __ctx.input;
                        inPos32 = __ctx.inPos;
                        var527 = inPos32;
                        __ctx.inPos = inPos32 + 1;
                        if (input32.get(inPos32) == 0) {
                            frict = null;
                        } else {
                            float14 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            frict = float14;
                        }
                    }
                    if (fbits1 & 8192 != 0) {
                        input33 = __ctx.input;
                        inPos33 = __ctx.inPos;
                        var544 = inPos33;
                        __ctx.inPos = inPos33 + 1;
                        if (input33.get(inPos33) == 0) {
                            height = null;
                        } else {
                            float15 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            height = float15;
                        }
                    }
                    if (fbits1 & 16384 != 0) {
                        input34 = __ctx.input;
                        inPos34 = __ctx.inPos;
                        var561 = inPos34;
                        __ctx.inPos = inPos34 + 1;
                        if (input34.get(inPos34) == 0) {
                            life = null;
                        } else {
                            float16 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            life = float16;
                        }
                    }
                    if (fbits1 & 32768 != 0) {
                        input35 = __ctx.input;
                        inPos35 = __ctx.inPos;
                        var578 = inPos35;
                        __ctx.inPos = inPos35 + 1;
                        if (input35.get(inPos35) == 0) {
                            lock = null;
                        } else {
                            float17 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            lock = float17;
                        }
                    }
                    if (fbits1 & 65536 != 0) {
                        input36 = __ctx.input;
                        inPos36 = __ctx.inPos;
                        var595 = inPos36;
                        __ctx.inPos = inPos36 + 1;
                        get6 = input36.get(inPos36);
                        if (get6 == 0) {
                            max = null;
                        } else {
                            input37 = __ctx.input;
                            inPos37 = __ctx.inPos;
                            var602 = inPos37;
                            __ctx.inPos = inPos37 + 1;
                            var604 = input37.get(inPos37);
                            if (var604 == 128) {
                                var604 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            max = var604;
                        }
                    }
                    if (fbits1 & 131072 != 0) {
                        input38 = __ctx.input;
                        inPos38 = __ctx.inPos;
                        var618 = inPos38;
                        __ctx.inPos = inPos38 + 1;
                        var620 = input38.get(inPos38);
                        if (var620 == 128) {
                            var620 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var620 == 0) {
                            var35 = null;
                        } else {
                            var35 = __ctx.input.getString(__ctx.inPos, var620 - 1, null);
                            __ctx.inPos += var620 - 1;
                        }
                        mob = var35;
                    }
                    if (fbits1 & 262144 != 0) {
                        input39 = __ctx.input;
                        inPos39 = __ctx.inPos;
                        var640 = inPos39;
                        __ctx.inPos = inPos39 + 1;
                        if (input39.get(inPos39) == 0) {
                            move = null;
                        } else {
                            float18 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            move = float18;
                        }
                    }
                    if (fbits1 & 524288 != 0) {
                        power2 = __ctx.getDynamic();
                    }
                    if (fbits1 & 1048576 != 0) {
                        input40 = __ctx.input;
                        inPos40 = __ctx.inPos;
                        var660 = inPos40;
                        __ctx.inPos = inPos40 + 1;
                        get7 = input40.get(inPos40);
                        if (get7 == 0) {
                            range = null;
                        } else {
                            input41 = __ctx.input;
                            inPos41 = __ctx.inPos;
                            var667 = inPos41;
                            __ctx.inPos = inPos41 + 1;
                            var669 = input41.get(inPos41);
                            if (var669 == 128) {
                                var669 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            range = var669;
                        }
                    }
                    if (fbits1 & 2097152 != 0) {
                        input42 = __ctx.input;
                        inPos42 = __ctx.inPos;
                        var683 = inPos42;
                        __ctx.inPos = inPos42 + 1;
                        if (input42.get(inPos42) == 0) {
                            speed = null;
                        } else {
                            float19 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            speed = float19;
                        }
                    }
                    if (fbits1 & 4194304 != 0) {
                        input43 = __ctx.input;
                        inPos43 = __ctx.inPos;
                        var700 = inPos43;
                        __ctx.inPos = inPos43 + 1;
                        if (input43.get(inPos43) == 0) {
                            stayDuration = null;
                        } else {
                            float20 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            stayDuration = float20;
                        }
                    }
                    if (fbits1 & 8388608 != 0) {
                        input44 = __ctx.input;
                        inPos44 = __ctx.inPos;
                        var717 = inPos44;
                        __ctx.inPos = inPos44 + 1;
                        if (input44.get(inPos44) == 0) {
                            stunTime = null;
                        } else {
                            float21 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            stunTime = float21;
                        }
                    }
                    if (fbits1 & 16777216 != 0) {
                        input45 = __ctx.input;
                        inPos45 = __ctx.inPos;
                        var734 = inPos45;
                        __ctx.inPos = inPos45 + 1;
                        if (input45.get(inPos45) == 0) {
                            tick = null;
                        } else {
                            float22 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            tick = float22;
                        }
                    }
                    if (fbits1 & 33554432 != 0) {
                        input46 = __ctx.input;
                        inPos46 = __ctx.inPos;
                        var751 = inPos46;
                        __ctx.inPos = inPos46 + 1;
                        if (input46.get(inPos46) == 0) {
                            triggerDelay = null;
                        } else {
                            float23 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDelay = float23;
                        }
                    }
                    if (fbits1 & 67108864 != 0) {
                        input47 = __ctx.input;
                        inPos47 = __ctx.inPos;
                        var768 = inPos47;
                        __ctx.inPos = inPos47 + 1;
                        if (input47.get(inPos47) == 0) {
                            triggerDelay2 = null;
                        } else {
                            float24 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDelay2 = float24;
                        }
                    }
                    if (fbits1 & 134217728 != 0) {
                        input48 = __ctx.input;
                        inPos48 = __ctx.inPos;
                        var785 = inPos48;
                        __ctx.inPos = inPos48 + 1;
                        if (input48.get(inPos48) == 0) {
                            triggerDistance = null;
                        } else {
                            float25 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDistance = float25;
                        }
                    }
                    if (fbits1 & 268435456 != 0) {
                        input49 = __ctx.input;
                        inPos49 = __ctx.inPos;
                        var802 = inPos49;
                        __ctx.inPos = inPos49 + 1;
                        if (input49.get(inPos49) == 0) {
                            width = null;
                        } else {
                            float26 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            width = float26;
                        }
                    }
                    if (fbits1 & 536870912 != 0) {
                        input50 = __ctx.input;
                        inPos50 = __ctx.inPos;
                        var819 = inPos50;
                        __ctx.inPos = inPos50 + 1;
                        if (input50.get(inPos50) == 0) {
                            x = null;
                        } else {
                            float27 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            x = float27;
                        }
                    }
                    if (fbits1 & 1073741824 != 0) {
                        input51 = __ctx.input;
                        inPos51 = __ctx.inPos;
                        var836 = inPos51;
                        __ctx.inPos = inPos51 + 1;
                        if (input51.get(inPos51) == 0) {
                            y = null;
                        } else {
                            float28 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            y = float28;
                        }
                    }
                    props = { ang: ang, bump: bump, canCancelOtherSkills: canCancelOtherSkills, canTriggerThroughWall: canTriggerThroughWall, chance: chance, count: count, delay: delay, distance: distance, dps: dps, duration: duration, duration2: duration2, effectCD: effectCD, frict: frict, height: height, life: life, lock: lock, max: max, mob: mob, move: move, power2: power2, range: range, speed: speed, stayDuration: stayDuration, stunTime: stunTime, tick: tick, triggerDelay: triggerDelay, triggerDelay2: triggerDelay2, triggerDistance: triggerDistance, width: width, x: x, y: y };
                }
            }
            var radius: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            if (fbits & 256 != 0) {
                input52 = __ctx.input;
                inPos52 = __ctx.inPos;
                var859 = inPos52;
                __ctx.inPos = inPos52 + 1;
                var861 = input52.get(inPos52);
                if (var861 == 128) {
                    var861 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var861 == 0) {
                    var871 = null;
                } else {
                    var871 = __ctx.input.getString(__ctx.inPos, var861 - 1, null);
                    __ctx.inPos += var861 - 1;
                }
                sfxCharge = var871;
            }
            if (fbits & 512 != 0) {
                input53 = __ctx.input;
                inPos53 = __ctx.inPos;
                var883 = inPos53;
                __ctx.inPos = inPos53 + 1;
                var885 = input53.get(inPos53);
                if (var885 == 128) {
                    var885 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var885 == 0) {
                    var895 = null;
                } else {
                    var895 = __ctx.input.getString(__ctx.inPos, var885 - 1, null);
                    __ctx.inPos += var885 - 1;
                }
                sfxHit = var895;
            }
            if (fbits & 1024 != 0) {
                input54 = __ctx.input;
                inPos54 = __ctx.inPos;
                var907 = inPos54;
                __ctx.inPos = inPos54 + 1;
                var909 = input54.get(inPos54);
                if (var909 == 128) {
                    var909 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var909 == 0) {
                    var919 = null;
                } else {
                    var919 = __ctx.input.getString(__ctx.inPos, var909 - 1, null);
                    __ctx.inPos += var909 - 1;
                }
                sfxRelease = var919;
            }
            v0 = { allowInAir: allowInAir, allowSameSkillNearby: allowSameSkillNearby, breachResistance: breachResistance, charge: charge, chargeAnim: chargeAnim, chargeAnimSpd: chargeAnimSpd, coolDown: coolDown, disableAnnounceFx: disableAnnounceFx, execAnim: execAnim, execAnimSpd: execAnimSpd, fxId: fxId, hitFrame: hitFrame, id: id, ignoreGlobalCD: ignoreGlobalCD, lockAiAfter: lockAiAfter, manual: manual, power: power, props: props, radius: radius, sfxCharge: sfxCharge, sfxHit: sfxHit, sfxRelease: sfxRelease };
        }
        this.arcSkill = v0;
        this.attach = (cast __ctx.getRef(tool.FPoint, tool.FPoint.__clid) : tool.FPoint);
        this.wander = (cast __ctx.getRef(tool.FPoint, tool.FPoint.__clid) : tool.FPoint);
    }

    public static function __anon_28608(atk: __ClosureCtx_13886): Void {
        (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; })._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", ((switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).xr) * 24.0 + (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).dir * 25, ((switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).hei * 0.5, (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).dir, 0.35, null, null);
        var anim: AnimManager = (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).spr.get_anim();
        anim.play("atk", null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 9.0;
        }
        (switch (atk) { case __ClosureCtx_13886.Ctx(__param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }
}
