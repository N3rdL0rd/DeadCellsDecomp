// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;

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
        var lib: SpriteLib = Assets.lib.get("atlas/zombieFly.atlas");
        var dpForeground: Int = Const.DP_FOREGROUND;
        super.initSprite(lib, "fly", 0.5, 0.5, dpForeground, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.zombieFly_n));
        this.spr.get_anim().registerStateAnim("fly", 0, 0.5, null);
        this.sprScaleX = this.sprScaleY = 0.7 + Math.random() * 0.10000000000000009;
        super.colorize(11577190, 0.7);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !this.cd.has("fleeing");
        var r: Float = inf.radius * 24.0;
        var a: tool.Area = new tool.Area(r, null);
        a.setRelativePos(this, r, -r * 0.3);
        atk.areas.push(a);
        atk.canUse = function(): Bool {
        var flag: Bool;
        var flag2: Bool;
        if (this.linked != null) {
            var arg0Linked: en.mob.S_ZombieFly = this.linked;
            flag = arg0Linked.life > 0 && !arg0Linked.destroyed;
        } else {
            flag = false;
        }
        if (flag && this.parent != null) {
            var arg0Parent: Entity = this.parent;
            flag2 = arg0Parent.life > 0 && !arg0Parent.destroyed;
        } else {
            flag2 = false;
        }
        return !flag2;
    };
        atk.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play("atkLoad", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = 0.2;
        }
        this.move.stop();
        var this2: en.mob.S_ZombieFly = this;
        this2.dx *= 0.1;
        var this3: en.mob.S_ZombieFly = this;
        this3.dy *= 0.1;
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
        atk.dynOnTouchEntity = function(e): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
        };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("flee");
        this.flee = new OldSkill(inf2.id, this, this.onFlee);
        this.flee.setTimers(inf2.charge, inf2.coolDown, null);
        this.arcSkill = super.getOldSkillInfos("arc");
    }

    public override function reduceThreat(source: Entity, loss: Float): Void {
        loss *= 0.2;
        super.reduceThreat(source, loss);
    }

    public function onFlee(r: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        cd2.setF("fleeing", (1.2 + Math.random() * 1.0000000000000002) * cd3.baseFps, false);
        super.cancelVelocities();
        var aTarget: Entity = this.aTarget;
        var ang: Float = if (aTarget == null) 0.0 else Math.atan2((aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget.cx + aTarget.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        var a: Float = 3.14 + ang + Math.random() * 0.4 * (Std.random(2) * 2 - 1);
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
                if (!this.cd.has("fleeing") && super.lookAtDelayed(this.aTarget)) {
                    if (!this.cd.has("sideSwitch")) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        cd2.setS("sideSwitch", (2.0 + Math.random()), false);
                        this.side = Std.random(2) * 2 - 1;
                    }
                    super.get_mvFly().speed = super.getMoveSpeedMul();
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var aTarget2: Entity;
                    aTarget2 = this.aTarget;
                    this.move.gotoPixel((aTarget4.cx + aTarget4.xr) * 24.0 + this.side * 25, (aTarget2.cy + aTarget2.yr) * 24.0 - (20.0 + Math.random() * 10.0));
                }
                if (this.cd.has("fleeing")) {
                    var aTarget5: Entity;
                    aTarget5 = this.aTarget;
                    var a: Float = 3.14 + (aTarget5 == null ? 0.0 : Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0)) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                    var d: Float = (4.0 + Math.random() * 3.0) * 24.0;
                    super.get_mvFly().speed = 0.7 * super.getMoveSpeedMul();
                    var move2: tool.AutoMove;
                    move2 = this.move;
                    var aTarget6: Entity;
                    aTarget6 = this.aTarget;
                    var offsetX: Float;
                    offsetX = (aTarget6.cx + aTarget6.xr) * 24.0 + Math.cos(a) * d;
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    move2.gotoPixel(offsetX, (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 + Math.sin(a) * d);
                }
            } else {
                if (this.attach == null) {
                    this.attach = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    cd3.unset("wander");
                }
                if (!this.cd.has("wander")) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4.setS("wander", (1.5 + Math.random() * 1.5), false);
                    var a: Float = Math.random() * 6.28;
                    var d: Float = 2.0 + Math.random() * 18.0;
                    var wander: tool.FPoint;
                    wander = this.wander;
                    var x: Float;
                    x = this.attach.x + Math.cos(a) * d;
                    var y: Float;
                    y = this.attach.y + Math.sin(a) * d;
                    wander.x = x;
                    wander.y = y;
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
            var offsetX: Float;
            offsetX = (parent2.cx + parent2.xr) * 24.0 + this.distance * Math.cos(this.angle);
            var parent3: Entity;
            parent3 = this.parent;
            move3.gotoPixel(offsetX, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5 + this.distance * Math.sin(this.angle));
            var dir: Int = (this.parent.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
            if (!this.cd.has("warmUp")) {
                this.angle -= 3.14 * this.angSpeedFctr;
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flyRadius: Int = 24;
        var d: Float;
        for (e in (cast this._level.entitiesByClass.get(53100) : Array<en.mob.S_ZombieFly>)) {
            var flag: Bool;
            if (e != this && !e.destroyed) {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333333332 * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                flag = distSq <= 36.0;
            } else {
                flag = false;
            }
            if (flag) {
                if (e == null) {
                    d = 99999.0;
                } else {
                    var xPx: Float;
                    xPx = (this.cx + this.xr) * 24.0;
                    var centerY: Float;
                    centerY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var eX: Float;
                    eX = (e.cx + e.xr) * 24.0;
                    var eCenterY: Float;
                    eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    d = (xPx - eX) * (xPx - eX) + (centerY - eCenterY) * (centerY - eCenterY);
                }
                var r: Int;
                r = flyRadius * 2;
                if (r * r >= d) {
                    var a: Float;
                    a = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                    var base: Float;
                    base = 0.04 * (r - Math.sqrt(d)) / 24.0;
                    this.dx -= Math.cos(a) * base * 0.5;
                    e.dx += Math.cos(a) * base * 0.5;
                }
            }
        }
        var flag2: Bool;
        if (this.linked != null) {
            var linked5: en.mob.S_ZombieFly = this.linked;
            flag2 = linked5.life > 0 && !linked5.destroyed;
        } else {
            flag2 = false;
        }
        var parentAlive: Bool;
        if (flag2 && this.parent != null) {
            var parent5: Entity = this.parent;
            parentAlive = parent5.life > 0 && !parent5.destroyed;
        } else {
            parentAlive = false;
        }
        if (!parentAlive || this.cd.has("warmUp")) {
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
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var eX: Float = (e.cx + e.xr) * 24.0;
            var eCenterY: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            var xPx: Float = (this.cx + this.xr) * 24.0;
            var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var linked2: en.mob.S_ZombieFly = this.linked;
            var linkedX: Float = (linked2.cx + linked2.xr) * 24.0;
            var linked3: en.mob.S_ZombieFly = this.linked;
            var linkedCenterY: Float = (linked3.cy + linked3.yr) * 24.0 - linked3.hei * 0.5;
            var distSq: Float = (xPx - linkedX) * (xPx - linkedX) + (centerY - linkedCenterY) * (centerY - linkedCenterY);
            var distSq2: Float;
            if (distSq == 0.0) {
                distSq2 = (eX - xPx) * (eX - xPx) + (eCenterY - centerY) * (eCenterY - centerY);
            } else {
                var value16: Float = ((eX - xPx) * (linkedX - xPx) + (eCenterY - centerY) * (linkedCenterY - centerY)) / distSq;
                var value17: Float = (value16 < 0.0 ? 0.0 : (value16 > 1.0 ? 1.0 : value16));
                var value18: Float = xPx + value17 * (linkedX - xPx);
                distSq2 = (eX - value18) * (eX - value18) + (eCenterY - (centerY + value17 * (linkedCenterY - centerY))) * (eCenterY - (centerY + value17 * (linkedCenterY - centerY)));
            }
            d = Math.sqrt(distSq2);
            if (d < this.arcSkill.radius * 24.0) {
                var linked4: en.mob.S_ZombieFly = this.linked;
                var dir: Int = (((e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0) * ((linked4.cy + linked4.yr) * 24.0 - linked4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) - ((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) * ((linked4.cx + linked4.xr) * 24.0 - (this.cx + this.xr) * 24.0) >= 0.0 ? 1 : -1);
                var dir2: Int = (dir == dirCompare ? 1 : -1);
                dir = dir2;
                if (e.life > 0 && !e.destroyed && e.canBeHitBy(this) && tool.atk.AttackUtils.createFromMobAndHit(this, this.arcSkill.power, null, e).isSuccess()) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2.unset("lightning");
                    e.cancelVelocities();
                    var parent3: Entity;
                    parent3 = this.parent;
                    var parent4: Entity;
                    parent4 = this.parent;
                    var ang: Float;
                    ang = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5), (e.cx + e.xr) * 24.0 - (parent4.cx + parent4.xr) * 24.0);
                    var value19: Float;
                    value19 = Math.cos(ang) * dir * cast(this.arcSkill.props.bump, Float);
                    var value20: Float;
                    value20 = Math.sin(ang) * dir * cast(this.arcSkill.props.bump, Float);
                    e.bump(value19, value20, null);
                }
            }
        }
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
    }

    public override function inDetectArea(e: Entity): Bool {
        var dist: Float;
        if (e == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (e == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float;
                dx = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float;
                centerY = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var hasColl: Bool;
        if (dist < (cast 15) * 0.6) {
            var flag: Bool = false;
            var n: Null<Int> = null;
            var entity: Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = cx;
            var n7: Int = centerCy;
            var n8: Int = eCx;
            var n9: Int = eCenterCy;
            var levelMap2: LevelMap;
            if ((this : Entity)._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = (this : Entity)._level.map;
            }
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                if (flag) {
                    if ((this : Entity)._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = (this : Entity)._level.map;
                    }
                    if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                        if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(cx, centerCy + 1)) {
                                var rtIndex = centerCy - 1;
                                flag2 = cx >= 0 && cx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[cx + (rtIndex) * levelMap3.wid] & 512 != 0;
                            } else {
                                flag2 = true;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = true;
            }
            var flag3: Bool;
            if (!flag2) {
                var levelMap4: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = (this : Entity)._level.map;
                }
                var n10: Int;
                n10 = cast(n, Int);
                var cellIdx: Int;
                cellIdx = cx + centerCy * levelMap4.wid;
                if (cellIdx >= levelMap4.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap4.fastSpots[cellIdx];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag3 = true; } else { flag3 = false; }
                }
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (flag3) {
                var levelMap5: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = (this : Entity)._level.map;
                }
                var levelMap6: LevelMap;
                var flag5: Bool;
                if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                    if (flag) {
                        if ((this : Entity)._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = (this : Entity)._level.map;
                        }
                        if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                            if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                    var rtIndex = eCenterCy - 1;
                                    flag5 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                } else {
                                    flag5 = true;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = true;
                }
                var flag6: Bool;
                if (!flag5) {
                    var levelMap7: LevelMap;
                    if ((this : Entity)._level == null) {
                        levelMap7 = null;
                    } else {
                        levelMap7 = (this : Entity)._level.map;
                    }
                    var n12: Int;
                    n12 = cast(n, Int);
                    var cellIdx: Int;
                    cellIdx = eCx + eCenterCy * levelMap7.wid;
                    if (cellIdx >= levelMap7.fastSpots.length) {
                        flag6 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap7.fastSpots[cellIdx];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag6 = true; } else { flag6 = false; }
                    }
                } else {
                    flag6 = true;
                }
                flag4 = !flag6;
            } else {
                flag4 = true;
            }
            if (flag4) {
                return false;
            }
            var diff: Int = eCenterCy - centerCy;
            var diff2: Int = eCx - cx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag7: Bool = absDiff > absDiff2;
            if (flag7) {
                n6 = centerCy;
                n7 = cx;
                n8 = eCenterCy;
                n9 = eCx;
            }
            if (n8 < n6) {
                var n18: Int;
                n18 = n6;
                n6 = n8;
                n8 = n18;
                var n19: Int;
                n19 = n7;
                n7 = n9;
                n9 = n19;
            }
            var diff3: Int = n8 - n6;
            var diff4: Int = n9 - n7;
            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
            var absDiff4: Int = Math.floor(absDiff3);
            var n24: Int = Math.floor(diff3 / 2.0);
            var n25: Int = n7;
            var n26: Int = (n7 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag7) {
                var n27: Int;
                for (i in n6...(n8 + 1)) {
                    var levelMap8: LevelMap;
                    if (entity._level == null) {
                        levelMap8 = null;
                    } else {
                        levelMap8 = entity._level.map;
                    }
                    var levelMap9: LevelMap;
                    var flag8: Bool;
                    if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                        if (flag) {
                            if (entity._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = entity._level.map;
                            }
                            if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                    if (levelMap9.hasColl(n25, i + 1)) {
                                        var rtIndex = i - 1;
                                        flag8 = n25 >= 0 && n25 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n25 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                    } else {
                                        flag8 = true;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = false;
                            }
                        } else {
                            flag8 = false;
                        }
                    } else {
                        flag8 = true;
                    }
                    var flag9: Bool;
                    if (!flag8) {
                        var levelMap10: LevelMap;
                        if (entity._level == null) {
                            levelMap10 = null;
                        } else {
                            levelMap10 = entity._level.map;
                        }
                        var n28: Int;
                        n28 = cast(n, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n25 + i * levelMap10.wid;
                        if (cellIdx >= levelMap10.fastSpots.length) {
                            flag9 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag9 = true; } else { flag9 = false; }
                        }
                    } else {
                        flag9 = true;
                    }
                    if (!flag9) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff4;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            } else {
                var n31: Int;
                for (i2 in n6...(n8 + 1)) {
                    var levelMap11: LevelMap;
                    if (entity._level == null) {
                        levelMap11 = null;
                    } else {
                        levelMap11 = entity._level.map;
                    }
                    var levelMap12: LevelMap;
                    var flag10: Bool;
                    if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                        if (flag) {
                            if (entity._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = entity._level.map;
                            }
                            if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                    if (levelMap12.hasColl(i2, n25 + 1)) {
                                        var rtIndex = n25 - 1;
                                        flag10 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                    } else {
                                        flag10 = true;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            } else {
                                flag10 = false;
                            }
                        } else {
                            flag10 = false;
                        }
                    } else {
                        flag10 = true;
                    }
                    var flag11: Bool;
                    if (!flag10) {
                        var levelMap13: LevelMap;
                        if (entity._level == null) {
                            levelMap13 = null;
                        } else {
                            levelMap13 = entity._level.map;
                        }
                        var n32: Int;
                        n32 = cast(n, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n25 * levelMap13.wid;
                        if (cellIdx >= levelMap13.fastSpots.length) {
                            flag11 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag11 = true; } else { flag11 = false; }
                        }
                    } else {
                        flag11 = true;
                    }
                    if (!flag11) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff4;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            }
            return result;
        }
        var n35: Int = cx;
        var n36: Int = centerCy;
        var n37: Int = eCx;
        var n38: Int = eCenterCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        if (flag) {
            isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
        } else {
            isPositionEmptyWithoutOneWay = this.isPositionEmpty;
        }
        var diff: Int;
        var absDiff4: Int;
        if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
            return false;
        } else {
            var diff2: Int = eCenterCy - centerCy;
            diff = eCx - cx;
            absDiff4 = (diff2 < 0 ? -diff2 : diff2);
        }
        var absDiff: Int = (diff < 0 ? -diff : diff);
        var flag12: Bool = absDiff4 > absDiff;
        if (flag12) {
            n35 = centerCy;
            n36 = cx;
            n37 = eCenterCy;
            n38 = eCx;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var diff2: Int = n37 - n35;
        var diff3: Int = n38 - n36;
        var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
        var absDiff3: Int = Math.floor(absDiff2);
        var n49: Int = Math.floor(diff2 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag12) {
            for (i3 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n49 - absDiff3;
                n49 = diff;
                if (diff < 0) {
                    n50 += n51;
                    n49 += diff2;
                }
            }
        } else {
            for (i4 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n49 - absDiff3;
                n49 = diff;
                if (diff < 0) {
                    n50 += n51;
                    n49 += diff2;
                }
            }
        }
        return result2;
        }
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        var y2: Float = spr.y;
        var random: Float = Math.random();
        spr.y = y2 - random;
        if (this.cd.has("tail")) {
            this._level.fx.tailLine(this, 5075891, 1.0, 2.0, null);
        }
        if (this.aTarget != null && !super.hasSkillCharging()) {
            if (this.cd.has("fleeing")) {
                this._level.fx.tailLine(this, 5075891, 0.5, 1.0, null);
            } else {
                this._level.fx.tailLine(this, 16711680, 0.5, 1.0, null);
            }
        }
        var flag: Bool;
        if (this.linked != null) {
            var linked3: en.mob.S_ZombieFly = this.linked;
            flag = linked3.life > 0 && !linked3.destroyed;
        } else {
            flag = false;
        }
        var parentAlive: Bool;
        if (flag && this.parent != null) {
            var parent: Entity = this.parent;
            parentAlive = parent.life > 0 && !parent.destroyed;
        } else {
            parentAlive = false;
        }
        if (parentAlive && !this.cd.has("warmUp")) {
            var linked4: en.mob.S_ZombieFly = this.linked;
            var linked2: en.mob.S_ZombieFly = this.linked;
            this._level.fx.lightningWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (linked4.cx + linked4.xr) * 24.0, (linked2.cy + linked2.yr) * 24.0 - linked2.hei * 0.5, 0.0, 0.0, 7569860, 4478114, null, null);
        }
    }

    public override function onAttackTargetChange(old: Entity): Void {
        var flag: Bool;
        super.onAttackTargetChange(old);
        if (this.aTarget != null) {
            for (e in this._team.asMobs) {
                if (e != this && e.aTarget == null && e.type == this.type) {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var sequenceScale: Float = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                        var centerY: Float = this.cy + this.yr - sequenceScale * this.hei - (e.cy + e.yr - sequenceScale * e.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    flag = distSq <= 4.0;
                } else {
                    flag = false;
                }
                if (flag) {
                    e.addThreat(this.aTarget, (cast 3) / 30.0, cast 25);
                }
            }
            this._level.fx.batWakeUp(this);
            this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_bat_trigger, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
}
