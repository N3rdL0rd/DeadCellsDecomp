// This file has been completely decompiled.
package en.mob;

import tool.Cooldown.__ClosureCtx_13065;
class GoldenBatKamikaze extends en.mob.BatKamikazeTemplate {
    public static var __eclids: Array<Int> = [5157, 12619, 7586, 32068, 38538];
    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "GoldenBatKamikaze", dmgTier, lifeTier);
        this.offAng = Math.random() * 6.28;
        this.offAngDir = Std.random(2) * 2 - 1;
        this.offDist = 30.0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.GoldenBatKamikaze {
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("core");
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
        atk.playChargeSfx(null, null);
        this.dx *= 0.5;
        this.dy *= 0.5;
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        if (!this.cd._hasSetF(1734344704, 0.1 * this.cd.baseFps, false)) {
            this.colorBlink(16769588, cast 1, 0.1);
        }
    };
        atk.dynOnExecute = function(__lam0: Float): Void {
        atk.playReleaseSfx(null, null);
        this._level.viewport.shakeS(1.0, 1.0, 0.5);
        en.mob.BatKamikazeTemplate.explode(this, inf);
        this.markAsSuicided();
        this.kill();
    };
    }

    public override function dropLoot(): Void {
        super.dropLoot();
        if (this.cd.fastCheck.exists(668991488)) {
            var doDrop: ((Int, Float) -> Void) = function(amount: Int, speed: Float) {
        var droppedGold: en.Loot = en.Loot.create(LootType.MoneyGold(amount), this._level, this.cx, this.cy);
        droppedGold.dy = Math.random() * speed * (Std.random(2) * 2 - 1);
        droppedGold.dx = Math.random() * speed * (Std.random(2) * 2 - 1);
    };
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("core");
            var goldAmount: Null<Int> = inf.props.count;
            var speed: Null<Float> = inf.props.speed;
            var totalDropped: Int = 0;
            var dropNumber: Int = 25;
            var i: Int = 0;
            var var14: Int = dropNumber - 1;
            while (i < var14) {
                i++;
                var droppedAmount: Int;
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

    @:generated public static function __anon_27966(_arg: __ClosureCtx_13065, inf: Float): Void {
        (switch (_arg) { case __ClosureCtx_13065.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null);
        (switch (_arg) { case __ClosureCtx_13065.Ctx(_, _, __param): __param; })._level.viewport.shakeS(1.0, 1.0, 0.5);
        en.mob.BatKamikazeTemplate.explode((switch (_arg) { case __ClosureCtx_13065.Ctx(_, _, __param): __param; }), (switch (_arg) { case __ClosureCtx_13065.Ctx(__param, _, _): __param; }));
        (switch (_arg) { case __ClosureCtx_13065.Ctx(_, _, __param): __param; }).markAsSuicided();
        (switch (_arg) { case __ClosureCtx_13065.Ctx(_, _, __param): __param; }).kill();
    }
}
