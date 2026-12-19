// This file has been completely decompiled.
package en.mob;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;

class Skull extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Skull {
        var e: en.mob.Skull = new en.mob.Skull(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [46437, 32068, 38538];
    public var wallSkill: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var ceilY: Float;
    public var groundY: Float;
    public var floatLineY: Float;
    public var moveDir: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.groundY = -1.0;
        this.ceilY = -1.0;
        super(lvl, x, y, "Skull", dmgTier, lifeTier);
        this.floatLineY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this.radius = 16.799999999999997;
        this.hei = 0.0;
        super.disableAllPhysics(true);
        super.disableRepellingForS(99999.0, true);
        this.frict = 0.87;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(127926272, 1.3 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(130023424, this.cd.baseFps, false);
        var cd4: tool.Cooldown = this.cd;
        var cd5: tool.Cooldown = this.cd;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        cd4._setF(132120576, cast(this._infos.props.duration, Float) * cd5.baseFps, false);
        var cd6: tool.Cooldown = this.cd;
        cd6._setF(134217728, cast(super.getOldSkillInfos("wall").props.triggerDelay, Float) * this.cd.baseFps, false);
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Skull);

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "skullIdle", 0.5, 0.5, Const.DP_FOREGROUND, true, null, null);
        this.spr.get_anim().registerStateAnim("skullIdle", 0, null, null);
        super.set_easeSpritePos(true);
    }

    public override function init(): Void {
        super.init();
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        var e: Event = audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_deathmage_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.wallSkill = super.getOldSkillInfos("wall");
    }

    public override function inDetectArea(e: Entity): Bool {
        return false;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.dmgType == DamageType.Physical) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(2143289344, 0.12 * this.cd.baseFps, false);
        }
        if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
            var r: Float = super.getDiminishingFactor(56, 1, 4, null);
            super.lockAiS(this.wallSkill.lockAiAfter * r);
            if (r > 0.0) {
                super.cancelVelocities();
            }
            var dirSourceToTarget2: Int = a.dirSourceToTarget();
            var var56: Float = Math.random() * 0.1;
            super.bump(dirSourceToTarget2 * (0.1 + var56), 0.05 + Math.random() * 0.03, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var56: Float = spr2.x + Math.cos(pr.Game.ME.ftime * 0.052 + this.__uid) * 2.0;
        spr2.posChanged = true;
        spr2.x = var56;
        var spr3: HSprite = this.spr;
        var var70: Float = spr3.y + Math.sin(pr.Game.ME.ftime * 0.03 + this.__uid) * 3.0;
        spr3.posChanged = true;
        spr3.y = var70;
        if (!this.cd.fastCheck.exists(2145386496)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(2145386496, (0.4 + Math.random() * 1.1) * this.cd.baseFps, false);
            var play2: AnimManager = this.spr.get_anim().play("skullBite", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = 0.4;
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var118: Float = 0.06 * this.cd.baseFps;
        var var26: Bool;
        if (cd3.fastCheck.exists(377487360)) {
            var26 = true;
        } else {
            cd3._setF(377487360, var118, false);
            var26 = false;
        }
        if (!var26 && !ui.Console.ME.flags.exists("test")) {
            this._level.fx.skullTail(this, (this.sprScaleX + this.sprScaleY) * 0.5);
        }
        if (!this.cd._hasSetF(-2147483648, 0.03 * this.cd.baseFps, false)) {
            var c1: Int = (this.cd.fastCheck.exists(2143289344) ? 782331 : 16757504);
            var c2: Int = (this.cd.fastCheck.exists(2143289344) ? 1597137 : 14956121);
            if (this.groundY >= 0.0) {
                this._level.fx.lightningWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0, this.groundY, this.dx * 24.0, 0.0, c1, c2, null, null);
                var fx2: Fx;
                fx2 = this._level.fx;
                var var223: Float;
                var223 = this.cx + this.xr;
                var groundY2: Float;
                groundY2 = this.groundY;
                var var43: LevelMap;
                if (this._level == null) {
                    var43 = null;
                } else {
                    var43 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var40: Int;
                var40 = Std.int(this.groundY / 24.0);
                fx2.lightningWallBase(var223 * 24.0, groundY2, c1, c2, cx2 < 0 || cx2 >= var43.wid || var40 < 0 || var40 >= var43.hei || var43.collisions[cx2 + var40 * var43.wid] & 1 != 0);
            }
            if (this.ceilY >= 0.0) {
                this._level.fx.lightningWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0, this.ceilY, this.dx * 24.0, 0.0, c1, c2, null, null);
                var fx3: Fx;
                fx3 = this._level.fx;
                var var284: Float;
                var284 = this.cx + this.xr;
                var ceilY2: Float;
                ceilY2 = this.ceilY;
                var var289: LevelMap;
                if (this._level == null) {
                    var289 = null;
                } else {
                    var289 = this._level.map;
                }
                var cx3: Int;
                cx3 = this.cx;
                var var297: Int;
                var297 = Std.int((this.ceilY - 1.0) / 24.0);
                fx3.lightningWallBase(var284 * 24.0, ceilY2, c1, c2, cx3 < 0 || cx3 >= var289.wid || var297 < 0 || var297 >= var289.hei || var289.collisions[cx3 + var297 * var289.wid] & 1 != 0);
            }
        }
        if (this.cd.fastCheck.exists(134217728)) {
            this._level.fx.chargeCircleToDot((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 36.0, 1.0 - this.cd._getRatio(134217728), 15620369, null);
        }
    }

    public function wallHit(e: Entity): Void {
        if (!e.cd._hasSetF(-2145386496, this.wallSkill.coolDown * e.cd.baseFps, false)) {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.wallSkill.power, null);
            a.addTag(9);
            tool.atk.AttackUtils.hit(a, e);
        }
        if (!Std.is(e, en.Hero) || !this._level.game.hasCinematic()) {
            e.bump(cast(this.wallSkill.props.bump, Float) * this.dir, 0.0, null);
            e.setAffectS(8, cast(this.wallSkill.props.stunTime, Float));
        }
    }

    public override function behaviourAi(): Void {
    }

    public override function fixedUpdate(): Void {
        var var52: Int = (this.moveDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var52) {
            this.onDirChange(var52);
        }
        this.dir = var52;
        super.fixedUpdate();
        if (!super.aiLocked() && !super.moveBlocked()) {
            var dx2: Float = this.dx;
            var dir2: Int = this.dir;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var propsMaxSpeed: Null<Float> = this._infos.props.maxSpeed;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var propsMaxSpeed2: Null<Float> = this._infos.props.maxSpeed;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var var81: Float = cast(propsMaxSpeed, Float) - (cast(propsMaxSpeed2, Float) - cast(this._infos.props.minSpeed, Float)) * this.cd._getRatio(127926272);
            this.dx = dx2 + dir2 * var81 * super.getMoveSpeedMul();
            var s: Float = 0.04 * super.getMoveSpeedMul();
            if (this.floatLineY + 5.0 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                this.dy -= s;
            } else {
                if ((this.cy + this.yr) * 24.0 - this.hei * 0.5 < this.floatLineY - 5.0) {
                    this.dy += s;
                }
            }
        }
        var var24: LevelMap;
        if (this._level == null) {
            var24 = null;
        } else {
            var24 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (cx2 < 0 || cx2 >= var24.wid || cy2 < 0 || cy2 >= var24.hei || var24.collisions[cx2 + cy2 * var24.wid] & 1 != 0) {
            this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 16757504, 15812366);
            super.destroy();
        }
        this.groundY = this.ceilY = -1.0;
        if (!this.cd.fastCheck.exists(134217728)) {
            var var27: LevelMap;
            if (this._level == null) {
                var27 = null;
            } else {
                var27 = this._level.map;
            }
            var cx3: Int = this.cx;
            var cy3: Int = this.cy;
            if (!(cx3 < 0 || cx3 >= var27.wid || cy3 < 0 || cy3 >= var27.hei || var27.collisions[cx3 + cy3 * var27.wid] & 1 != 0)) {
                var distToCeilCase2: Float;
                distToCeilCase2 = super.distToCeilCase(null);
                if (cast(this.wallSkill.props.distance, Float) >= distToCeilCase2) {
                    var var36: LevelMap;
                    if (this._level == null) {
                        var36 = null;
                    } else {
                        var36 = this._level.map;
                    }
                    this.ceilY = var36.getCeilY(this.cx, this.cy, null, null) * 24;
                } else {
                    this.ceilY = (this.cy + this.yr) * 24.0 - cast(this.wallSkill.props.distance, Float) * 24.0;
                }
            } else {
                this.ceilY = (this.cy + this.yr) * 24.0 - cast(this.wallSkill.props.distance, Float) * 24.0;
            }
            var var201: LevelMap;
            if (this._level == null) {
                var201 = null;
            } else {
                var201 = this._level.map;
            }
            var cx4: Int = this.cx;
            var cy4: Int = this.cy;
            if (!(cx4 < 0 || cx4 >= var201.wid || cy4 < 0 || cy4 >= var201.hei || var201.collisions[cx4 + cy4 * var201.wid] & 1 != 0)) {
                var distToGroundCase2: Float;
                distToGroundCase2 = super.distToGroundCase();
                if (cast(this.wallSkill.props.distance, Float) >= distToGroundCase2) {
                    var var43: LevelMap;
                    if (this._level == null) {
                        var43 = null;
                    } else {
                        var43 = this._level.map;
                    }
                    this.groundY = (var43.getGroundY(this.cx, this.cy) + 1) * 24;
                } else {
                    this.groundY = (this.cy + this.yr) * 24.0 + cast(this.wallSkill.props.distance, Float) * 24.0;
                }
            } else {
                this.groundY = (this.cy + this.yr) * 24.0 + cast(this.wallSkill.props.distance, Float) * 24.0;
            }
        }
        var var273: Bool;
        if (!this.cd.fastCheck.exists(134217728)) {
            var var253: LevelMap;
            if (this._level == null) {
                var253 = null;
            } else {
                var253 = this._level.map;
            }
            var cx5: Int = this.cx;
            var cy5: Int = this.cy;
            var273 = !(cx5 < 0 || cx5 >= var253.wid || cy5 < 0 || cy5 >= var253.hei || var253.collisions[cx5 + cy5 * var253.wid] & 1 != 0);
        } else {
            var273 = false;
        }
        if (var273) {
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var274: tool.Team;
                var274 = this._team;
                e = var274.opponentsIterator.reset(var274);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                if (e1.cx != this.cx) {
                    continue;
                }
                if (e1.affects[3].length > 0) {
                    continue;
                }
                if (this.ceilY >= 0.0 && (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= this.ceilY && (this.cy + this.yr) * 24.0 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) {
                    this.wallHit(e1);
                }
                if (this.groundY >= 0.0 && (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= super.get_headY() && this.groundY >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) {
                    this.wallHit(e1);
                }
            }
        }
        if (!this.cd.fastCheck.exists(132120576)) {
            this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 16757504, 15812366);
            super.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Skull.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Skull.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.ceilY = -1.0;
        this.groundY = -1.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
