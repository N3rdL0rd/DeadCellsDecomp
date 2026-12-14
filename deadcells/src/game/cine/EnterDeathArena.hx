// This file has been completely decompiled.
package cine;

import en.mob.boss.death.DeathChain;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_6041 {
    Ctx(arg0: DeathChain, arg1: EnterDeathArena);
}

class EnterDeathArena extends GameCinematic {
    public function new(hero: en.Hero) {
        var heroAngToChain: Float;
        super();
        var deathChain: DeathChain = new DeathChain(pr.Game.ME.curLevel, (hero.cx + hero.xr) * 24.0, (pr.Game.ME.curLevel.map.hei - 10) * 24, null, hero, this);
        deathChain.init();
        if (deathChain == null) {
            heroAngToChain = 0.0;
        } else {
            heroAngToChain = Math.atan2((deathChain.cy + deathChain.yr) * 24.0 - deathChain.hei * 0.5 - ((hero.cy + hero.yr) * 24.0 - hero.hei * 0.5), (deathChain.cx + deathChain.xr) * 24.0 - (hero.cx + hero.xr) * 24.0);
        }
        var diveAttackData: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; } = this.getDiveAttackData();
        var diveSkill: tool.mainSkills.ForcedDiveAttack = new tool.mainSkills.ForcedDiveAttack(pr.Game.ME.hero, pr.Game.ME, diveAttackData, false);
        var sfxChainLoop: Bool = true;
        this.cm.__beginNewQueue();
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/purpleDLC_DeathChain_Release.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/env/purpleDLC_DeathChain_LoopChain.wav", hxd.res.Sound) : hxd.res.Sound), deathChain, null, null, null), 0, null);
        this.cm.__add(function() {
        var deathChainSpr: HSprite = deathChain.spr;
        deathChainSpr.posChanged = true;
        deathChainSpr.rotation = -Math.PI / 2.0;
    }, 0, null);
        this.cm.__add(() -> deathChain.setPosPixel((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + 12.0), 0, null);
        this.cm.__add(() -> deathChain.chain.tense(), 0, null);
        this.cm.__add(() -> deathChain.chain.straighten(), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().play("Choke", null, null).loop(null), 0, null);
        this.cm.__add(__anon_10766, 200, null);
        this.cm.__add(() -> diveSkill.prepare(), 0, null);
        this.cm.__add(__anon_10768, 1100, null);
        this.cm.__add(() -> deathChain.active = false, 0, null);
        this.cm.__add(function() {
        var deathChainChainGrabSprite: HSprite = deathChain.chainGrabSprite;
        if (deathChainChainGrabSprite != null && deathChainChainGrabSprite.parent != null) {
            deathChainChainGrabSprite.parent.removeChild(deathChainChainGrabSprite);
        }
    }, 0, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add((__anon_10772).bind(__ClosureCtx_6041.Ctx(deathChain, this)), 0, null);
        this.cm.__add(__anon_10775, 300, null);
        this.cm.__add(() -> deathChain.destroy(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public function getDiveAttackData(): { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; } {
        for (skill in (cast (cast Data.hero.byId.get("Beheaded") : { var id: String; var name: String; var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; }; var skills: Array<Dynamic>; var sounds: { var death: String; var dmg: String; var duck: String; var fall: String; var stun: String; }; }).skills : Array<{ var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }>)) {
            if (skill.skill == "DiveAttack") {
                return skill;
            }
        }
        tool.log.LogUtils.logError("Dive Attack skill data not found", cast { fileName: "src/cine/EnterDeathArena.hx", lineNumber: 46, className: "cine.EnterDeathArena", methodName: "getDiveAttackData" });
        return null;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_10766(): Void {
    }

    public static function __anon_10768(): Void {
    }

    public static function __anon_10772(deathChain: __ClosureCtx_6041): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (deathChain) { case __ClosureCtx_6041.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (deathChain) { case __ClosureCtx_6041.Ctx(__param, _): __param; }).dy;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (deathChain) { case __ClosureCtx_6041.Ctx(__param, _): __param; }).dy = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, 0.5, 0.5, null, 500.0);
    }

    public static function __anon_10775(): Void {
    }
}
