// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Bresenham;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class Demon extends en.Mob {
    public static var __eclids: Array<Int> = [47246, 32068, 38538];

    @:s public var isFlying: Bool;
    @:s public var flyTo: tool.CPoint;
    public var flySkill: OldSkill;
    public var flyInfos: Rows.MobSkillRow;
    public var onFront: Bool;
    public var yFlightOff: Float;
    @:s public var remainingShots: Int = 0;
    public var hoverSprYOffset: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Demon", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        this.isFlying = false;
        this.flyTo = new tool.CPoint(this.cx, this.cy);
        super.setAffectResist(88, 1.0);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Demon {
        var e: en.mob.Demon = new en.mob.Demon(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.yFlightOff = 0.0;
        var get2: SpriteLib = Assets.lib.get("atlas/Demon.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Demon0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (!flag) {
            return this.isUnconscious();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap: LevelMap;
        var n: LevelMap;
        var arg0Cx: Int;
        var n2: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var cx: LevelMap;
        var cx2: Int;
        var cy2: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var cx = (this._level == null ? null : this._level.map); var cx2 = this.cx; var cy2 = this.cy; cx2 >= 0 && cx2 < cx.wid && cy2 >= 0 && cy2 < cx.hei && cx.collisions[cx2 + cy2 * cx.wid] & 512 != 0; });
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walkB", 3, null, () -> this.dy + this.bdy < -0.05);
        this.spr.get_anim().registerStateAnim("walkC", 2, null, () -> this.dy + this.bdy > 0.05);
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("*", "atkALoad", "idleAtkALoad", null, null, null);
        this.spr.get_anim().registerTransition("atkA", "*", "atkAIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("*", "atkBLoad", "idleAtkBLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "*", "atkBIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("*", "atkCLoad", "idleAtkCLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkC", "*", "atkCIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("land", "*", "rise", cast 2, null, null);
        this.spr.get_anim().registerTransition("stun", "*", "stunIdle", 1.5, null, null);
        this.sprScaleX = this.sprScaleY = 0.55 + Math.random() * 0.04999999999999993;
        this.onFront = false;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !this.cd.fastCheck.exists(-2042626048);
        atk.addFrontRect(inf.radius, 3.0, 0.75, null, null);
        atk.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnExecute = (this_) -> {
        this.bump(this.dir * cast(inf.props.bump, Float), 0.0, null);
        var oldSkill: OldSkill = this.getOldSkill("chain1");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "chain1";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this._infos == null) {
            var row: Rows.MobRow = Data.mob.byId.get(this.type);
            this._infos = row;
        }
        cd2._setF(-2042626048, cast(this._infos.props.delay, Float) * cd3.baseFps, false);
        return;
    };
        atk.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("fxDemonAtkB/fxDemonAtkB", (((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)) + this.dir * 20), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)), this.dir, (this.sprScaleX + this.sprScaleY) * 0.5, atk.getCastSpeed(), null);
        return;
    };
        atk.dynOnTouchEntity = (this_) -> {
        if (tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_).isSuccess()) {
            this_.bump(this.dir * cast(inf.props.bump, Float), 0.0, null);
        }
        return;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("chain1");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(inf1.radius, 3.0, 0.75, null, null);
        atk1.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null);
        return;
    };
        atk1.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("fxDemonAtkC/fxDemonAtkC", (((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)) + this.dir * 20), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)), this.dir, (this.sprScaleX + this.sprScaleY) * 0.5, atk1.getCastSpeed(), null);
        return;
    };
        atk1.dynOnExecute = function(this_): Void { this.bump(this.dir * cast(inf1.props.bump, Float), 0.0, null); };
        atk1.dynOnTouchEntity = (inf) -> {
        tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        if (this.queuedOldSkill == null) {
            var oldSkill: OldSkill = this.getOldSkill("chain2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "chain2";
            }
            this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), true, null);
        }
        return;
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("chain2");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(inf2.radius, 3.0, 0.75, null, null);
        atk2.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        atk2.playChargeSfx(null, null);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null);
        return;
    };
        atk2.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("fxDemonAtkB/fxDemonAtkB", (((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)) + this.dir * 20), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)), this.dir, (this.sprScaleX + this.sprScaleY) * 0.5, atk2.getCastSpeed(), null);
        return;
    };
        atk2.dynOnExecute = function(this_): Void { this.bump(this.dir * cast(inf2.props.bump, Float), 0.0, null); };
        atk2.dynOnTouchEntity = (inf) -> {
        tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        if (this.queuedOldSkill == null) {
            var oldSkill: OldSkill = this.getOldSkill("chain1");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "chain1";
            }
            this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), true, null);
        }
        return;
    };
        this.remainingShots = 0;
        var a: tool.Area = new tool.Area((cast 11) * 24.0 - 60.0, cast 96);
        a.setRelativePos(this, (cast 11) * 24.0 * 0.5 + 60.0, 48.0);
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("airShoot");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.canUse = () -> this.isFlying && !this.cd.fastCheck.exists(-2040528896) && this.remainingShots > 0;
        atk3.areas.push(a);
        atk3.dynOnAttackAnim = () -> {
        atk3.playChargeSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        this.lookAt(this.aTarget);
        return;
    };
        atk3.dynOnChargeStart = () -> {
        var value: Float;
        var value2: Float;
        var flag: Bool;
        var value3: Float;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47246) : Array<en.mob.Demon>)) {
            if (e != this && e.life > 0 && !e.destroyed) {
                if (e == null) {
                    value = 99999.0;
                } else {
                    if (e == null) {
                        value2 = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var value4: Float = this.cx + this.xr - (e.cx + e.xr);
                        var value5: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                        value2 = value4 * value4 + value5 * value5;
                    }
                    value = Math.sqrt(value2);
                }
                flag = value <= 8.0;
            } else {
                flag = false;
            }
            if (flag) {
                e.remainingShots = 0;
                var eCd: tool.Cooldown = e.cd;
                eCd._setF(-2040528896, cast(inf3.props.lock, Float) * e.cd.baseFps, false);
            }
        }
        return;
    };
        atk3.dynOnExecute = (inf) -> {
        var value6: Float;
        this.remainingShots--;
        if (this.remainingShots <= 0) {
            this.cd._unsetK(-2038431744);
        }
        atk3.playReleaseSfx(null, null);
        var aTarget: Entity = this.aTarget;
        value6 = (aTarget == null ? 0.0 : Math.atan2((aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget.cx + aTarget.xr) * 24.0 - (this.cx + this.xr) * 24.0));
        var value7: Float = (this.dir == 1 ? 0.0 : 3.14);
        var propsAng: Float = cast(inf3.props.ang, Float);
        var value8: Float = value7;
        var value9: Float = value6;
        while (value9 < -3.141592653589793) {
            value9 += 6.283185307179586;
        }
        while (value9 > 3.141592653589793) {
            value9 -= 6.283185307179586;
        }
        var angA: Float = value9;
        var angB: Float = value8;
        while (angB < -3.141592653589793) {
            angB += 6.283185307179586;
        }
        while (angB > 3.141592653589793) {
            angB -= 6.283185307179586;
        }
        var value10: Float = angA - angB;
        while (value10 < -3.141592653589793) {
            value10 += 6.283185307179586;
        }
        while (value10 > 3.141592653589793) {
            value10 -= 6.283185307179586;
        }
        var ang: Float = (propsAng < value10 ? value7 + propsAng : (value10 < -propsAng ? value7 - propsAng : value6));
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
        var b: en.bu.FireBall = new en.bu.FireBall(this, atk, ang, cast(inf3.props.speed, Float));
        b.init();
        b.setPosPixel((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5);
        this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(16711680, 1.0, null);
        b.sprScaleX = b.sprScaleY = 0.5;
        b.onBlock = (this_) -> this._level.fx.deflagration((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 26.400000000000002, 16777088, 16739328);
        b.onBulletHit = function(entity: Entity, __lam1: tool.atk.AttackData): Void {
            if (__lam1.isSuccess()) {
                this._level.fx.deflagration((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 26.400000000000002, 16777088, 16739328);
            }
        };
        this._level.fx.shoot(this.get_shootX(), this.get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16711680);
        atk = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
        var b1: en.bu.FireBall = new en.bu.FireBall(this, atk, ang, cast(inf3.props.speed, Float) - 0.1);
        b1.init();
        b1.setPosPixel((b1.cx + b1.xr) * 24.0, (b1.cy + b1.yr) * 24.0 - b1.hei * 0.5 + 22.0);
        this._level.fx.playAnimOld("shot", (b1.cx + b1.xr) * 24.0, (b1.cy + b1.yr) * 24.0 - b1.hei * 0.5, this.dir, null, null, null);
        b1.maxDist = (cast 11) * 24.0;
        b1.tail = en.BulletTail.Line(16711680, 1.0, null);
        b1.sprScaleX = b1.sprScaleY = 0.5;
        b1.onBlock = (this_) -> this._level.fx.deflagration((b1.cx + b1.xr) * 24.0, (b1.cy + b1.yr) * 24.0 - b1.hei * 0.5, 26.400000000000002, 16777088, 16739328);
        b1.onBulletHit = (b, e) -> {
        if (e.isSuccess()) {
            this._level.fx.deflagration((b1.cx + b1.xr) * 24.0, (b1.cy + b1.yr) * 24.0 - b1.hei * 0.5, 26.400000000000002, 16777088, 16739328);
        }
        return;
        };
        this._level.fx.shoot(this.get_shootX(), this.get_shootY(), Math.atan2(b1.dy + b1.bdy, b1.dx + b1.bdx), 16711680);
        return;
    };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("fly");
        var s: OldSkill = super.createOldSkill(inf4.id, null);
        this.flyInfos = inf4;
        this.flySkill = s;
        s.setTimers(inf4.charge, inf4.coolDown, null);
        s.useSoundsFromMob(inf4);
        s.dynOnChargeStart = () -> {
        var value: Float;
        var value11: Float;
        var flag: Bool;
        var value12: Float;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47246) : Array<en.mob.Demon>)) {
            if (e != this && e.life > 0 && !e.destroyed) {
                if (e == null) {
                    value = 99999.0;
                } else {
                    if (e == null) {
                        value11 = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var value13: Float = this.cx + this.xr - (e.cx + e.xr);
                        var value14: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                        value11 = value13 * value13 + value14 * value14;
                    }
                    value = Math.sqrt(value11);
                }
                flag = value <= 12.0;
            } else {
                flag = false;
            }
            if (flag) {
                var eCd: tool.Cooldown = e.cd;
                eCd._setF(-2036334592, cast(inf4.props.lock, Float) * e.cd.baseFps, false);
            }
        }
        this.cd._unsetK(-2038431744);
        s.playChargeSfx(null, null);
        return;
    };
        s.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 10795474); };
        s.dynOnExecute = (inf) -> {
        this.startFlight();
        if (this.aTarget == null) {
            this.bump(0.0, -cast(inf4.props.bump, Float), null);
        } else {
            var aTarget: Entity = this.aTarget;
            this.bump(cast(s.data, Int) * (aTarget == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1)) * 0.15, -cast(inf4.props.bump, Float), null);
        }
        this.lockAiS(inf4.lockAiAfter);
        s.playReleaseSfx(null, null);
        return;
    };
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        var flag: Bool;
        if (this.isFlying) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            flag = !(levelMap.hasColl(cx2, cy2));
        } else {
            flag = false;
        }
        if (flag && a.dmgType == DamageType.Physical) {
            var r: Float = super.getDiminishingFactor(59, 3, 6, null);
            super.setAffectS(8, r);
            super.bump(-0.2 * a.dirSourceToTarget(), 0.0, null);
            if (r > 0.0) {
                this.stopFlight(false);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        {
            var spr2: HSprite = this.spr;
            spr2.y += this.yFlightOff;
            var levelMap: LevelMap;
        }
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
        if (!flag || super.isUnconscious()) {
            this.yFlightOff += (0.0 - this.yFlightOff) * 0.25;
        } else {
            this.yFlightOff += (-18.0 - this.yFlightOff) * 0.1;
        }
        var anim: AnimManager = this.spr.get_anim();
        var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
        var flag2: Bool;
        if (group != "idle") {
            var anim2: AnimManager = this.spr.get_anim();
            var group2: String = (!anim2.destroyed && anim2.stack.length > 0 ? anim2.stack[0].group : null);
            flag2 = group2.substring(0, 4) == "walk";
        } else {
            flag2 = true;
        }
        if (flag2) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            if (!cd2._hasSetF(-2034237440, cast(this._infos.props.speed, Float) * 2.0 * cd3.baseFps, false)) {
                var gameTw2: Tweenie;
                gameTw2 = this._level.game.tw;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var _tween: Tween;
                _tween = gameTw2.create_(function(): Dynamic { return this.hoverSprYOffset; }, function(_setV: Dynamic): Void { this.hoverSprYOffset = cast(_setV, Float); }, null, 5.0, TType.TEase, cast(this._infos.props.speed, Float) * 1000.0);
                _tween.onEnd = function() {
        var gameTw: Tweenie = this._level.game.tw;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        gameTw.create_(function(): Dynamic { return this.hoverSprYOffset; }, function(_setV: Dynamic): Void { this.hoverSprYOffset = cast(_setV, Float); }, null, -5.0, TType.TEase, cast(this._infos.props.speed, Float) * 1000.0);
    };
            }
            var spr3: HSprite = this.spr;
            spr3.y -= this.hoverSprYOffset;
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (!this.elite && Std.is(e, en.Hero) && !this.cd._hasSetF(-2032140288, 1.2 * this.cd.baseFps, false) && this.isFlying) {
            var r: Float = super.getDiminishingFactor(59, 3, 6, null);
            super.setAffectS(8, r);
            if (r > 0.0) {
                this.stopFlight(false);
            }
        }
    }

    public function startFlight(): Void {
        this.onFront = true;
        super.setDepth(Const.DP_FOREGROUND);
        this.dx *= 0.2;
        this.dy *= 0.2;
        this.isFlying = true;
        this.hasGravity = false;
        this.collisionMode = CollisionMode.None;
        this.frict = cast(this.flyInfos.props.frict, Float);
        this.flySkill.startCooldown(null);
    }

    public function stopFlight(safely: Bool): Void {
        this.remainingShots = 0;
        this.isFlying = false;
        this.hasGravity = true;
        this.collisionMode = CollisionMode.Normal;
        this.frict = 0.3;
        this.fallStartY = (this.cy + this.yr) * 24.0;
        if (safely) {
            super.setAffectS(63, 3.0);
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        var flag: Bool;
        if (!super.inDetectArea(e)) {
            var value: Float = this.cx - e.cx;
            if ((value < 0.0 ? -value : value) <= 2.0 && e.cy >= this.cy - 8 && this.cy + 8 >= e.cy) {
                var value2: Float;
                value2 = this.cy - e.cy;
                flag = (value2 < 0.0 ? -value2 : value2) >= 3.0;
            } else {
                flag = false;
            }
        } else {
            flag = true;
        }
        var roomAt: Room;
        if (!flag) {
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
        } else {
            return true;
        }
        var roomAt2: Room;
        if (e._level == null) {
            roomAt2 = null;
        } else {
            var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
            roomAt2 = levelMap2.getRoomAt(e.cx, e.cy);
        }
        var value3: Float;
        if (roomAt == roomAt2) {
            if (e == null) {
                value3 = 99999.0;
            } else {
                var value4: Float;
                if (e == null) {
                    value4 = 99999.0;
                } else {
                    var value5: Float;
                    value5 = this.cx + this.xr - (e.cx + e.xr);
                    var value6: Float;
                    value6 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    value4 = value5 * value5 + value6 * value6;
                }
                value3 = Math.sqrt(value4);
            }
        } else {
            return false;
        }
        return value3 <= (this.affects[33].length > 0 ? 5.0 : 9.0);
    }

    public function searchShootSpot(minDist: Int, maxDist: Int, searchDir: Int): Bool {
        var d: Int = maxDist;
        while (true) {
            var flag: Bool;
            if (minDist < d) {
                var allowSlope = false;
                var spot:Null<Int> = null;
                var caster:Entity = this;
                var aTarget2: Entity = this.aTarget;
                var n: Int = aTarget2.cx + searchDir * d;
                var aTarget3: Entity = this.aTarget;
                var n2: Int = aTarget3.cy - 3;
                var aTarget4: Entity = this.aTarget;
                var cx: Int = aTarget4.cx;
                var aTarget5: Entity = this.aTarget;
                var cy: Int = aTarget5.cy;
                var levelMap: LevelMap = ((this : en.mob.Demon)._level == null ? null : (this : en.mob.Demon)._level.map);
                var flag2: Bool;
                if (levelMap == null) {
                    flag2 = true;
                } else {
                    var levelMap2: LevelMap = ((this : en.mob.Demon)._level == null ? null : (this : en.mob.Demon)._level.map);
                    var levelMap3: LevelMap;
                    var flag3: Bool;
                    if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei && (!levelMap2.hasColl(n, n2) || levelMap2.collisions[n + n2 * levelMap2.wid] & 4 != 0))) {
                        if (allowSlope) {
                            if ((this : en.mob.Demon)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : en.mob.Demon)._level.map;
                            }
                            if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                                if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n, n2 + 1)) {
                                        var rpAbove = n2 - 1;
                                        flag3 = n >= 0 && n < levelMap3.wid && rpAbove >= 0 && rpAbove < levelMap3.hei && levelMap3.collisions[n + rpAbove * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag3 = true;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else flag3 = true;
                    if (!flag3) {
                        if (spot != null) {
                            var levelMap4: LevelMap = ((this : en.mob.Demon)._level == null ? null : (this : en.mob.Demon)._level.map);
                            var spot2: Int = cast(spot, Int);
                            var n3: Int = n + n2 * levelMap4.wid;
                            if (n3 >= levelMap4.fastSpots.length) {
                                flag2 = false;
                            } else {
                                var fastSpot: SpotFlags = levelMap4.fastSpots[n3];
                                var flag4: Bool;
                                if (fastSpot != null && (31 < spot2 ? fastSpot.high : fastSpot.low) & 1 << spot2 != 0) { flag4 = true; } else { flag4 = false; }
                                flag2 = flag4;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                }
                var flag5: Bool;
                if (flag2) {
                    var levelMap5: LevelMap = ((this : en.mob.Demon)._level == null ? null : (this : en.mob.Demon)._level.map);
                    var flag6: Bool;
                    if (levelMap5 == null) {
                        flag6 = true;
                    } else {
                        var levelMap6: LevelMap = ((this : en.mob.Demon)._level == null ? null : (this : en.mob.Demon)._level.map);
                        var levelMap7: LevelMap;
                        var flag7: Bool;
                        if (!(cx >= 0 && cx < levelMap6.wid && cy >= 0 && cy < levelMap6.hei && (!levelMap6.hasColl(cx, cy) || levelMap6.collisions[cx + cy * levelMap6.wid] & 4 != 0))) {
                            if (allowSlope) {
                                if ((this : en.mob.Demon)._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = (this : en.mob.Demon)._level.map;
                                }
                                if (cx >= 0 && cx < levelMap7.wid && cy >= 0 && cy < levelMap7.hei) {
                                    if (levelMap7.collisions[cx + cy * levelMap7.wid] & 8 != 0) {
                                        if (levelMap7.hasColl(cx, cy + 1)) {
                                            var rpAbove3 = cy - 1;
                                            flag7 = cx >= 0 && cx < levelMap7.wid && rpAbove3 >= 0 && rpAbove3 < levelMap7.hei && levelMap7.collisions[cx + rpAbove3 * levelMap7.wid] & 512 != 0;
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else flag7 = true;
                        if (!flag7) {
                            if (spot != null) {
                                var levelMap8: LevelMap = ((this : en.mob.Demon)._level == null ? null : (this : en.mob.Demon)._level.map);
                                var spot3: Int = cast(spot, Int);
                                var n4: Int = cx + cy * levelMap8.wid;
                                if (n4 >= levelMap8.fastSpots.length) {
                                    flag6 = false;
                                } else {
                                    var fastSpot2: SpotFlags = levelMap8.fastSpots[n4];
                                    var flag8: Bool;
                                    if (fastSpot2 != null && (31 < spot3 ? fastSpot2.high : fastSpot2.low) & 1 << spot3 != 0) { flag8 = true; } else { flag8 = false; }
                                    flag6 = flag8;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = true;
                        }
                    }
                    flag5 = !flag6;
                } else {
                    flag5 = true;
                }
                var flag9: Bool;
                if (flag5) {
                    flag9 = false;
                } else {
                    var n5: Int = cy - n2;
                    var n6: Int = cx - n;
                    var n7: Int = (n5 < 0 ? -n5 : n5);
                    var n8: Int = (n6 < 0 ? -n6 : n6);
                    var flag10: Bool = n7 > n8;
                    if (flag10) {
                        var n9: Int = n;
                        n = n2;
                        n2 = n9;
                        var cx2: Int = cx;
                        cx = cy;
                        cy = cx2;
                    }
                    if (cx < n) {
                        var n10: Int = n;
                        n = cx;
                        cx = n10;
                        var n11: Int = n2;
                        n2 = cy;
                        cy = n11;
                    }
                    var n12: Int = cx - n;
                    var n13: Int = cy - n2;
                    var n14: Int = (n13 < 0 ? -n13 : n13);
                    var n15: Int = Math.floor(n14);
                    var n16: Int = Math.floor(n12 / 2.0);
                    var n17: Int = n2;
                    var n18: Int = (n2 < cy ? 1 : -1);
                    var flag11: Bool = true;
                    if (flag10) {
                        for (i in n...(cx + 1)) {
                            var levelMap9: LevelMap = (caster._level == null ? null : caster._level.map);
                            var flag12: Bool;
                            if (levelMap9 == null) {
                                flag12 = true;
                            } else {
                                var levelMap10: LevelMap = (caster._level == null ? null : caster._level.map);
                                var levelMap11: LevelMap;
                                var flag13: Bool;
                                if (!(n17 >= 0 && n17 < levelMap10.wid && i >= 0 && i < levelMap10.hei && (!levelMap10.hasColl(n17, i) || levelMap10.collisions[n17 + i * levelMap10.wid] & 4 != 0))) {
                                    if (allowSlope) {
                                        if (caster._level == null) {
                                            levelMap11 = null;
                                        } else {
                                            levelMap11 = caster._level.map;
                                        }
                                        if (n17 >= 0 && n17 < levelMap11.wid && i >= 0 && i < levelMap11.hei) {
                                            if (levelMap11.collisions[n17 + i * levelMap11.wid] & 8 != 0) {
                                                if (levelMap11.hasColl(n17, i + 1)) {
                                                    var rpAbove5 = i - 1;
                                                    flag13 = n17 >= 0 && n17 < levelMap11.wid && rpAbove5 >= 0 && rpAbove5 < levelMap11.hei && levelMap11.collisions[n17 + rpAbove5 * levelMap11.wid] & 512 != 0;
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else flag13 = true;
                                if (!flag13) {
                                    if (spot != null) {
                                        var levelMap12: LevelMap = (caster._level == null ? null : caster._level.map);
                                        var spot4: Int = cast(spot, Int);
                                        var n19: Int = n17 + i * levelMap12.wid;
                                        if (n19 >= levelMap12.fastSpots.length) {
                                            flag12 = false;
                                        } else {
                                            var fastSpot3: SpotFlags = levelMap12.fastSpots[n19];
                                            var flag14: Bool;
                                            if (fastSpot3 != null && (31 < spot4 ? fastSpot3.high : fastSpot3.low) & 1 << spot4 != 0) { flag14 = true; } else { flag14 = false; }
                                            flag12 = flag14;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else {
                                    flag12 = true;
                                }
                            }
                            if (!flag12) {
                                flag11 = false;
                                break;
                            }
                            var n20: Int = n16 - n15;
                            n16 = n20;
                            if (n20 < 0) {
                                n17 += n18;
                                n16 += n12;
                            }
                        }
                    } else {
                        for (i2 in n...(cx + 1)) {
                            var levelMap13: LevelMap = (caster._level == null ? null : caster._level.map);
                            var flag15: Bool;
                            if (levelMap13 == null) {
                                flag15 = true;
                            } else {
                                var levelMap14: LevelMap = (caster._level == null ? null : caster._level.map);
                                var levelMap15: LevelMap;
                                var flag16: Bool;
                                if (!(i2 >= 0 && i2 < levelMap14.wid && n17 >= 0 && n17 < levelMap14.hei && (!levelMap14.hasColl(i2, n17) || levelMap14.collisions[i2 + n17 * levelMap14.wid] & 4 != 0))) {
                                    if (allowSlope) {
                                        if (caster._level == null) {
                                            levelMap15 = null;
                                        } else {
                                            levelMap15 = caster._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap15.wid && n17 >= 0 && n17 < levelMap15.hei) {
                                            if (levelMap15.collisions[i2 + n17 * levelMap15.wid] & 8 != 0) {
                                                if (levelMap15.hasColl(i2, n17 + 1)) {
                                                    var rpAbove7 = n17 - 1;
                                                    flag16 = i2 >= 0 && i2 < levelMap15.wid && rpAbove7 >= 0 && rpAbove7 < levelMap15.hei && levelMap15.collisions[i2 + rpAbove7 * levelMap15.wid] & 512 != 0;
                                                } else {
                                                    flag16 = true;
                                                }
                                            } else {
                                                flag16 = false;
                                            }
                                        } else {
                                            flag16 = false;
                                        }
                                    } else {
                                        flag16 = false;
                                    }
                                } else flag16 = true;
                                if (!flag16) {
                                    if (spot != null) {
                                        var levelMap16: LevelMap = (caster._level == null ? null : caster._level.map);
                                        var spot5: Int = cast(spot, Int);
                                        var n21: Int = i2 + n17 * levelMap16.wid;
                                        if (n21 >= levelMap16.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpot4: SpotFlags = levelMap16.fastSpots[n21];
                                            var flag17: Bool;
                                            if (fastSpot4 != null && (31 < spot5 ? fastSpot4.high : fastSpot4.low) & 1 << spot5 != 0) { flag17 = true; } else { flag17 = false; }
                                            flag15 = flag17;
                                        }
                                    } else {
                                        flag15 = false;
                                    }
                                } else {
                                    flag15 = true;
                                }
                            }
                            if (!flag15) {
                                flag11 = false;
                                break;
                            }
                            var n22: Int = n16 - n15;
                            n16 = n22;
                            if (n22 < 0) {
                                n17 += n18;
                                n16 += n12;
                            }
                        }
                    }
                    flag9 = flag11;
                }
                flag = !flag9;
            } else {
                flag = false;
            }
            if (!flag) {
                break;
            }
            var me: ui.Console = ui.Console.ME;
            var exists: Bool = me.flags.exists("demon");
            if (exists) {
                var level2: pr.Level = this._level;
                var fx2: Fx = level2.fx;
                fx2.markerCase(this.aTarget.cx + searchDir * d, this.aTarget.cy - 3, 16711680, 0.1);
            }
            d--;
        }
        if (minDist < d) {
            var flyTo: tool.CPoint = this.flyTo;
            flyTo.cx = this.aTarget.cx + searchDir * d;
            flyTo.cy = this.aTarget.cy - 3;
            return true;
        }
        return false;
    }

    public override function behaviourAi(): Void {
        var owner = this;
        if (this.isFlying) {
            var flag: Bool;
            if (this.aTarget != null) {
                var aTarget3: Entity = this.aTarget;
                flag = !(aTarget3.life > 0 && !aTarget3.destroyed);
            } else {
                flag = true;
            }
            var all: Array<h2d.col.IPoint>;
            var dh: tool.DecisionHelper<h2d.col.IPoint>;
            var t: h2d.col.IPoint;
            if (flag) {
                if (!this.cd._hasSetF(-2030043136, 5.0 * this.cd.baseFps, false)) {
                    ui.Console.ME.flags.exists("demon");
                    var all = Bresenham.getDisc(this.cx, this.cy, 12);
                    var dh = new tool.DecisionHelper((cast all : Array<h2d.col.IPoint>));
                    for (i in 0...dh.elementsCount) {
                        var flag2: Bool;
                        if (!dh.all[i].out) {
                            var all2: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i];
                            var item2: h2d.col.IPoint = all2.item;
                            var levelMap: LevelMap = (owner._level == null ? null : owner._level.map);
                            var x2: Int = item2.x;
                            var y2: Int = item2.y;
                            var flag3: Bool;
                            if (x2 >= 0 && x2 < levelMap.wid && y2 >= 0 && y2 < levelMap.hei) {
                                flag3 = levelMap.collisions[x2 + y2 * levelMap.wid] & 1 != 0;
                            } else {
                                flag3 = true;
                            }
                            var flag4: Bool;
                            if (!flag3) {
                                flag4 = !(owner._level == null ? null : owner._level.map).hasColl(item2.x, item2.y + 1);
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var levelMap2: LevelMap = (owner._level == null ? null : owner._level.map);
                                var x4: Int = item2.x;
                                var y4: Int = item2.y;
                                var n: Int = y4 + 2;
                                if (x4 >= 0 && x4 < levelMap2.wid && n >= 0 && n < levelMap2.hei) {
                                    flag5 = levelMap2.collisions[x4 + n * levelMap2.wid] & 1 != 0;
                                } else {
                                    flag5 = true;
                                }
                            } else {
                                flag5 = false;
                            }
                            flag2 = !flag5;
                        } else {
                            flag2 = false;
                        }
                        if (flag2) {
                            dh.all[i].out = true;
                        }
                    }
                    for (i2 in 0...dh.elementsCount) {
                        if (!dh.all[i2].out) {
                            var all3: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i2];
                            var item5: h2d.col.IPoint = all3.item;
                            var value = owner.cx + owner.xr;
                            var value2 = owner.cy + owner.yr - 0.020833333333333332 * owner.hei;
                            var value3 = item5.x + 0.5;
                            var value4 = item5.y + 0.5;
                            var all4: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i2];
                            all4.score += -Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4));
                        }
                    }
                    for (i3 in 0...dh.elementsCount) {
                        if (!dh.all[i3].out) {
                            var all5: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i3];
                            var item6: h2d.col.IPoint = all5.item;
                            item6;
                            var all6: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i3];
                            all6.score += Math.random() * 4.0;
                        }
                    }
                    var t = dh.getBest();
                    if (t != null) {
                        var flyTo2: tool.CPoint = this.flyTo;
                        flyTo2.cx = t.x;
                        flyTo2.cy = t.y;
                    } else {
                        ui.Console.ME.flags.exists("demon");
                    }
                }
            } else {
                var flag6: Bool;
                if (this.remainingShots > 0) {
                    flag6 = !this.cd._hasSetF(-2027945984, 0.3 * this.cd.baseFps, false);
                } else {
                    flag6 = false;
                }
                if (flag6) {
                    var aTarget4: Entity = this.aTarget;
                    var searchShootSpot: Bool = this.searchShootSpot(4, 9, -(aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1)));
                    if (!searchShootSpot) {
                        var aTarget2: Entity = this.aTarget;
                        this.searchShootSpot(4, 9, (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)));
                    }
                }
                var flag7: Bool;
                if (this.remainingShots <= 0) {
                    var aTarget5: Entity = this.aTarget;
                    flag7 = aTarget5._level != null && (aTarget5._level == null ? null : aTarget5._level.map) != null && ((aTarget5._level == null ? null : aTarget5._level.map).hasColl(aTarget5.cx, aTarget5.cy + 1) && aTarget5.yr >= (aTarget5._level == null ? null : aTarget5._level.map).getGroundYr(aTarget5.cx, aTarget5.cy, aTarget5.xr, aTarget5.yr) && aTarget5.dy == 0.0 || !aTarget5.ignoreSlopes && Math.abs(aTarget5.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget5._level == null ? null : aTarget5._level.map); var slopeX: Int = aTarget5.cx; var slopeY: Int = aTarget5.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                } else {
                    flag7 = false;
                }
                var flag8: Bool;
                if (flag7) {
                    flag8 = !this.cd._hasSetF(-2038431744, 1.5 * this.cd.baseFps, false);
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    ui.Console.ME.flags.exists("demon");
                    var all = Bresenham.getDisc(this.aTarget.cx, this.aTarget.cy, 6);
                    var dh = new tool.DecisionHelper((cast all : Array<h2d.col.IPoint>));
                    for (i4 in 0...dh.elementsCount) {
                        var flag9: Bool;
                        if (!dh.all[i4].out) {
                            var all7: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i4];
                            var item8: h2d.col.IPoint = all7.item;
                            var levelMap3: LevelMap = (owner._level == null ? null : owner._level.map);
                            var x6: Int = item8.x;
                            var y6: Int = item8.y;
                            var flag10: Bool;
                            if (x6 >= 0 && x6 < levelMap3.wid && y6 >= 0 && y6 < levelMap3.hei) {
                                flag10 = levelMap3.collisions[x6 + y6 * levelMap3.wid] & 1 != 0;
                            } else {
                                flag10 = true;
                            }
                            var flag11: Bool;
                            if (!flag10) {
                                flag11 = !(owner._level == null ? null : owner._level.map).hasColl(item8.x, item8.y - 1);
                            } else {
                                flag11 = false;
                            }
                            var flag12: Bool;
                            if (flag11) {
                                flag12 = !(owner._level == null ? null : owner._level.map).hasColl(item8.x, item8.y + 1);
                            } else {
                                flag12 = false;
                            }
                            var flag13: Bool;
                            if (flag12) {
                                flag13 = !(owner._level == null ? null : owner._level.map).hasColl(item8.x, item8.y + 2);
                            } else {
                                flag13 = false;
                            }
                            var flag14: Bool;
                            if (flag13) {
                                var levelMap4: LevelMap = (owner._level == null ? null : owner._level.map);
                                var x10: Int = item8.x;
                                var y10: Int = item8.y;
                                var n2: Int = y10 + 3;
                                if (x10 >= 0 && x10 < levelMap4.wid && n2 >= 0 && n2 < levelMap4.hei) {
                                    flag14 = levelMap4.collisions[x10 + n2 * levelMap4.wid] & 1 != 0;
                                } else {
                                    flag14 = true;
                                }
                            } else {
                                flag14 = false;
                            }
                            flag9 = !flag14;
                        } else {
                            flag9 = false;
                        }
                        if (flag9) {
                            dh.all[i4].out = true;
                        }
                    }
                    for (i5 in 0...dh.elementsCount) {
                        var flag15: Bool;
                        if (!dh.all[i5].out) {
                            var all8: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i5];
                            var item10: h2d.col.IPoint = all8.item;
                            flag15 = !owner.aTarget.sightCheckCase(item10.x, item10.y, (null:Null<Int>));
                        } else {
                            flag15 = false;
                        }
                        if (flag15) {
                            dh.all[i5].out = true;
                        }
                    }
                    for (i6 in 0...dh.elementsCount) {
                        if (!dh.all[i6].out) {
                            var all9: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i6];
                            var item12: h2d.col.IPoint = all9.item;
                            var levelMap5: LevelMap = (owner._level == null ? null : owner._level.map);
                            var all10: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i6];
                            all10.score += (levelMap5.platformGrid[item12.x + (item12.y + 3) * levelMap5.wid] == owner.aTarget.get_pf() ? 20.0 : 0.0);
                        }
                    }
                    for (i7 in 0...dh.elementsCount) {
                        if (!dh.all[i7].out) {
                            var all11: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i7];
                            var item14: h2d.col.IPoint = all11.item;
                            var all12: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i7];
                            all12.score += (item14.y >= owner.aTarget.cy - 2 && item14.y <= owner.aTarget.cy ? 10.0 : 0.0);
                        }
                    }
                    for (i8 in 0...dh.elementsCount) {
                        if (!dh.all[i8].out) {
                            var all13: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i8];
                            var item16: h2d.col.IPoint = all13.item;
                            var value7 = owner.cx + owner.xr;
                            var value3 = owner.cy + owner.yr - 0.020833333333333332 * owner.hei;
                            var value8 = item16.x + 0.5;
                            var value5 = item16.y + 0.5;
                            var all15: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i8];
                            all15.score += -Math.sqrt((value7 - value8) * (value7 - value8) + (value3 - value5) * (value3 - value5)) * 0.3;
                        }
                    }
                    for (i9 in 0...dh.elementsCount) {
                        if (!dh.all[i9].out) {
                            var all16: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i9];
                            var item18: h2d.col.IPoint = all16.item;
                            var aTarget8: Entity = owner.aTarget;
                            var value9 = aTarget8.cx + aTarget8.xr;
                            var value3 = aTarget8.cy + aTarget8.yr - 0.020833333333333332 * aTarget8.hei;
                            var value10 = item18.x + 0.5;
                            var value5 = item18.y + 0.5;
                            var all17: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i9];
                            all17.score += Math.sqrt((value9 - value10) * (value9 - value10) + (value3 - value5) * (value3 - value5)) > 3.0 ? 2.0 : 0.0;
                        }
                    }
                    for (i10 in 0...dh.elementsCount) {
                        if (!dh.all[i10].out) {
                            var all18: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i10];
                            var item20: h2d.col.IPoint = all18.item;
                            var y15: Int = item20.y;
                            var all19: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i10];
                            all19.score += ((owner._level == null ? null : owner._level.map).getGroundY(item20.x, y15) - y15 <= 3 ? 3.0 : 0.0);
                        }
                    }
                    for (i11 in 0...dh.elementsCount) {
                        if (!dh.all[i11].out) {
                            var all20: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i11];
                            var score: Float = all20.score;
                            var all14: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i11];
                            var item22: h2d.col.IPoint = all14.item;
                            var levelMap6: LevelMap = (owner._level == null ? null : owner._level.map);
                            var x14: Int = item22.x;
                            var y16: Int = item22.y;
                            var n3: Int = y16 + 2;
                            var flag16: Bool;
                            if (x14 >= 0 && x14 < levelMap6.wid && n3 >= 0 && n3 < levelMap6.hei) {
                                flag16 = levelMap6.collisions[x14 + n3 * levelMap6.wid] & 1 != 0;
                            } else {
                                flag16 = true;
                            }
                            var flag17: Bool;
                            if (flag16) {
                                var levelMap7: LevelMap = (owner._level == null ? null : owner._level.map);
                                var platformGrid: Platform = levelMap7.platformGrid[item22.x + (item22.y + 2) * levelMap7.wid];
                                var aTarget9: Entity = owner.aTarget;
                                flag17 = platformGrid == aTarget9.get_pf();
                            } else {
                                flag17 = false;
                            }
                            all20.score = score + (flag17 ? 5.0 : 0.0);
                        }
                    }
                    for (i12 in 0...dh.elementsCount) {
                        if (!dh.all[i12].out) {
                            var all21: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i12];
                            var item23: h2d.col.IPoint = all21.item;
                            item23;
                            var all22: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i12];
                            all22.score += Std.random(3);
                        }
                    }
                    var t = dh.getBest();
                    if (t != null) {
                        var flyTo3: tool.CPoint = this.flyTo;
                        flyTo3.cx = t.x;
                        flyTo3.cy = t.y;
                    } else {
                        ui.Console.ME.flags.exists("demon");
                    }
                }
                var flag18: Bool;
                if (this.remainingShots <= 0) {
                    var aTarget10: Entity = this.aTarget;
                    flag18 = aTarget10.collisionMode == CollisionMode.Ladder || aTarget10.collisionMode == CollisionMode.WallGrab;
                } else {
                    flag18 = false;
                }
                if (flag18) {
                    var flyTo4: tool.CPoint = this.flyTo;
                    var aTarget11: Entity = this.aTarget;
                    flyTo4.cx = this.aTarget.cx - (aTarget11 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget11.cx + aTarget11.xr) * 24.0 ? -1 : 1)) * 2;
                    flyTo4.cy = this.aTarget.cy;
                }
            }
            var flag19: Bool;
            if (this.remainingShots <= 0 && this.aTarget != null) {
                var aTarget12: Entity = this.aTarget;
                var value11:Float;
                if (aTarget12 == null) {
                    value11 = 99999.0;
                } else {
                    var value3:Float;
                    if (aTarget12 == null) {
                        value3 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var value5 = this.cx + this.xr - (aTarget12.cx + aTarget12.xr);
                        var dy = this.cy + this.yr - rpHalf * this.hei - (aTarget12.cy + aTarget12.yr - rpHalf * aTarget12.hei);
                        value3 = value5 * value5 + dy * dy;
                    }
                    value11 = Math.sqrt(value3);
                }
                flag19 = value11 <= 8.0;
            } else {
                flag19 = false;
            }
            var flag20: Bool;
            if (flag19 && super.distToGroundCase() <= 3.0) {
                var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                var cx8: Int = this.cx;
                var cy6: Int = this.cy;
                flag20 = !(levelMap8.hasColl(cx8, cy6));
            } else {
                flag20 = false;
            }
            var flag21: Bool;
            if (flag20) {
                var pf2: Platform = this.aTarget.get_pf();
                var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
                var cx9: Int = this.cx;
                var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                var groundY2: Int = levelMap10.getGroundY(this.cx, this.cy);
                flag21 = pf2 == levelMap9.platformGrid[cx9 + groundY2 * levelMap9.wid];
            } else {
                flag21 = false;
            }
            if (flag21) {
                this.stopFlight(true);
            }
            var flag22: Bool;
            if (this.aTarget == null && super.distToGroundCase() <= 2.0) {
                var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                var cx10: Int = this.cx;
                var cy7: Int = this.cy;
                flag22 = !(levelMap11.hasColl(cx10, cy7));
            } else {
                flag22 = false;
            }
            if (flag22) {
                this.stopFlight(true);
            }
        } else {
            super.behaviourAi();
            if (this.flySkill.isReady() && !this.cd.fastCheck.exists(-2036334592)) {
                var flag23: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (!flag23 && super.distToGroundCase() >= 4.0) {
                    this.dy *= 0.7;
                    this.flySkill.prepare(0);
                } else {
                    var flag24: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    var flag25: Bool;
                    if (flag24 && this.aTarget != null) {
                        var aTarget13: Entity = this.aTarget;
                        var value12: Float;
                        if (aTarget13 == null) {
                            value12 = 99999.0;
                        } else {
                            var value6:Float;
                            if (aTarget13 == null) {
                                value6 = 99999.0;
                            } else {
                                var rpHalf2 = 0.020833333333333332;
                                var value13: Float = this.cx + this.xr - (aTarget13.cx + aTarget13.xr);
                                var value14: Float = this.cy + this.yr - rpHalf2 * this.hei - (aTarget13.cy + aTarget13.yr - rpHalf2 * aTarget13.hei);
                                value6 = value13 * value13 + value14 * value14;
                            }
                            value12 = Math.sqrt(value6);
                        }
                        flag25 = value12 <= cast(this.flyInfos.props.max, Int);
                    } else {
                        flag25 = false;
                    }
                    if (flag25) {
                        var aTarget14: Entity = this.aTarget;
                        var flag26: Bool = aTarget14._level != null && (aTarget14._level == null ? null : aTarget14._level.map) != null && ((aTarget14._level == null ? null : aTarget14._level.map).hasColl(aTarget14.cx, aTarget14.cy + 1) && aTarget14.yr >= (aTarget14._level == null ? null : aTarget14._level.map).getGroundYr(aTarget14.cx, aTarget14.cy, aTarget14.xr, aTarget14.yr) && aTarget14.dy == 0.0 || !aTarget14.ignoreSlopes && Math.abs(aTarget14.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget14._level == null ? null : aTarget14._level.map); var slopeX: Int = aTarget14.cx; var slopeY: Int = aTarget14.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                        var flag27: Bool;
                        if (!flag26) {
                            var aTarget15: Entity = this.aTarget;
                            flag27 = aTarget15.collisionMode == CollisionMode.Ladder || aTarget15.collisionMode == CollisionMode.WallGrab;
                        } else {
                            flag27 = true;
                        }
                        if (flag27 && this.aTarget.get_pf() != super.get_pf()) {
                            this.flySkill.prepare(1);
                        } else {
                            var aTarget16: Entity = this.aTarget;
                            var value15: Float;
                            if (aTarget16 == null) {
                                value15 = 99999.0;
                            } else {
                                var value16: Float;
                                if (aTarget16 == null) {
                                    value16 = 99999.0;
                                } else {
                                    var rpHalf3 = 0.020833333333333332;
                                    var value17: Float = this.cx + this.xr - (aTarget16.cx + aTarget16.xr);
                                    var value18: Float = this.cy + this.yr - rpHalf3 * this.hei - (aTarget16.cy + aTarget16.yr - rpHalf3 * aTarget16.hei);
                                    value16 = value17 * value17 + value18 * value18;
                                }
                                value15 = Math.sqrt(value16);
                            }
                            if (value15 >= 12.0) {
                                this.flySkill.prepare(1);
                            } else {
                                if (!this.cd.fastCheck.exists(-2025848832) && !this.cd.fastCheck.exists(-2040528896)) {
                                    ui.Console.ME.flags.exists("demon");
                                    var rpCd = this.cd;
                                    this.cd._setF(-2025848832, cast(super.getOldSkillInfos("airShoot").props.delay, Float) * rpCd.baseFps, false);
                                    this.flySkill.prepare(-1);
                                    this.remainingShots = cast(super.getOldSkillInfos("airShoot").props.count, Int);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.onFront) {
            this.onFront = false;
            super.setDepth(Const.DP_ROOM_MAIN);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.isFlying && !super.aiLocked() && !super.moveBlocked() && !super.hasSkillCharging()) {
            super.disableRepellingForS(0.3, true);
            if (ui.Console.ME.flags.exists("demon")) {
                this._level.fx.markerCase(this.flyTo.cx, this.flyTo.cy, 65280, 0.2);
            }
            var value: Float = this.cx + this.xr;
            var value2: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var value3: Float = this.flyTo.cx + 0.5;
            var value4: Float = this.flyTo.cy + 0.5;
            if (Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4)) > 1.5) {
                var a: Float;
                a = Math.atan2((this.flyTo.cy + 0.5) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (this.flyTo.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0);
                this.dx += Math.cos(a) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
                this.dy += Math.sin(a) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
            } else {
                this.dx *= 0.8;
                this.dy *= 0.8;
            }
            if (!this.cd._hasSetF(-2023751680, 0.2 * this.cd.baseFps, false)) {
                var dir: Int;
                if (this.aTarget == null) {
                    dir = ((this.cx + this.xr) * 24.0 < (this.flyTo.cx + 0.5) * 24.0 ? 1 : -1);
                } else {
                    var aTarget2: Entity;
                    aTarget2 = this.aTarget;
                    if (aTarget2 == null) {
                        dir = this.dir;
                    } else {
                        dir = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                }
                super.setDirDelayed(dir);
            }
        }
        if (this.isFlying && super.hasSkillCharging()) {
            this.dx *= 0.6;
            this.dy *= 0.6;
        }
        var flag: Bool;
        if (this.isFlying && this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var value5: Float;
            if (aTarget3 == null) {
                value5 = 99999.0;
            } else {
                var value6: Float;
                if (aTarget3 == null) {
                    value6 = 99999.0;
                } else {
                    var value7: Float;
                    value7 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var value8: Float;
                    value8 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    value6 = value7 * value7 + value8 * value8;
                }
                value5 = Math.sqrt(value6);
            }
            flag = value5 <= 22.0;
        } else {
            flag = false;
        }
        if (flag) {
            super.addThreat(this.aTarget, 5.0);
        }
        if (this.isFlying) {
            if (this.affects[15].length > 0) {
                this.stopFlight(false);
            }
        }
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(316669952, 10.0 * this.cd.baseFps, false);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Demon.__eclids;
    }
}
