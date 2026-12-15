// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_13460;
class Merman extends en.mob.Archer {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Merman);
    public static var __eclids: Array<Int> = [9590, 57532, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, dmgTier, lifeTier);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Merman {
        var e: en.mob.Merman = new en.mob.Merman(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function getKind(): String {
        return "Merman";
    }

    public override function getLib(): SpriteLib {
        return Assets.lib.get("atlas/Merman.atlas");
    }

    public override function getNormalMap(): h3d.mat.Texture {
        return ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/Merman0_n.png", hxd.res.Image) : hxd.res.Image));
    }

    public override function get_shootX(): Float {
        return super.get_shootX() + 24 * this.dir;
    }

    public override function seeThroughOneWays(e: Entity): Bool {
        var var4: Float = e.cy - this.cy;
        return (var4 < 0.0 ? -var4 : var4) < 3.0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        if (super.hasOldSkill("shoot")) {
            var shootSkill: OldSkill = super.getOldSkill("shoot");
            var shootInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot");
            shootSkill.dynOnExecute = function(__lam0: Float): Void {
                __anon_28284(__ClosureCtx_13460.Ctx(shootSkill, shootInf, this), __lam0);
            };
        }
        if (this.dodge != null) {
            var dodgeInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("dodge");
            this.dodge.dynOnChargeStart = function(): Void {
                this.spr.get_anim().play(dodgeInf.chargeAnim, null, null);
            };
        }
    }

    public override function getCLID(): Int {
        return en.mob.Merman.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Merman.__eclids;
    }

    public static function __anon_28284(shootSkill: __ClosureCtx_13460, shootInf: Float): Void {
        var b: en.bu.FireBall;
        var var22: Float;
        var var49: Float;
        var diffHeight: Float;
        var bCx: Int;
        var bCx2: Float;
        var bXr: Float;
        var var53: Float;
        var bCy: Int;
        var bCy2: Float;
        var bYr: Float;
        var var59: Float;
        var bHei: Float;
        var var67: en.mob.Merman;
        var var29: pr.Level;
        var fx2: Fx;
        var bCx3: Int;
        var bCx4: Float;
        var bXr2: Float;
        var var71: Float;
        var bCy3: Int;
        var bCy4: Float;
        var bYr2: Float;
        var var79: Float;
        var bHei2: Float;
        var var100: en.mob.Merman;
        var var101: pr.Level;
        var fx3: Fx;
        var shootX: Float;
        var shootY: Float;
        var bBdy: Float;
        var var111: Float;
        var bBdx: Float;
        var var116: en.mob.Merman;
        var var117: pr.Level;
        (switch (shootSkill) { case __ClosureCtx_13460.Ctx(__param, _, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }), (switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, __param, _): __param; }).power, null);
        a.onHit = function(shootInf: Entity, this_: Entity) {
        var cdInst: tool.Cooldown.CdInst;
        var this_Cd: tool.Cooldown = this_.cd;
        var var20: Int = 1690304512 | ((switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }).__uid & 2097151);
        var var23: Float = Math.ffloor(this_.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = this_Cd.fastCheck.get(var20);
        if (get2 == null || !(var23 < get2.frames) || !false) {
            if (var23 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    this_Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    this_Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var23;
                } else {
                    cdInst = new tool.Cooldown.CdInst(var20, var23);
                    this_Cd.fastCheck.set(var20, cdInst);
                    this_Cd.cdList.push(cdInst);
                }
            }
        }
    };
        var ang: Float = ((switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }).dir == 1 ? 0.0 : 3.14);
        var var39: Int = ((switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }).elite ? 2 : 1);
        for (i in 0...var39) {
            b = new en.bu.FireBall((switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }), a, ang, 0.5);
            b.init();
            var22 = i * 22;
            if ((switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }).elite) {
                var49 = 8.0 * (1.0 + ((switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }).sprScaleY - 1.0) * 4.0);
            } else {
                var49 = 0.0;
            }
            diffHeight = var22 - var49;
            bCx = b.cx;
            bCx2 = b.cx;
            bXr = b.xr;
            var53 = bCx2 + b.xr;
            bCy = b.cy;
            bCy2 = b.cy;
            bYr = b.yr;
            var59 = bCy2 + b.yr;
            bHei = b.hei;
            b.setPosPixel(var53 * 24.0, var59 * 24.0 - b.hei * 0.5 + diffHeight);
            var67 = (switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; });
            var29 = var67._level;
            fx2 = var67._level.fx;
            bCx3 = b.cx;
            bCx4 = b.cx;
            bXr2 = b.xr;
            var71 = bCx4 + b.xr;
            bCy3 = b.cy;
            bCy4 = b.cy;
            bYr2 = b.yr;
            var79 = (bCy4 + b.yr) * 24.0;
            bHei2 = b.hei;
            fx2.mermanFireBall(var71 * 24.0, var79 - b.hei * 0.5, (switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }).dir, (cast 11) * 2.0, b);
            b.maxDist = (cast 11) * 2.0 * 24.0;
            b.tail = en.BulletTail.Line(16711680, 1.0, null);
            b.sprScaleX = b.sprScaleY = 0.5;
            b.canHit = (shootInf) -> !shootInf.cd.fastCheck.exists(1690304512 | ((switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }).__uid & 2097151));
            var100 = (switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; });
            var101 = var100._level;
            fx3 = var100._level.fx;
            shootX = (switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }).get_shootX();
            shootY = (switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }).get_shootY();
            bBdy = b.bdy;
            var111 = b.dy + b.bdy;
            bBdx = b.bdx;
            fx3.shoot(shootX, shootY + 9.0, Math.atan2(var111, b.dx + b.bdx), 16711680);
            var116 = (switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; });
            var117 = var116._level;
            var116._level.fx.playEnmAnim("fxMermanAtkA", (switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }).get_shootX(), (switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }).get_shootY(), (switch (shootSkill) { case __ClosureCtx_13460.Ctx(_, _, __param): __param; }).dir, null, null, null);
        }
    }
}
