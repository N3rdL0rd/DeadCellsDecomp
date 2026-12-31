// This file has been completely decompiled.
package en.mob;

import libs.heaps.slib.AnimManager;
import tool.Cooldown.__ClosureCtx_12498;

class BonePillar extends en.Mob {
    public static var __eclids: Array<Int> = [27408, 32068, 38538];

    public var atkDir: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "BonePillar", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 24.0;
        this.onScreenPadding = 350;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.BonePillar {
        var e: en.mob.BonePillar = new en.mob.BonePillar(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_frontShootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 30;
    }

    public function get_frontShootY(): Float {
        return (this.cy + this.yr) * 24.0 - 54.0;
    }

    public function get_backShootX(): Float {
        return (this.cx + this.xr) * 24.0 - this.dir * 30;
    }

    public function get_backShootY(): Float {
        return (this.cy + this.yr) * 24.0 - 28.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/bonePillar.atlas"), "bonePillarIdle", 0.5, 1.0, null, true, null, null);
        this.spr.get_anim().registerStateAnim("bonePillarIdle", 0, 0.5, null);
    }

    public override function behaviourAi(): Void {
        if (this.nemesisTarget != null) {
            super.setAttackTarget(this.nemesisTarget);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shoot");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast 15, 10.0, null, null, true);
        atk.dynOnChargeStart = () -> {
        var aTarget: Entity = this.aTarget;
        this.atkDir = (aTarget == null ? this.dir : (((this.cx + this.xr) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0) ? -1 : 1));
        var animStr: String;
        if (this.atkDir == this.dir) {
            animStr = inf.chargeAnim;
        } else {
            animStr = StringTools.replace(inf.chargeAnim, "Right", "Left");
        }
        var play: libs.heaps.slib.AnimManager = this.spr.get_anim().play(animStr, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var animStr: String = (this.atkDir == this.dir ? inf.execAnim : StringTools.replace(inf.execAnim, "Right", "Left"));
        var play: libs.heaps.slib.AnimManager = this.spr.get_anim().play(animStr, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnExecute = function(d: Float): Void {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        a.onHit = function(e: Entity, f: Entity) {
            f.cd._setF(1690304512 | (this.__uid & 2097151), f.cd.baseFps, false);
        };
        var ang: Float = (this.atkDir == 1 ? 0.0 : Math.PI);
        var sx: Float = (this.atkDir == this.dir ? this.get_frontShootX() : this.get_backShootX());
        var sy: Float = (this.atkDir == this.dir ? this.get_frontShootY() : this.get_backShootY());
        var b: en.bu.FireBall = new en.bu.FireBall(this, a, ang, 0.5);
        b.init();
        b.initOrigin(sx, sy);
        b.maxDist = (cast 11) * 2.0 * 24.0;
        b.tail = en.BulletTail.Line(16711680, 1.0, null);
        b.sprScaleX = b.sprScaleY = 0.5;
        b.canHit = (e: Entity) -> !e.cd.fastCheck.exists(1690304512 | (this.__uid & 2097151));
        this._level.fx.shoot(sx, sy, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16711680);
        return;
    };
        atk.dynNeedFacing = () -> false;
    }

    public override function inDetectArea(e: Entity): Bool {
        var d: Float = cast 15;
        var value: Float;
        if (e == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (e == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                value3 = this.cx + this.xr - (e.cx + e.xr);
                var value4: Float;
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        return value <= d;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BonePillar.__eclids;
    }
}
