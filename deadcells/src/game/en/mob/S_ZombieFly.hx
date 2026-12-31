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
        var dpForeground: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "fly", 0.5, 0.5, dpForeground, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/zombieFly_n.png", hxd.res.Image) : hxd.res.Image)));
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
        var aTarget: Entity = this.aTarget;
        var value: Float = if (aTarget == null) 0.0 else Math.atan2((aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget.cx + aTarget.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        var a: Float = 3.14 + value + Math.random() * 0.4 * (Std.random(2) * 2 - 1);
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
                    var value: Float;
                    value = (aTarget6.cx + aTarget6.xr) * 24.0 + Math.cos(a) * d;
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    move2.gotoPixel(value, (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 + Math.sin(a) * d);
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
            var value2: Float;
            value2 = (parent2.cx + parent2.xr) * 24.0 + this.distance * Math.cos(this.angle);
            var parent3: Entity;
            parent3 = this.parent;
            move3.gotoPixel(value2, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5 + this.distance * Math.sin(this.angle));
            var dir: Int = (this.parent.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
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
            var flag: Bool;
            if (e1001 != this && !e1001.destroyed) {
                var value: Float;
                if (e1001 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = this.cx + this.xr - (e1001.cx + e1001.xr);
                    var value3: Float;
                    value3 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1001.cy + e1001.yr - 0.020833333333333333332 * e1001.hei);
                    value = value2 * value2 + value3 * value3;
                }
                flag = value <= 36.0;
            } else {
                flag = false;
            }
            if (flag) {
                if (e1001 == null) {
                    d = 99999.0;
                } else {
                    var value4: Float;
                    value4 = (this.cx + this.xr) * 24.0;
                    var value5: Float;
                    value5 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value6: Float;
                    value6 = (e1001.cx + e1001.xr) * 24.0;
                    var value7: Float;
                    value7 = (e1001.cy + e1001.yr) * 24.0 - e1001.hei * 0.5;
                    d = (value4 - value6) * (value4 - value6) + (value5 - value7) * (value5 - value7);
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
        var flag2: Bool;
        if (this.linked != null) {
            var linked5: en.mob.S_ZombieFly = this.linked;
            flag2 = linked5.life > 0 && !linked5.destroyed;
        } else {
            flag2 = false;
        }
        var flag3: Bool;
        if (flag2 && this.parent != null) {
            var parent5: Entity = this.parent;
            flag3 = parent5.life > 0 && !parent5.destroyed;
        } else {
            flag3 = false;
        }
        if (!flag3 || this.cd.fastCheck.exists(-2069889024)) {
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
            var e1: Entity = e.next();
            var value8: Float = (e1.cx + e1.xr) * 24.0;
            var value9: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var value10: Float = (this.cx + this.xr) * 24.0;
            var value11: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var linked2: en.mob.S_ZombieFly = this.linked;
            var value12: Float = (linked2.cx + linked2.xr) * 24.0;
            var linked3: en.mob.S_ZombieFly = this.linked;
            var value13: Float = (linked3.cy + linked3.yr) * 24.0 - linked3.hei * 0.5;
            var value14: Float = (value10 - value12) * (value10 - value12) + (value11 - value13) * (value11 - value13);
            var value15: Float;
            if (value14 == 0.0) {
                value15 = (value8 - value10) * (value8 - value10) + (value9 - value11) * (value9 - value11);
            } else {
                var value16: Float = ((value8 - value10) * (value12 - value10) + (value9 - value11) * (value13 - value11)) / value14;
                var value17: Float = (value16 < 0.0 ? 0.0 : (value16 > 1.0 ? 1.0 : value16));
                var value18: Float = value10 + value17 * (value12 - value10);
                value15 = (value8 - value18) * (value8 - value18) + (value9 - (value11 + value17 * (value13 - value11))) * (value9 - (value11 + value17 * (value13 - value11)));
            }
            d = Math.sqrt(value15);
            if (d < this.arcSkill.radius * 24.0) {
                var linked4: en.mob.S_ZombieFly = this.linked;
                var dir: Int = (((e1.cx + e1.xr) * 24.0 - (this.cx + this.xr) * 24.0) * ((linked4.cy + linked4.yr) * 24.0 - linked4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) - ((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) * ((linked4.cx + linked4.xr) * 24.0 - (this.cx + this.xr) * 24.0) >= 0.0 ? 1 : -1);
                var n: Int = (dir == dirCompare ? 1 : -1);
                dir = n;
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
                    var value19: Float;
                    value19 = Math.cos(ang) * dir * cast(this.arcSkill.props.bump, Float);
                    var value20: Float;
                    value20 = Math.sin(ang) * dir * cast(this.arcSkill.props.bump, Float);
                    e1.bump(value19, value20, null);
                }
            }
        }
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
    }

    public override function inDetectArea(e: Entity): Bool {
        var value: Float;
        if (e == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (e == null) {
                value2 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var value3: Float;
                value3 = this.cx + this.xr - (e.cx + e.xr);
                var value4: Float;
                value4 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var hasColl: Bool;
        if (value < (cast 15) * 0.6) {
            var flag: Bool = false;
            var n: Null<Int> = null;
            var this2: Entity = this;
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
        var n2: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n3: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var n4: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var n5: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = n2;
            var n7: Int = n3;
            var n8: Int = n4;
            var n9: Int = n5;
            var levelMap2: LevelMap;
            if ((this : Entity)._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = (this : Entity)._level.map;
            }
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                if (flag) {
                    if ((this : Entity)._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = (this : Entity)._level.map;
                    }
                    if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                        if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(n2, n3 + 1)) {
                                var rtIndex = n3 - 1;
                                flag2 = n2 >= 0 && n2 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n2 + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                var n11: Int;
                n11 = n2 + n3 * levelMap4.wid;
                if (n11 >= levelMap4.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap4.fastSpots[n11];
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
                if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                    if (flag) {
                        if ((this : Entity)._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = (this : Entity)._level.map;
                        }
                        if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                            if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(n4, n5 + 1)) {
                                    var rtIndex = n5 - 1;
                                    flag5 = n4 >= 0 && n4 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n4 + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                    var n13: Int;
                    n13 = n4 + n5 * levelMap7.wid;
                    if (n13 >= levelMap7.fastSpots.length) {
                        flag6 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap7.fastSpots[n13];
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
            var n14: Int = n5 - n3;
            var n15: Int = n4 - n2;
            var n16: Int = (n14 < 0 ? -n14 : n14);
            var n17: Int = (n15 < 0 ? -n15 : n15);
            var flag7: Bool = n16 > n17;
            if (flag7) {
                n6 = n3;
                n7 = n2;
                n8 = n5;
                n9 = n4;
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
            var n20: Int = n8 - n6;
            var n21: Int = n9 - n7;
            var n22: Int = (n21 < 0 ? -n21 : n21);
            var n23: Int = Math.floor(n22);
            var n24: Int = Math.floor(n20 / 2.0);
            var n25: Int = n7;
            var n26: Int = (n7 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag7) {
                var n27: Int;
                for (i in n6...(n8 + 1)) {
                    var levelMap8: LevelMap;
                    if (this2._level == null) {
                        levelMap8 = null;
                    } else {
                        levelMap8 = this2._level.map;
                    }
                    var levelMap9: LevelMap;
                    var flag8: Bool;
                    if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                        if (flag) {
                            if (this2._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = this2._level.map;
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
                        if (this2._level == null) {
                            levelMap10 = null;
                        } else {
                            levelMap10 = this2._level.map;
                        }
                        var n28: Int;
                        n28 = cast(n, Int);
                        var wid4: Int;
                        var n29: Int;
                        n29 = n25 + i * levelMap10.wid;
                        if (n29 >= levelMap10.fastSpots.length) {
                            flag9 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap10.fastSpots[n29];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag9 = true; } else { flag9 = false; }
                        }
                    } else {
                        flag9 = true;
                    }
                    if (!flag9) {
                        result = false;
                        break;
                    }
                    var n30: Int;
                    n30 = n24 - n23;
                    n24 = n30;
                    if (n30 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            } else {
                var n31: Int;
                for (i2 in n6...(n8 + 1)) {
                    var levelMap11: LevelMap;
                    if (this2._level == null) {
                        levelMap11 = null;
                    } else {
                        levelMap11 = this2._level.map;
                    }
                    var levelMap12: LevelMap;
                    var flag10: Bool;
                    if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                        if (flag) {
                            if (this2._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = this2._level.map;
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
                        if (this2._level == null) {
                            levelMap13 = null;
                        } else {
                            levelMap13 = this2._level.map;
                        }
                        var n32: Int;
                        n32 = cast(n, Int);
                        var wid7: Int;
                        var n33: Int;
                        n33 = i2 + n25 * levelMap13.wid;
                        if (n33 >= levelMap13.fastSpots.length) {
                            flag11 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap13.fastSpots[n33];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag11 = true; } else { flag11 = false; }
                        }
                    } else {
                        flag11 = true;
                    }
                    if (!flag11) {
                        result = false;
                        break;
                    }
                    var n34: Int;
                    n34 = n24 - n23;
                    n24 = n34;
                    if (n34 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            }
            return result;
        }
        var n35: Int = n2;
        var n36: Int = n3;
        var n37: Int = n4;
        var n38: Int = n5;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        if (flag) {
            isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
        } else {
            isPositionEmptyWithoutOneWay = this.isPositionEmpty;
        }
        var n39: Int;
        var n40: Int;
        if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
            return false;
        } else {
            var n41: Int = n5 - n3;
            n39 = n4 - n2;
            n40 = (n41 < 0 ? -n41 : n41);
        }
        var n42: Int = (n39 < 0 ? -n39 : n39);
        var flag12: Bool = n40 > n42;
        if (flag12) {
            n35 = n3;
            n36 = n2;
            n37 = n5;
            n38 = n4;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var n45: Int = n37 - n35;
        var n46: Int = n38 - n36;
        var n47: Int = (n46 < 0 ? -n46 : n46);
        var n48: Int = Math.floor(n47);
        var n49: Int = Math.floor(n45 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag12) {
            for (i3 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var n52: Int;
                n52 = n49 - n48;
                n49 = n52;
                if (n52 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        } else {
            for (i4 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var n53: Int;
                n53 = n49 - n48;
                n49 = n53;
                if (n53 < 0) {
                    n50 += n51;
                    n49 += n45;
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
        var flag: Bool;
        if (this.linked != null) {
            var linked3: en.mob.S_ZombieFly = this.linked;
            flag = linked3.life > 0 && !linked3.destroyed;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag && this.parent != null) {
            var parent: Entity = this.parent;
            flag2 = parent.life > 0 && !parent.destroyed;
        } else {
            flag2 = false;
        }
        if (flag2 && !this.cd.fastCheck.exists(-2069889024)) {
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
                    var value: Float;
                    if (e == null) {
                        value = 99999.0;
                    } else {
                        var sequenceScale: Float = 0.020833333333333332;
                        var value2: Float = this.cx + this.xr - (e.cx + e.xr);
                        var value3: Float = this.cy + this.yr - sequenceScale * this.hei - (e.cy + e.yr - sequenceScale * e.hei);
                        value = value2 * value2 + value3 * value3;
                    }
                    flag = value <= 4.0;
                } else {
                    flag = false;
                }
                if (flag) {
                    e.addThreat(this.aTarget, (cast 3) / 30.0, cast 25);
                }
            }
            this._level.fx.batWakeUp(this);
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_bat_trigger.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
