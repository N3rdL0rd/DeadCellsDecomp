// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;

class S_Fly extends en.Mob {
    public static var __eclids: Array<Int> = [59993, 32068, 38538];

    @:s public var attach: tool.FPoint;
    @:s public var wander: tool.FPoint;
    public var flee: OldSkill;
    public var side: Int;
    public var scale: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "S_Fly", dmgTier, lifeTier);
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

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.S_Fly {
        var e: en.mob.S_Fly = new en.mob.S_Fly(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    @:generated public static function preloadGfx(): SpriteLib {
        return Assets.lib.get("atlas/macFly.atlas");
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        return Std.is(e, en.mob.Fly);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/hammerFly.atlas");
        var dpForeground: Int = Const.DP_FOREGROUND;
        super.initSprite(lib, "fly", 0.5, 0.5, dpForeground, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.hammerFly_n));
        this.spr.get_anim().registerStateAnim("fly", 0, 0.5, null);
        this.sprScaleX = this.sprScaleY = 0.7 + Math.random() * 0.10000000000000009;
        super.colorize(3509645, 0.7);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Data.Mob_skill = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !this.cd.has("fleeing");
        var r: Float = inf.radius * 24.0;
        var a: tool.Area = new tool.Area(r, null);
        a.setRelativePos(this, r, -r * 0.3);
        atk.areas.push(a);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null).setSpeed(0.2);
        this.move.stop();
        this.dx *= 0.1;
        this.dy *= 0.1;
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 + this.dir * 25, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.35);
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
        var inf2: Data.Mob_skill = super.getOldSkillInfos("flee");
        this.flee = new OldSkill(inf2.id, this, this.onFlee);
        this.flee.setTimers(inf2.charge, inf2.coolDown, null);
    }

    public override function reduceThreat(source: Entity, loss: Float): Void {
        loss *= 0.2;
        super.reduceThreat(source, loss);
    }

    public function onFlee(r: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setS("fleeing", (1.2 + Math.random() * 1.0000000000000002), false);
        super.cancelVelocities();
        var aTarget: Entity = this.aTarget;
        var a: Float = 3.14 + (aTarget == null ? 0.0 : Math.atan2((aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget.cx + aTarget.xr) * 24.0 - (this.cx + this.xr) * 24.0)) + Math.random() * 0.4 * (Std.random(2) * 2 - 1);
        var s: Float = 0.35 + Math.random() * 0.15000000000000002;
        super.bump(Math.cos(a) * s, Math.sin(a) * s, null);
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
                var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        if (dist < (cast Const.value0("DetectRange")) * 0.6) {
            return this.sightCheck(e);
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
        if (this.aTarget != null && !super.hasSkillCharging() && !this.cd.hasSetS("fxTailLine", 0.05, false)) {
            if (this.cd.has("fleeing")) {
                this._level.fx.tailLine(this, 5075891, 0.5, 1.0, null);
            } else {
                this._level.fx.tailLine(this, 16711680, 0.5, 1.0, null);
            }
        }
    }

    public override function onAttackTargetChange(old: Entity): Void {
        super.onAttackTargetChange(old);
        if (this.aTarget != null) {
            for (e in this._team.asMobs) {
                var flag: Bool;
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
                    e.addThreat(this.aTarget, (cast Const.value0("DetectThreat")) / 30.0, cast Const.value1("DetectThreat"));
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

    public override function onDie(): Void {
        super.onDie();
        for (e in this._team.asMobs) {
            if (e != this && e.type == this.type && e.aTarget != null) {
                (cast e : en.mob.S_Fly).tryToFlee();
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        for (e in this._team.asMobs) {
            if (e != this && e.type == this.type && e.aTarget != null && Std.random(100) < 25) {
                (cast e : en.mob.S_Fly).tryToFlee();
            }
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function behaviourAi(): Void {
        if (super.hasSkillCharging()) {
            this.dx *= 0.3;
            this.dy *= 0.3;
            return;
        }
        if (this.aTarget != null) {
            if (!this.cd.has("fleeing") && super.lookAtDelayed(this.aTarget)) {
                if (!this.cd.has("sideSwitch")) {
                    var cd2: tool.Cooldown = this.cd;
                    var cd3: tool.Cooldown = this.cd;
                    cd2.setF("sideSwitch", (2.0 + Math.random()) * cd3.baseFps, false);
                    this.side = Std.random(2) * 2 - 1;
                }
                super.get_mvFly().speed = super.getMoveSpeedMul();
                var aTarget4: Entity = this.aTarget;
                var aTarget2: Entity = this.aTarget;
                this.move.gotoPixel((aTarget4.cx + aTarget4.xr) * 24.0 + this.side * 25, (aTarget2.cy + aTarget2.yr) * 24.0 - (20.0 + Math.random() * 10.0));
            }
            if (this.cd.has("fleeing")) {
                var aTarget5: Entity = this.aTarget;
                var a: Float = 3.14 + (aTarget5 == null ? 0.0 : Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0)) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                var d: Float = (4.0 + Math.random() * 3.0) * 24.0;
                var moveSpeedMul: Float = super.getMoveSpeedMul();
                super.get_mvFly().speed = 0.7 * moveSpeedMul;
                var move: tool.AutoMove;
                move = this.move;
                var aTarget6: Entity = this.aTarget;
                var offsetX: Float = (aTarget6.cx + aTarget6.xr) * 24.0 + Math.cos(a) * d;
                var aTarget3: Entity = this.aTarget;
                move.gotoPixel(offsetX, (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 + Math.sin(a) * d);
            }
        } else {
            if (this.attach == null) {
                this.attach = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                this.cd.unset("wander");
            }
            if (!this.cd.has("wander")) {
                var cd4: tool.Cooldown = this.cd;
                var cd5: tool.Cooldown = this.cd;
                cd4.setF("wander", (1.5 + Math.random() * 1.5) * cd5.baseFps, false);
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
                super.setDirDelayed(((this.cx + this.xr) * 24.0 < this.wander.x ? 1 : -1));
            }
            var moveSpeedMul2: Float = super.getMoveSpeedMul();
            super.get_mvFly().speed = 0.3 * moveSpeedMul2;
            this.move.gotoPixel(this.wander.x, this.wander.y);
            this.dx += Math.random() * 0.02 * (Std.random(2) * 2 - 1);
            this.dy += Math.random() * 0.02 * (Std.random(2) * 2 - 1);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flyRadius: Int = 24;
        for (e in this._level.getEntities(en.mob.S_Fly)) {
            var flag: Bool;
            if (e != this && !e.destroyed) {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                flag = distSq <= 36.0;
            } else {
                flag = false;
            }
            if (flag) {
                var d: Float;
                if (e == null) {
                    d = 99999.0;
                } else {
                    var xPx: Float = (this.cx + this.xr) * 24.0;
                    var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var eX: Float = (e.cx + e.xr) * 24.0;
                    var eCenterY: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    d = (xPx - eX) * (xPx - eX) + (centerY - eCenterY) * (centerY - eCenterY);
                }
                var r: Int = flyRadius * 2;
                if (r * r >= d) {
                    var a: Float = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                    var base: Float = 0.04 * (r - Math.sqrt(d)) / 24.0;
                    this.dx -= Math.cos(a) * base * 0.5;
                    e.dx += Math.cos(a) * base * 0.5;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_Fly.__eclids;
    }
}
