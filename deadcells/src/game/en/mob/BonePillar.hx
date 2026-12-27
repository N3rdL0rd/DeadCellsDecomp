// This file has been completely decompiled.
package en.mob;

import libs.heaps.slib.AnimManager;
import tool.Cooldown.__ClosureCtx_12498;
class BonePillar extends en.Mob {
    public static var __eclids: Array<Int> = [27408, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BonePillar);

    public var atkDir: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "BonePillar", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 24.0;
        this.onScreenPadding = 350;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.BonePillar {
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
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast 15, 10.0, null, null, true);
        atk.dynOnChargeStart = () -> {
        var aTarget2: Entity = this.aTarget;
        this.atkDir = (aTarget2 == null ? this.dir : (((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0) ? -1 : 1));
        var animStr: String;
        if (this.atkDir == this.dir) {
            animStr = inf.chargeAnim;
        } else {
            animStr = StringTools.replace(inf.chargeAnim, "Right", "Left");
        }
        var play2: libs.heaps.slib.AnimManager = this.spr.get_anim().play(animStr, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var animStr: String = (this.atkDir == this.dir ? inf.execAnim : StringTools.replace(inf.execAnim, "Right", "Left"));
        var play2: libs.heaps.slib.AnimManager = this.spr.get_anim().play(animStr, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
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
        var var4: Float;
        if (e == null) {
            var4 = 99999.0;
        } else {
            var var13: Float;
            if (e == null) {
                var13 = 99999.0;
            } else {
                var var20: Float;
                var20 = this.cx + this.xr - (e.cx + e.xr);
                var var33: Float;
                var33 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var13 = var20 * var20 + var33 * var33;
            }
            var4 = Math.sqrt(var13);
        }
        return var4 <= d;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BonePillar.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.BonePillar.__clid;
    }

    public static function __anon_27558(inf: __ClosureCtx_12498, this_: Float): Void {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; }), (switch (inf) { case __ClosureCtx_12498.Ctx(__param, _): __param; }).power, null);
        a.onHit = function(this_: Entity, f: Entity) {
        var fCd: tool.Cooldown = f.cd;
        var var20: Int = 1690304512 | ((switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; }).__uid & 2097151);
        fCd._setF(var20, f.cd.baseFps, false);
    };
        var atkDir2: Int = (switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; }).atkDir;
        var ang: Float = (atkDir2 == 1 ? 0.0 : Math.PI);
        var atkDir3: Int = (switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; }).atkDir;
        var startX: Float = (atkDir3 == (switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; }).dir ? (switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; }).get_frontShootX() : (switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; }).get_backShootX());
        var atkDir4: Int = (switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; }).atkDir;
        var startY: Float = (atkDir4 == (switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; }).dir ? (switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; }).get_frontShootY() : (switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; }).get_backShootY());
        var b: en.bu.FireBall = new en.bu.FireBall((switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; }), a, ang, 0.5);
        b.init();
        b.initOrigin(startX, startY);
        b.maxDist = (cast 11) * 2.0 * 24.0;
        b.tail = en.BulletTail.Line(16711680, 1.0, null);
        b.sprScaleX = b.sprScaleY = 0.5;
        b.canHit = (this_) -> !this_.cd.fastCheck.exists(1690304512 | ((switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; }).__uid & 2097151));
        (switch (inf) { case __ClosureCtx_12498.Ctx(_, __param): __param; })._level.fx.shoot(startX, startY, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16711680);
    }
}
