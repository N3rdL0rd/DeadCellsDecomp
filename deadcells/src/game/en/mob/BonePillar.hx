// This file has been completely decompiled.
package en.mob;

import libs.heaps.slib.AnimManager;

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
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public var frontShootX(get, never): Float;
    public function get_frontShootX(): Float {
        return this.getFootX() + this.dir * 30;
    }

    public var frontShootY(get, never): Float;
    public function get_frontShootY(): Float {
        return this.getFootY() - 54.0;
    }

    public var backShootX(get, never): Float;
    public function get_backShootX(): Float {
        return this.getFootX() - this.dir * 30;
    }

    public var backShootY(get, never): Float;
    public function get_backShootY(): Float {
        return this.getFootY() - 28.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/bonePillar.atlas"), "bonePillarIdle", 0.5, 1.0, null, true, null, null);
        this.spr.anim.registerStateAnim("bonePillarIdle", 0, 0.5, null);
    }

    public override function behaviourAi(): Void {
        if (this.nemesisTarget != null) {
            super.setAttackTarget(this.nemesisTarget);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Data.Mob_skill = super.getOldSkillInfos("shoot");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast Const.value0("DetectRange"), 10.0, null, null, true);
        atk.dynOnChargeStart = () -> {
        var aTarget: Entity = this.aTarget;
        this.atkDir = (aTarget == null ? this.dir : ((this.getFootX() > aTarget.getFootX()) ? -1 : 1));
        var animStr: String;
        if (this.atkDir == this.dir) {
            animStr = inf.chargeAnim;
        } else {
            animStr = StringTools.replace(inf.chargeAnim, "Right", "Left");
        }
        var play: libs.heaps.slib.AnimManager = this.spr.anim.play(animStr, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var animStr: String = (this.atkDir == this.dir ? inf.execAnim : StringTools.replace(inf.execAnim, "Right", "Left"));
        var play: libs.heaps.slib.AnimManager = this.spr.anim.play(animStr, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnExecute = function(d: Float): Void {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        a.onHit = function(f2: Entity, t: Entity) {
            t.cd.setF("arrowHit" + this.__uid, t.cd.baseFps, false);
        };
        var ang: Float = (this.atkDir == 1 ? 0.0 : Math.PI);
        var startX: Float = (this.atkDir == this.dir ? this.frontShootX : this.backShootX);
        var startY: Float = (this.atkDir == this.dir ? this.frontShootY : this.backShootY);
        var b: en.bu.FireBall = new en.bu.FireBall(this, a, ang, 0.5);
        b.init();
        b.initOrigin(startX, startY);
        b.maxDist = (cast Const.value0("ShootRange")) * 2.0 * 24.0;
        b.tail = en.BulletTail.Line(16711680, 1.0, null);
        b.sprScaleX = b.sprScaleY = 0.5;
        b.canHit = (f2: Entity) -> !f2.cd.has("arrowHit" + this.__uid);
        this._level.fx.shoot(startX, startY, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16711680);
        return;
    };
        atk.dynNeedFacing = () -> false;
    }

    public override function inDetectArea(e: Entity): Bool {
        var d: Float = cast Const.value0("DetectRange");
        var dist: Float;
        if (e == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (e == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        return dist <= d;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BonePillar.__eclids;
    }
}
