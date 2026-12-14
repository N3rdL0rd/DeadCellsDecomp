// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;

enum __ClosureCtx_6593 {
    Ctx(arg0: en.Hero, arg1: HealFountain);
}

enum __ClosureCtx_6598 {
    Ctx(arg0: Float, arg1: Float, arg2: HealFountain);
}

class HealFountain extends GameCinematic {
    public function new(hero: en.Hero, fountain: en.inter.Fountain) {
        super();
        var tapX: Float = (fountain.cx + fountain.xr) * 24.0 + 89.0;
        var tapY: Float = (fountain.cy + fountain.yr) * 24.0 - 20.0;
        var healSkill: tool.mainSkills.Heal = (cast hero.mainSkillsManager.getEnabledMainSkill(tool.mainSkills.Heal) : tool.mainSkills.Heal);
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.heroWalkUntil(hero, (fountain.cx + fountain.xr) * 24.0 + 89.0 - 21.6, 1, 2.0, null), 0, null);
        this.cm.__add(__anon_13825, 0, "walk");
        this.cm.__add(() -> fountain._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/use_fountain.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null), 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("refillStart", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.75;
        }
    }, 0, null);
        this.cm.__add((__anon_13828).bind(__ClosureCtx_6593.Ctx(hero, this)), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().play("refillLoop", 99999, true), 0, null);
        if (healSkill != null) {
            this.cm.__add(() -> healSkill.setFlaskGlow(), 0, null);
        }
        this.cm.__add(__anon_13832, 0, "refillStart");
        this.cm.__add(__anon_13833, 70, null);
        this.cm.__add(function() {
        var play2: AnimManager = fountain.liquidFX.get_anim().play("fxAlambic", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 3.0;
        }
    }, 0, null);
        this.cm.__add(__anon_13835, 150, null);
        this.cm.__add((__anon_13836).bind(__ClosureCtx_6598.Ctx(tapX, tapY, this)), 0, null);
        this.cm.__add(__anon_13838, 250, null);
        this.cm.__add(() -> FlashLight.create(pr.Game.ME.curLevel, (fountain.cx + fountain.xr) * 24.0, (fountain.cy + fountain.yr) * 24.0 - fountain.hei * 0.5, (cast Data.lightConf.byId.get("FountainFull") : { var animated: Bool; var color: Int; var decayPower: Dynamic; var decayStart: Dynamic; var depth: Dynamic; var disableWallShadows: Bool; var intensity: Dynamic; var name: String; var radius: Dynamic; }).color, 192.0, cast 1, cast 2, null), 0, null);
        this.cm.__add(__anon_13840, 400, null);
        this.cm.__add(__anon_13841, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.healFountainEnd(tapX, tapY, 16, 16777215), 0, null);
        this.cm.__add(__anon_13843, 200, null);
        this.cm.__add(() -> fountain.applyEffect(hero), 0, null);
        this.cm.__add(__anon_13845, 200, null);
        this.cm.__add(() -> hero.spr.get_anim().play("refillEnd", null, null), 0, null);
        this.cm.__add((__anon_13847).bind(__ClosureCtx_6593.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_13849, 0, "refillEnd");
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_13825(): Void {
    }

    public static function __anon_13828(hero: __ClosureCtx_6593): Void {
        (switch (hero) { case __ClosureCtx_6593.Ctx(__param, _): __param; }).spr.get_anim().onEnd(() -> (switch (hero) { case __ClosureCtx_6593.Ctx(_, __param): __param; }).cm.signal("refillStart"));
    }

    public static function __anon_13832(): Void {
    }

    public static function __anon_13833(): Void {
    }

    public static function __anon_13835(): Void {
    }

    public static function __anon_13836(tapX: __ClosureCtx_6598): Void {
        (switch (tapX) { case __ClosureCtx_6598.Ctx(_, _, __param): __param; }).repeat((__anon_13837).bind(tapX, _), 0.8, 0.05);
    }

    public static function __anon_13837(_arg: __ClosureCtx_6598, tapX: Float): Void {
        pr.Game.ME.curLevel.fx.healFountainSplash((switch (_arg) { case __ClosureCtx_6598.Ctx(__param, _, _): __param; }), (switch (_arg) { case __ClosureCtx_6598.Ctx(_, __param, _): __param; }), 16166819);
    }

    public static function __anon_13838(): Void {
    }

    public static function __anon_13840(): Void {
    }

    public static function __anon_13841(): Void {
        var var1: Null<Float> = 0.08;
        var var3: Null<Float> = 0.05;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16768256, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    }

    public static function __anon_13843(): Void {
    }

    public static function __anon_13845(): Void {
    }

    public static function __anon_13847(hero: __ClosureCtx_6593): Void {
        (switch (hero) { case __ClosureCtx_6593.Ctx(__param, _): __param; }).spr.get_anim().onEnd(() -> (switch (hero) { case __ClosureCtx_6593.Ctx(_, __param): __param; }).cm.signal("refillEnd"));
    }

    public static function __anon_13849(): Void {
    }
}
