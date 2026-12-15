// This file has been completely decompiled.
package en.mob;

import tool.Cooldown.__ClosureCtx_13065;
class GoldenBatKamikaze extends en.mob.BatKamikazeTemplate {
    public static var __eclids: Array<Int> = [5157, 12619, 7586, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.GoldenBatKamikaze);

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "GoldenBatKamikaze", dmgTier, lifeTier);
        this.offAng = Math.random() * 6.28;
        this.offAngDir = Std.random(2) * 2 - 1;
        this.offDist = 30.0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.GoldenBatKamikaze {
        var e: en.mob.GoldenBatKamikaze = new en.mob.GoldenBatKamikaze(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "doorBreakerGolden", 0.5, 0.5, Const.DP_FOREGROUND, true, null, null);
        this.spr.get_anim().registerStateAnim("doorBreakerGoldenSleep", 1, null, () -> !this.awake);
        this.spr.get_anim().registerStateAnim("doorBreakerGolden", 0, 0.5, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("core");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUse = function(): Bool {
        var tx: Float = this.get_tx();
        var ty: Float = this.get_ty();
        var var12: Float = (this.cx + this.xr) * 24.0;
        var var20: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        return Math.sqrt((var12 - tx) * (var12 - tx) + (var20 - ty) * (var20 - ty)) <= 36.0;
    };
        atk.dynOnChargeStart = () -> {
        this.move.stop();
        atk.playChargeSfx(null, null, false, 0.0, null);
        var var12: en.mob.GoldenBatKamikaze = this;
        var12.dx *= 0.5;
        var var14: en.mob.GoldenBatKamikaze = this;
        var14.dy *= 0.5;
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var var20: Float = 0.1 * this.cd.baseFps;
        if (arg0Cd.fastCheck.exists(1734344704)) {
            var10 = true;
        } else {
            var var23: Float = Math.ffloor(var20 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1734344704);
            if (get2 == null || !(var23 < get2.frames) || !false) {
                if (var23 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var23;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1734344704, var23);
                        arg0Cd.fastCheck.set(1734344704, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            this.colorBlink(16769588, cast 1, 0.1);
        }
    };
        atk.dynOnExecute = function(__lam0: Float): Void { __anon_27966(__ClosureCtx_13065.Ctx(inf, atk, this), __lam0); };
    }

    public override function dropLoot(): Void {
        var droppedAmount: Int;
        super.dropLoot();
        if (this.cd.fastCheck.exists(668991488)) {
            var doDrop: ((Int, Float) -> Void) = function(amount: Int, speed: Float) {
        var droppedGold: en.Loot = en.Loot.create(LootType.MoneyGold(amount), this._level, this.cx, this.cy);
        droppedGold.dy = Math.random() * speed * (Std.random(2) * 2 - 1);
        droppedGold.dx = Math.random() * speed * (Std.random(2) * 2 - 1);
    };
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("core");
            var goldAmount: Null<Int> = inf.props.count;
            var speed: Null<Float> = inf.props.speed;
            var totalDropped: Int = 0;
            var dropNumber: Int = 25;
            var i: Int = 0;
            var var14: Int = dropNumber - 1;
            while (i < var14) {
                i++;
                droppedAmount = Math.floor(cast(goldAmount, Int) / dropNumber);
                totalDropped += droppedAmount;
                doDrop(droppedAmount, cast(speed, Float));
            }
            if (cast(goldAmount, Int) - totalDropped > 0) {
                doDrop(cast(goldAmount, Int) - totalDropped, cast(speed, Float));
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.GoldenBatKamikaze.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.GoldenBatKamikaze.__clid;
    }

    public static function __anon_27966(_arg: __ClosureCtx_13065, inf: Float): Void {
        (switch (_arg) { case __ClosureCtx_13065.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (_arg) { case __ClosureCtx_13065.Ctx(_, _, __param): __param; })._level.viewport.shakeS(1.0, 1.0, 0.5);
        en.mob.BatKamikazeTemplate.explode((switch (_arg) { case __ClosureCtx_13065.Ctx(_, _, __param): __param; }), (switch (_arg) { case __ClosureCtx_13065.Ctx(__param, _, _): __param; }));
        (switch (_arg) { case __ClosureCtx_13065.Ctx(_, _, __param): __param; }).markAsSuicided();
        (switch (_arg) { case __ClosureCtx_13065.Ctx(_, _, __param): __param; }).kill();
    }
}
