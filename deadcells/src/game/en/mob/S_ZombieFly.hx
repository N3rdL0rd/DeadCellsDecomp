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
    @:s public var distance: Float;
    @:s public var angle: Float;
    @:s public var angSpeedFctr: Float;
    @:s public var linked: en.mob.S_ZombieFly;
    @:s public var arcSkill: CdbRow<Rows.MobSkillRow2>;
    @:s public var attach: tool.FPoint;
    @:s public var wander: tool.FPoint;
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

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.S_ZombieFly {
        var e: en.mob.S_ZombieFly = new en.mob.S_ZombieFly(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    @:generated public static function preloadGfx(): SpriteLib {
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
        this.spr.get_anim().registerStateAnim("fly", 0, 0.5, null);
        this.sprScaleX = this.sprScaleY = 0.7 + Math.random() * 0.10000000000000009;
        super.colorize(11577190, 0.7);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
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
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 + this.dir * 25, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.35, null, null);
            var anim: AnimManager = this.spr.get_anim();
            anim.play("atk", null, null).loop(null);
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].playDuration = 9.0;
            }
            atk.playReleaseSfx(null, null);
        };
        atk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("flee");
        this.flee = new OldSkill(inf1.id, this, this.onFlee);
        this.flee.setTimers(inf1.charge, inf1.coolDown, null);
        this.arcSkill = super.getOldSkillInfos("arc");
    }

    public override function reduceThreat(source: Entity, loss: Float): Void {
        loss *= 0.2;
        super.reduceThreat(source, loss);
    }

    public function onFlee(r: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        cd2._setF(559939584, (1.2 + Math.random() * 1.0000000000000002) * cd3.baseFps, false);
        super.cancelVelocities();
        var aTarget2: Entity = this.aTarget;
        var var42: Float = if (aTarget2 == null) 0.0 else Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget2.cx + aTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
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
        if (this.parent == null || this.parent.life <= 0) {
            if (super.hasSkillCharging()) {
                this.dx *= 0.3;
                this.dy *= 0.3;
                return;
            }
            if (this.aTarget != null) {
                if (!this.cd.fastCheck.exists(559939584) && super.lookAtDelayed(this.aTarget)) {
                    if (!this.cd.fastCheck.exists(650117120)) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        cd2._setF(650117120, (2.0 + Math.random()) * cd2.baseFps, false);
                        this.side = Std.random(2) * 2 - 1;
                    }
                    super.get_mvFly().speed = super.getMoveSpeedMul();
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var aTarget2: Entity;
                    aTarget2 = this.aTarget;
                    this.move.gotoPixel((aTarget4.cx + aTarget4.xr) * 24.0 + this.side * 25, (aTarget2.cy + aTarget2.yr) * 24.0 - (20.0 + Math.random() * 10.0));
                }
                if (this.cd.fastCheck.exists(559939584)) {
                    var aTarget5: Entity;
                    aTarget5 = this.aTarget;
                    var a: Float = 3.14 + (aTarget5 == null ? 0.0 : Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0)) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                    var d: Float = (4.0 + Math.random() * 3.0) * 24.0;
                    super.get_mvFly().speed = 0.7 * super.getMoveSpeedMul();
                    var move2: tool.AutoMove;
                    move2 = this.move;
                    var aTarget6: Entity;
                    aTarget6 = this.aTarget;
                    var var171: Float;
                    var171 = (aTarget6.cx + aTarget6.xr) * 24.0 + Math.cos(a) * d;
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    move2.gotoPixel(var171, (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 + Math.sin(a) * d);
                }
            } else {
                if (this.attach == null) {
                    this.attach = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    cd3._unsetK(645922816);
                }
                if (!this.cd.fastCheck.exists(645922816)) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4._setF(645922816, (1.5 + Math.random() * 1.5) * cd4.baseFps, false);
                    var a: Float = Math.random() * 6.28;
                    var d: Float = 2.0 + Math.random() * 18.0;
                    var wander2: tool.FPoint;
                    wander2 = this.wander;
                    var var259: Float;
                    var259 = this.attach.x + Math.cos(a) * d;
                    var var264: Float;
                    var264 = this.attach.y + Math.sin(a) * d;
                    wander2.x = var259;
                    wander2.y = var264;
                    super.setDirDelayed(this.wander.x > (this.cx + this.xr) * 24.0 ? 1 : -1);
                }
                super.get_mvFly().speed = 0.3 * super.getMoveSpeedMul();
                this.move.gotoPixel(this.wander.x, this.wander.y);
                this.dx += Math.random() * 0.02 * (Std.random(2) * 2 - 1);
                this.dy += Math.random() * 0.02 * (Std.random(2) * 2 - 1);
            }
        } else {
            var move3: tool.AutoMove;
            move3 = this.move;
            var parent2: Entity;
            parent2 = this.parent;
            var var324: Float;
            var324 = (parent2.cx + parent2.xr) * 24.0 + this.distance * Math.cos(this.angle);
            var parent3: Entity;
            parent3 = this.parent;
            move3.gotoPixel(var324, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5 + this.distance * Math.sin(this.angle));
            var var346: Int = (this.parent.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var346) {
                this.onDirChange(var346);
            }
            @:bypassAccessor this.dir = var346;
            if (!this.cd.fastCheck.exists(-2069889024)) {
                this.angle -= 3.14 * this.angSpeedFctr;
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flyRadius: Int = 24;
        var d: Float;
        for (e1001 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 53100) : Array<en.mob.S_ZombieFly>)) {
            var var21: Bool;
            if (e1001 != this && !e1001.destroyed) {
                var var14: Float;
                if (e1001 == null) {
                    var14 = 99999.0;
                } else {
                    var var60: Float;
                    var60 = this.cx + this.xr - (e1001.cx + e1001.xr);
                    var var73: Float;
                    var73 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1001.cy + e1001.yr - 0.020833333333333333332 * e1001.hei);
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
                    var var84: Float;
                    var84 = (this.cx + this.xr) * 24.0;
                    var var94: Float;
                    var94 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var100: Float;
                    var100 = (e1001.cx + e1001.xr) * 24.0;
                    var var110: Float;
                    var110 = (e1001.cy + e1001.yr) * 24.0 - e1001.hei * 0.5;
                    d = (var84 - var100) * (var84 - var100) + (var94 - var110) * (var94 - var110);
                }
                var r: Int;
                r = flyRadius * 2;
                if (r * r >= d) {
                    var a: Float;
                    a = Math.atan2((e1001.cy + e1001.yr) * 24.0 - e1001.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e1001.cx + e1001.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                    var base: Float;
                    base = 0.04 * (r - Math.sqrt(d)) / 24.0;
                    this.dx -= Math.cos(a) * base * 0.5;
                    e1001.dx += Math.cos(a) * base * 0.5;
                }
            }
        }
        var var176: Bool;
        if (this.linked != null) {
            var linked5: en.mob.S_ZombieFly = this.linked;
            var176 = linked5.life > 0 && !linked5.destroyed;
        } else {
            var176 = false;
        }
        var var180: Bool;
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
        var dirCompare: Int = (((parent6.cx + parent6.xr) * 24.0 - (this.cx + this.xr) * 24.0) * ((linked6.cy + linked6.yr) * 24.0 - linked6.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) - ((parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) * ((linked6.cx + linked6.xr) * 24.0 - (this.cx + this.xr) * 24.0) >= 0.0 ? 1 : -1);
        var e: tool.Team.TeamIterator;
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
            var var322: Float;
            if (var315 == 0.0) {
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
                var dir: Int = (((e1.cx + e1.xr) * 24.0 - (this.cx + this.xr) * 24.0) * ((linked4.cy + linked4.yr) * 24.0 - linked4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) - ((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) * ((linked4.cx + linked4.xr) * 24.0 - (this.cx + this.xr) * 24.0) >= 0.0 ? 1 : -1);
                var var418: Int = (dir == dirCompare ? 1 : -1);
                dir = var418;
                if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this) && tool.atk.AttackUtils.createFromMobAndHit(this, this.arcSkill.power, null, e1).isSuccess()) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._unsetK(480247808);
                    e1.cancelVelocities();
                    var parent3: Entity;
                    parent3 = this.parent;
                    var parent4: Entity;
                    parent4 = this.parent;
                    var ang: Float;
                    ang = Math.atan2((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - ((parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5), (e1.cx + e1.xr) * 24.0 - (parent4.cx + parent4.xr) * 24.0);
                    var var474: Float;
                    var474 = Math.cos(ang) * dir * cast(this.arcSkill.props.bump, Float);
                    var var482: Float;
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
        if (e == null) {
            var3 = 99999.0;
        } else {
            var var62: Float;
            if (e == null) {
                var62 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var var68: Float;
                var68 = this.cx + this.xr - (e.cx + e.xr);
                var var81: Float;
                var81 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                var62 = var68 * var68 + var81 * var81;
            }
            var3 = Math.sqrt(var62);
        }
        var var20: Bool;
        if (var3 < (cast 15) * 0.6) {
            var var12: Bool = false;
            var var13: Null<Int> = null;
            var var2: Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var var17: LevelMap;
                if (this._level == null) {
                    var17 = null;
                } else {
                    var17 = this._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var20 = var17.hasColl(eCx, eCy);
            } else {
                var20 = false;
            }
        if (var20) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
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
            var var163: LevelMap;
            if ((this : Entity)._level == null) {
                var163 = null;
            } else {
                var163 = (this : Entity)._level.map;
            }
            var var23: LevelMap;
            var var38: Bool;
            if (!(var125 >= 0 && var125 < var163.wid && var138 >= 0 && var138 < var163.hei) || var163.hasColl(var125, var138) && var163.collisions[var125 + var138 * var163.wid] & 4 == 0) {
                if (var12) {
                    if ((this : Entity)._level == null) {
                        var23 = null;
                    } else {
                        var23 = (this : Entity)._level.map;
                    }
                    if (var125 >= 0 && var125 < var23.wid && var138 >= 0 && var138 < var23.hei) {
                        if (var23.collisions[var125 + var138 * var23.wid] & 8 != 0) {
                            if (var23.hasColl(var125, var138 + 1)) {
                                var rtIndex = var138 - 1;
                                var38 = var125 >= 0 && var125 < var23.wid && rtIndex >= 0 && rtIndex < var23.hei && var23.collisions[var125 + (rtIndex) * var23.wid] & 512 != 0;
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
            var var41: Bool;
            if (!var38) {
                var var249: LevelMap;
                if ((this : Entity)._level == null) {
                    var249 = null;
                } else {
                    var249 = (this : Entity)._level.map;
                }
                var var251: Int;
                var251 = cast(var13, Int);
                var var254: Int;
                var254 = var125 + var138 * var249.wid;
                if (var254 >= var249.fastSpots.length) {
                    var41 = false;
                } else {
                    var var42: SpotFlags;
                    var42 = var249.fastSpots[var254];
                    if (var42 != null && (var251 > 31 ? var42.high : var42.low) & 1 << var251 != 0) { var41 = true; } else { var41 = false; }
                }
            } else {
                var41 = true;
            }
            var var375: Bool;
            if (var41) {
                var var265: LevelMap;
                if ((this : Entity)._level == null) {
                    var265 = null;
                } else {
                    var265 = (this : Entity)._level.map;
                }
                var var36: LevelMap;
                var var44: Bool;
                if (!(var147 >= 0 && var147 < var265.wid && var160 >= 0 && var160 < var265.hei) || var265.hasColl(var147, var160) && var265.collisions[var147 + var160 * var265.wid] & 4 == 0) {
                    if (var12) {
                        if ((this : Entity)._level == null) {
                            var36 = null;
                        } else {
                            var36 = (this : Entity)._level.map;
                        }
                        if (var147 >= 0 && var147 < var36.wid && var160 >= 0 && var160 < var36.hei) {
                            if (var36.collisions[var147 + var160 * var36.wid] & 8 != 0) {
                                if (var36.hasColl(var147, var160 + 1)) {
                                    var rtIndex = var160 - 1;
                                    var44 = var147 >= 0 && var147 < var36.wid && rtIndex >= 0 && rtIndex < var36.hei && var36.collisions[var147 + (rtIndex) * var36.wid] & 512 != 0;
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
                var var45: Bool;
                if (!var44) {
                    var var356: LevelMap;
                    if ((this : Entity)._level == null) {
                        var356 = null;
                    } else {
                        var356 = (this : Entity)._level.map;
                    }
                    var var358: Int;
                    var358 = cast(var13, Int);
                    var var361: Int;
                    var361 = var147 + var160 * var356.wid;
                    if (var361 >= var356.fastSpots.length) {
                        var45 = false;
                    } else {
                        var var366: SpotFlags;
                        var366 = var356.fastSpots[var361];
                        if (var366 != null && (var358 > 31 ? var366.high : var366.low) & 1 << var358 != 0) { var45 = true; } else { var45 = false; }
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
            if (var384) {
                var161 = var138;
                var30 = var125;
                var31 = var160;
                var32 = var147;
            }
            if (var31 < var161) {
                var var385: Int;
                var385 = var161;
                var161 = var31;
                var31 = var385;
                var var386: Int;
                var386 = var30;
                var30 = var32;
                var32 = var386;
            }
            var var387: Int = var31 - var161;
            var var388: Int = var32 - var30;
            var var390T: Int = (var388 < 0 ? -var388 : var388);
            var var390: Int = Math.floor(var390T);
            var var394: Int = Math.floor(var387 / 2.0);
            var var49: Int = var30;
            var var50: Int = (var30 < var32 ? 1 : -1);
            var var395: Bool = true;
            if (var384) {
                var var52: Int;
                for (var396 in var161...(var31 + 1)) {
                    var var398: LevelMap;
                    if (var2._level == null) {
                        var398 = null;
                    } else {
                        var398 = var2._level.map;
                    }
                    var var431: LevelMap;
                    var var58: Bool;
                    if (!(var49 >= 0 && var49 < var398.wid && var396 >= 0 && var396 < var398.hei) || (var49 >= 0 && var49 < var398.wid && var396 >= 0 && var396 < var398.hei ? var398.collisions[var49 + var396 * var398.wid] & 1 != 0 : true) && var398.collisions[var49 + var396 * var398.wid] & 4 == 0) {
                        if (var12) {
                            if (var2._level == null) {
                                var431 = null;
                            } else {
                                var431 = var2._level.map;
                            }
                            if (var49 >= 0 && var49 < var431.wid && var396 >= 0 && var396 < var431.hei) {
                                if (var431.collisions[var49 + var396 * var431.wid] & 8 != 0) {
                                    if (var431.hasColl(var49, var396 + 1)) {
                                        var rtIndex = var396 - 1;
                                        var58 = var49 >= 0 && var49 < var431.wid && rtIndex >= 0 && rtIndex < var431.hei && var431.collisions[var49 + (rtIndex) * var431.wid] & 512 != 0;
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
                    var var60: Bool;
                    if (!var58) {
                        var var485: LevelMap;
                        if (var2._level == null) {
                            var485 = null;
                        } else {
                            var485 = var2._level.map;
                        }
                        var var487: Int;
                        var487 = cast(var13, Int);
                        var wid4: Int;
                        var var490: Int;
                        var490 = var49 + var396 * var485.wid;
                        if (var490 >= var485.fastSpots.length) {
                            var60 = false;
                        } else {
                            var var495: SpotFlags;
                            var495 = var485.fastSpots[var490];
                            if (var495 != null && (var487 > 31 ? var495.high : var495.low) & 1 << var487 != 0) { var60 = true; } else { var60 = false; }
                        }
                    } else {
                        var60 = true;
                    }
                    if (!var60) {
                        var395 = false;
                        break;
                    }
                    var var505: Int;
                    var505 = var394 - var390;
                    var394 = var505;
                    if (var505 < 0) {
                        var49 += var50;
                        var394 += var387;
                    }
                }
            } else {
                var var511: Int;
                for (var512 in var161...(var31 + 1)) {
                    var var514: LevelMap;
                    if (var2._level == null) {
                        var514 = null;
                    } else {
                        var514 = var2._level.map;
                    }
                    var var550: LevelMap;
                    var var605: Bool;
                    if (!(var512 >= 0 && var512 < var514.wid && var49 >= 0 && var49 < var514.hei) || (var512 >= 0 && var512 < var514.wid && var49 >= 0 && var49 < var514.hei ? var514.collisions[var512 + var49 * var514.wid] & 1 != 0 : true) && var514.collisions[var512 + var49 * var514.wid] & 4 == 0) {
                        if (var12) {
                            if (var2._level == null) {
                                var550 = null;
                            } else {
                                var550 = var2._level.map;
                            }
                            if (var512 >= 0 && var512 < var550.wid && var49 >= 0 && var49 < var550.hei) {
                                if (var550.collisions[var512 + var49 * var550.wid] & 8 != 0) {
                                    if (var550.hasColl(var512, var49 + 1)) {
                                        var rtIndex = var49 - 1;
                                        var605 = var512 >= 0 && var512 < var550.wid && rtIndex >= 0 && rtIndex < var550.hei && var550.collisions[var512 + (rtIndex) * var550.wid] & 512 != 0;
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
                    var var615: Bool;
                    if (!var605) {
                        var var607: LevelMap;
                        if (var2._level == null) {
                            var607 = null;
                        } else {
                            var607 = var2._level.map;
                        }
                        var var609: Int;
                        var609 = cast(var13, Int);
                        var wid7: Int;
                        var var612: Int;
                        var612 = var512 + var49 * var607.wid;
                        if (var612 >= var607.fastSpots.length) {
                            var615 = false;
                        } else {
                            var var618: SpotFlags;
                            var618 = var607.fastSpots[var612];
                            if (var618 != null && (var609 > 31 ? var618.high : var618.low) & 1 << var609 != 0) { var615 = true; } else { var615 = false; }
                        }
                    } else {
                        var615 = true;
                    }
                    if (!var615) {
                        var395 = false;
                        break;
                    }
                    var var628: Int;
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
        var var61: ((Int, Int) -> Bool);
        if (var12) {
            var61 = this.isPositionEmptyWithoutOneWay;
        } else {
            var61 = this.isPositionEmpty;
        }
        var var640: Int;
        var var642: Int;
        if (!(var61(var125, var138) && var61(var147, var160))) {
            return false;
        } else {
            var var639: Int = var160 - var138;
            var640 = var147 - var125;
            var642 = (var639 < 0 ? -var639 : var639);
        }
        var var644: Int = (var640 < 0 ? -var640 : var640);
        var var645: Bool = var642 > var644;
        if (var645) {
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
        var var653T: Int = (var649 < 0 ? -var649 : var649);
        var var653: Int = Math.floor(var653T);
        var var657: Int = Math.floor(var648 / 2.0);
        var var658: Int = var633;
        var var659: Int = (var633 < var635 ? 1 : -1);
        var var660: Bool = true;
        if (var645) {
            for (var664 in var632...(var634 + 1)) {
                if (!var61(var658, var664)) {
                    var660 = false;
                    break;
                }
                var var667: Int;
                var667 = var657 - var653;
                var657 = var667;
                if (var667 < 0) {
                    var658 += var659;
                    var657 += var648;
                }
            }
        } else {
            for (var674 in var632...(var634 + 1)) {
                if (!var61(var674, var658)) {
                    var660 = false;
                    break;
                }
                var var677: Int;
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
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var y2: Float = spr2.y;
        var random2: Float = Math.random();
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
        var var53: Bool;
        if (this.linked != null) {
            var linked3: en.mob.S_ZombieFly = this.linked;
            var53 = linked3.life > 0 && !linked3.destroyed;
        } else {
            var53 = false;
        }
        var var58: Bool;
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
        var var21: Bool;
        super.onAttackTargetChange(old);
        if (this.aTarget != null) {
            for (e in this._team.asMobs) {
                if (e != this && e.aTarget == null && e.type == this.type) {
                    var var14: Float;
                    if (e == null) {
                        var14 = 99999.0;
                    } else {
                        var sequenceScale: Float = 0.020833333333333332;
                        var var39: Float = this.cx + this.xr - (e.cx + e.xr);
                        var var52: Float = this.cy + this.yr - sequenceScale * this.hei - (e.cy + e.yr - sequenceScale * e.hei);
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
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_bat_trigger.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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

    @:generated public static function __anon_28608(atk: __ClosureCtx_13886): Void {
        (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; })._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", ((switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).xr) * 24.0 + (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).dir * 25, ((switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).hei * 0.5, (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).dir, 0.35, null, null);
        var anim: AnimManager = (switch (atk) { case __ClosureCtx_13886.Ctx(_, __param): __param; }).spr.get_anim();
        anim.play("atk", null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 9.0;
        }
        (switch (atk) { case __ClosureCtx_13886.Ctx(__param, _): __param; }).playReleaseSfx(null, null);
    }
}
