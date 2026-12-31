// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class Duelist extends en.Mob {
    public static var __eclids: Array<Int> = [41498, 32068, 38538];

    public var backDashX: Float;
    public var backDash: OldSkill;
    public var backDashInf: Rows.MobSkillRow;
    public var dashBehindAtk: tool.skill.OldMobSkill;
    public var dashBehindInf: Rows.MobSkillRow;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Duelist", dmgTier, lifeTier);
        this.hei = 84.0;
        this.radius = 15.600000000000001;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Duelist {
        var e: en.mob.Duelist = new en.mob.Duelist(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Duelist.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Duelist0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var n: Int = this.cy + 1;
                if (levelMap2.hasColl(cx2, n) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var n: Int = this.cy + 1;
                if (levelMap2.hasColl(cx2, n) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, 1.4, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "idle", "loadIdleAtkA", 2.5, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var value = ["idle", "walk"];
        var list: Array<String> = ["loadAtkA"];
        var value2: Null<Float> = 1.0;
        if (value2 == null) {
            value2 = 1.0;
        }
        for (item in value) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "idleLoadAtkA", value2, false, null);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.backDashInf = super.getOldSkillInfos("backDash");
        this.backDash = super.createOldSkill(this.backDashInf.id, null);
        this.backDash.setTimers(this.backDashInf.charge, this.backDashInf.coolDown, this.backDashInf.lockAiAfter);
        this.backDash.dynOnExecute = function(_arg: Float) {
        var fn: ((Float) -> Void);
        this.stopEverything();
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, 2654423);
        if (!this.moveBlocked()) {
            var dx: Float = -this.dir * cast(this.backDashInf.props.distance, Float) * 24.0;
            while (true) {
                if (!(!((this._level == null ? null : this._level.map).hasColl(this.cx + Std.int(dx / 24.0), this.cy)) ? !((this._level == null ? null : this._level.map).hasColl(this.cx + Std.int(dx / 24.0), this.cy + 1)) : true)) {
                    break;
                }
                dx += this.dir * 24;
            }
            if ((dx < 0.0 ? -dx : dx) < 48.0) {
                return;
            }
            this.cancelVelocities();
            this.backDashX = (this.cx + this.xr) * 24.0;

            this.tw.create_(function(): Dynamic { return this.backDashX; }, function(_setV: Dynamic): Void { this.backDashX = cast(_setV, Float); }, null, this.backDashX + dx, TType.TBurnIn, cast(this.backDashInf.props.duration, Float) * 1000.0);
            this.disableRepellingForS(cast(this.backDashInf.props.duration, Float), true);
            this.setAffectS(5, cast(this.backDashInf.props.duration, Float));
            this._level.fx.entityHorizontalTeleport(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0 + dx, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 2654423);
            this.backDash.playReleaseSfx(null, null);
            var anim: AnimManager = this.spr.get_anim();
            var playDuration: Float = 30.0 * (cast(this.backDashInf.props.duration, Float) + this.backDashInf.lockAiAfter);
            if (playDuration > 0.0) {
                anim.play(this.backDashInf.execAnim, null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = playDuration;
                }
            }
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(this.backDashInf.execAnimSpd, Float);
            }
            this.cd._setF(1170210816, cast(this.backDashInf.props.duration, Float) * this.cd.baseFps, false);
            this.aTarget.cd._setF(1105199104, 1.5 * this.aTarget.cd.baseFps, false);
            this.resetQueuedOldSkill();
            this.cd._setF(1939865600, 1.2 * this.cd.baseFps, false);
        }
    };
        this.dashBehindInf = super.getOldSkillInfos("dashBehind");
        this.dashBehindAtk = super.createOldMobSkill(this.dashBehindInf);
        this.dashBehindAtk.setTimers(this.dashBehindInf.charge, this.dashBehindInf.coolDown, this.dashBehindInf.lockAiAfter);
        this.dashBehindAtk.addFrontRect(this.dashBehindInf.radius, 2.0, null, null, null);
        var propsDistance: Float = cast(this.dashBehindInf.props.distance, Float);
        var distBehind: Int = Std.int((propsDistance > 0.0 ? propsDistance + 0.5 : (propsDistance < 0.0 ? propsDistance - 0.5 : 0.0)));
        this.dashBehindAtk.canUse = () -> {
        var flag: Bool;
        var value: Float;
        var value2: Float;
        var flag2: Bool;
        var rtMotionDefault2: Bool;
        var n: Int;
        var flag3: Bool;
    var rtMotionDefault: Bool;
        var levelMap: LevelMap;
        var flag4: Bool;
        var n2: Int;
        if (this.aTarget == null || this.get_pf() == null) return false;
        {
            var aTarget2: Entity = this.aTarget;
            var dirTo: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
            if (!this.moveBlocked() && this.aTarget.get_pf() == this.get_pf()) {
                var aTarget3: Entity = this.aTarget;
                flag = this.aTarget.dir == (this == null ? aTarget3.dir : ((aTarget3.cx + aTarget3.xr : Float) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1));
            } else {
                flag = false;
            }
            if (flag) {
                var pf: Platform = this.get_pf();
                var cx2: Int = this.cx;
                var n3: Int = (dirTo == -1 ? cx2 - pf.left : pf.left + pf.wid - 1 - cx2);
                var aTarget4: Entity = this.aTarget;
                if (aTarget4 == null) {
                    value = 99999.0;
                } else {
                    if (aTarget4 == null) {
                        value2 = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var value3: Float = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var value4: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                flag2 = n3 > value + distBehind;
            } else {
                flag2 = false;
            }
            if (flag2) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var spotK: Int = 17;
                var n4: Int = this.aTarget.cx + dirTo * distBehind + this.get_pf().walkY * levelMap2.wid;
                if (n4 >= levelMap2.fastSpots.length) {
                    rtMotionDefault2 = false;
                } else {
                    var fastSpot: SpotFlags = levelMap2.fastSpots[n4];
                    if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { rtMotionDefault2 = true; } else { rtMotionDefault2 = false; }
                }
                flag3 = !rtMotionDefault2;
                rtMotionDefault2 = flag3;
            } else {
                rtMotionDefault = false;
                rtMotionDefault2 = rtMotionDefault;
            }
            if (rtMotionDefault2) {
                levelMap = (this._level == null ? null : this._level.map);
            } else {
                return false;
            }
            var spotK2: Int = 17;
            var n5: Int = this.aTarget.cx + dirTo * distBehind + (this.get_pf().walkY - 1) * levelMap.wid;
            if (n5 >= levelMap.fastSpots.length) {
                flag4 = false;
            } else {
                var fastSpot2: SpotFlags = levelMap.fastSpots[n5];
                if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag4 = true; } else { flag4 = false; }
            }
            return !flag4;
        }
    };
        this.dashBehindAtk.dynOnExecute = function(value5: Float): Void {
            this.stopEverything();
            this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, 14123048);
            if (!this.moveBlocked()) {
                var startX: Float = (this.cx + this.xr) * 24.0;
                var startY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var aTarget2: Entity = this.aTarget;
                var targetCX: Int = this.aTarget.cx + (aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) * distBehind;
                var targetCY: Int = this.get_pf().walkY;
                var aTarget4: Entity = this.aTarget;
                this.setPosCase(targetCX, targetCY, 0.5 + 0.4 * (aTarget4 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1)), 1.0);
                var aTarget3: Entity = this.aTarget;
                var dir: Int = ((aTarget3 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1)) >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir) {
                    this.onDirChange(dir);
                }
                @:bypassAccessor this.dir = dir;
                this._level.fx.entityHorizontalTeleport(this, startX, startY, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 14123048);
                this.dashBehindAtk.playReleaseSfx(null, null);
                var oldSkill: OldSkill = this.getOldSkill("thrust1");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "thrust1";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).prepare(null);
            }
        };
        var fxs: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        fxs.set("thrust1", "fxDuelistAtkA/fxDuelistAtkA");
        fxs.set("thrust2", "fxDuelistAtkB/fxDuelistAtkB");
        fxs.set("thrust3", "fxDuelistAtkB/fxDuelistAtkB");
        var initThrust: ((String, String) -> ((Float) -> Void)) = function(value5: String, __lam1: String): ((Float) -> Void) {
                var inf: Rows.MobSkillRow = this.getOldSkillInfos(value5);
                var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
                atk.addFrontRect(inf.radius, 2.0, null, null, null);
                atk.dynOnChargeStart = () -> {
                var play: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
                }
                atk.playChargeSfx(null, null);
                this.cancelVelocities();
                return;
            };
                atk.dynOnAttackAnim = () -> {
                var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                }
                if (__lam1 != null) {
                    this.spr.get_anim().stopOnLastFrame();
                }
                atk.playReleaseSfx(null, null);
                var p: HParticle = this._level.fx.playEnmAnim(fxs.get(value5), (this.cx + this.xr) * 24.0 + this.dir * cast(inf.props.x, Float), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + cast(inf.props.y, Float), this.dir, 1.0, atk.getCastSpeed(), null);
                if (this._infos == null) {
                    var get2: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var propsColor: Int = cast(this._infos.props.color, Int);
                var ratio: Float = cast 1.0;
                var value6: Float = cast(16777215, UInt) >>> 16;
                var value7: Float = value6 + ((((propsColor >>> 16 : UInt))) - value6) * ratio;
                p.r = Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) / 255.0;
                var dir: Float = cast(16777215, UInt) >>> 8 & 255;
                var value8: Float = dir + ((((propsColor >>> 8 & 255 : UInt))) - dir) * ratio;
                p.g = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
                var value9: Float = cast(16777215, UInt) & 255;
                var value10: Float = value9 + (((propsColor & 255 : UInt)) - value9) * ratio;
                p.b = Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) / 255.0;
                return;
            };
                atk.dynOnChargeComplete = function(): Void {
                var value11: Float;
                var left: Int;
                var value12: Float = this.dir * cast(inf.props.bump, Float);
                if (this.life > 0 && !this.destroyed) {
                    var n6: Int = (value12 > 0.0 ? 1 : -1);
                    var value13: Float = 0.5 + (this.dx + this.bdx + (value12 < 0.0 ? -value12 : value12)) * 5.0;
                    if (this.get_pf() == null) {
                        value11 = 0.0;
                    } else {
                        var value14: Float = this.cx + this.xr;
                        if (n6 == -1) {
                            left = this.get_pf().left;
                        } else {
                            var pf: Platform = this.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var value15: Float = value14 - left;
                        value11 = (value15 < 0.0 ? -value15 : value15);
                    }
                    if (value13 < value11) {
                        this.bump(value12, 0.0, true);
                    }
                }
                if (__lam1 != null) {
                    var oldSkill: OldSkill = this.getOldSkill(__lam1);
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + __lam1;
                    }
                    this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
                }
            };
                atk.dynOnTouchEntity = function(value5: Entity): Void {
                    if (tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, value5).isSuccess()) {
                        value5.bump(this.dir * cast(inf.props.bump, Float) * 0.5, 0.0, null);
                    }
                };
                var dynOnInterrupt: ((Float) -> Void) = function(value5: Float) {
                this.spr.get_anim().stopWithStateAnims();
                this.resetQueuedOldSkill();
            };
                atk.dynOnInterrupt = dynOnInterrupt;
                return dynOnInterrupt;
        };
        initThrust("thrust1", "thrust2");
        initThrust("thrust2", "thrust3");
        initThrust("thrust3", null);
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(1170210816);
        }
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(1170210816) && !this.cd._hasSetF(1941962752, 0.03 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 2654423, 0.2);
        }
        var spr: HSprite = this.spr;
        var x2: Float = spr.x;
        var dir: Int = this.dir;
        var curFrameCpt: Float;
        if (this.spr.get_anim() != null) {
            if (this.spr.get_anim().stack[0] != null) {
                curFrameCpt = this.spr.get_anim().stack[0].curFrameCpt;
            } else {
                curFrameCpt = 0.0;
            }
        } else {
            curFrameCpt = 0.0;
        }
        var value: Float = (this.spr.frame + curFrameCpt) / (this.spr.group.frames.length - 1);
        var value2: Float = (value < 1.0 ? value : 1.0);
        spr.posChanged = true;
        var dir3: Float = dir;
        var value3: Float = if (this.spr.groupName == "atkA") {
            -40.0;
        } else if (this.spr.groupName == "atkALoadAtkA") {
            0.0;
        } else if (this.spr.groupName == "atkB") {
            -45.0;
        } else {
            (this.spr.groupName == "loadIdleAtkA" ? -(1.0 - value2) * 45.0 : 0.0);
        };
        @:bypassAccessor spr.x = x2 + dir3 * value3;
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked()) {
            return this.cd.fastCheck.exists(1170210816);
        }
        return true;
    }

    public function stopEverything(): Void {
        ui.Console.ME.flags.exists("aggTel");
        for (s in this.oldSkills) {
            if (s.chargeF > 0.0) {
                s.interrupt();
                s.resetCoolDown();
            }
        }
        this.move.stop();
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        super.resetQueuedOldSkill();
        this.spr.get_anim().stopWithStateAnims();
        this.spr.get_anim().clearOverlapAnim();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1170210816)) {
            super.setPosPixel(this.backDashX, (this.cy + this.yr) * 24.0 - 1e-06);
        } else {
            var flag: Bool;
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var groundMap: LevelMap = (this._level == null ? null : this._level.map);
                var groundX: Int = this.cx;
                var groundY: Int = this.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                        var slopeX: Int = this.cx;
                        var slopeY: Int = this.cy;
                        flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag && !super.isUnconscious() && this.affects[23].length <= 0 && this.aTarget != null) {
                var aTarget2: Entity = this.aTarget;
                flag2 = aTarget2.life > 0 && !aTarget2.destroyed;
            } else {
                flag2 = false;
            }
            var flag3: Bool;
            if (flag2 && Std.is(this.aTarget, en.Hero) && (cast this.aTarget : en.Hero).isChargingSkill()) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var dir: Int;
                dir = this.dir;
                var dir3: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
                flag3 = dir == dir3;
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3 && this.backDash.isReady() && !this.cd.fastCheck.exists(1170210816) && !this.cd.fastCheck.exists(1939865600)) {
                var aTarget4: Entity;
                aTarget4 = this.aTarget;
                var value: Float;
                if (aTarget4 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (aTarget4 == null) {
                        value2 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var value3: Float;
                        value3 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var value4: Float;
                        value4 = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                flag4 = value <= cast(this.backDashInf.props.triggerDistance, Float);
            } else {
                flag4 = false;
            }
            var flag5: Bool;
            if (flag4) {
                var value5: Float;
                value5 = this.cy - this.aTarget.cy;
                flag5 = (value5 < 0.0 ? -value5 : value5) <= 2.0;
            } else {
                flag5 = false;
            }
            if (flag5) {
                this.backDash.prepare(null);
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        super.cancelVelocities();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "dashing") {
            var oldSkill: OldSkill = super.getOldSkill("thrust1");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "thrust1";
            }
            var thrust: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            thrust.resetCoolDown();
            super.queueAttack(thrust, false, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Duelist.__eclids;
    }
}
