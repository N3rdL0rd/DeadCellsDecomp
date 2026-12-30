// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

enum __ClosureCtx_12263 {
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.skill.OldMobSkill, arg2: en.mob.AxeThrower);
}

enum __ClosureCtx_12265 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.AxeThrower);
}

class AxeThrower extends en.Mob {
    public static var __eclids: Array<Int> = [54010, 32068, 38538];
    @:s public var mainAxe: en.bu.MobThrowingAxe;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "AxeThrower", dmgTier, lifeTier);
        this.hei = 64.80000000000001;
        this.radius = 21.6;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.AxeThrower {
        var e: en.mob.AxeThrower = new en.mob.AxeThrower(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/axeKnight.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/axeKnight_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        var var41: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr2.scaleX = var41;
        spr2.scaleY = var41;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if ((var26.hasColl(arg0Cx, var28)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var18 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if ((var26.hasColl(arg0Cx, var28)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var18 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var91_src = ["land"];
        var var30: Array<String> = ["walk"];
        for (var91 in var91_src) {
            for (var94 in var30) {
                anim.registerTransition(var91, var94, "rise", 1.0, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var var121_src = ["stun"];
        var var117: Array<String> = ["idle", "walk"];
        for (var121 in var121_src) {
            for (var127 in var117) {
                anim2.registerTransition(var121, var127, "stunIdle", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("idle", "atk", "idleAtk", null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.mainAxe = null;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 30;
    }

    public function onCatch(e: en.bu.MobThrowingAxe): Void {
        this.spr.get_anim().play("hit", null, null);
        super.bump(e.dir * 0.1, 0.0, null);
        if (e == this.mainAxe) {
            this.mainAxe = null;
            super.unlockAi();
            super.lockAiS(0.1);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("axe");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast(inf.props.distance, Float), 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        var fx2: Fx = this._level.fx;
        var var41: Float = (this.cx + this.xr) * 24.0 - this.dir * 30;
        var var46: Float = (this.cy + this.yr) * 24.0 - 93.0;
        var charge2: Float = inf.charge;
        if (this._infos == null) {
            var get2: Rows.MobRow = Data.mob.byId.get(this.type);
            this._infos = get2;
        }
        fx2.chargeStarFree(var41, var46, charge2, cast(this._infos.glowOuterColor, Int));
        atk.playChargeSfx(null, null);
    };
        atk.dynOnAttackAnim = function(): Void {
        this.spr.get_anim().play("atk", null, null);
        atk.playReleaseSfx(null, null);
    };
        atk.dynOnInterrupt = function(_arg): Void { this.spr.get_anim().stopWithStateAnims(); };
        atk.dynOnExecute = function(__lam0: Float): Void {
        this.bump(this.dir * 0.2, 0.0, null);
        var atkData: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        atkData.addTag(14);
        var mobThrowingAxe: en.bu.MobThrowingAxe = new en.bu.MobThrowingAxe(this, atkData, this.dir, cast(inf.props.distance, Float));
        mobThrowingAxe.init();
        this.mainAxe = mobThrowingAxe;
        var mainAxe2: en.bu.MobThrowingAxe = this.mainAxe;
        var mainAxe3: en.bu.MobThrowingAxe = this.mainAxe;
        this._level.fx.playAnimOld("shot", (mainAxe2.cx + mainAxe2.xr) * 24.0, (mainAxe3.cy + mainAxe3.yr) * 24.0 - mainAxe3.hei * 0.5, this.dir, null, null, null);
        if (this.diffLayer >= 1) {
            atkData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            atkData.addTag(14);
            (new en.bu.MobThrowingAxe(this, atkData, -this.dir, cast(inf.props.distance, Float))).init();
        }
        this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, atk.getCastSpeed(), null);
        this.lockAiS(2.8);
    };
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AxeThrower.__eclids;
    }

    @:generated public static function __anon_27401(atk: __ClosureCtx_12265): Void {
        (switch (atk) { case __ClosureCtx_12265.Ctx(_, __param): __param; }).spr.get_anim().play("atk", null, null);
        (switch (atk) { case __ClosureCtx_12265.Ctx(__param, _): __param; }).playReleaseSfx(null, null);
    }

    @:generated public static function __anon_27403(inf: __ClosureCtx_12263, atk: Float): Void {
        (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).bump((switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).dir * 0.2, 0.0, null);
        var atkData: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }), (switch (inf) { case __ClosureCtx_12263.Ctx(__param, _, _): __param; }).power, null);
        atkData.addTag(14);
        var mobThrowingAxe: en.bu.MobThrowingAxe = new en.bu.MobThrowingAxe((switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }), atkData, (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).dir, cast((switch (inf) { case __ClosureCtx_12263.Ctx(__param, _, _): __param; }).props.distance, Float));
        mobThrowingAxe.init();
        (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).mainAxe = mobThrowingAxe;
        var mainAxe2: en.bu.MobThrowingAxe = (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).mainAxe;
        var mainAxe3: en.bu.MobThrowingAxe = (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).mainAxe;
        (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; })._level.fx.playAnimOld("shot", (mainAxe2.cx + mainAxe2.xr) * 24.0, (mainAxe3.cy + mainAxe3.yr) * 24.0 - mainAxe3.hei * 0.5, (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).dir, null, null, null);
        var diffLayer2: Int = (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).diffLayer;
        if (diffLayer2 >= 1) {
            atkData = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }), (switch (inf) { case __ClosureCtx_12263.Ctx(__param, _, _): __param; }).power, null);
            atkData.addTag(14);
            (new en.bu.MobThrowingAxe((switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }), atkData, -(switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).dir, cast((switch (inf) { case __ClosureCtx_12263.Ctx(__param, _, _): __param; }).props.distance, Float))).init();
        }
        (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; })._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", ((switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).hei * 0.5, (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).dir, 0.75, (switch (inf) { case __ClosureCtx_12263.Ctx(_, __param, _): __param; }).getCastSpeed(), null);
        (switch (inf) { case __ClosureCtx_12263.Ctx(_, _, __param): __param; }).lockAiS(2.8);
    }
}
