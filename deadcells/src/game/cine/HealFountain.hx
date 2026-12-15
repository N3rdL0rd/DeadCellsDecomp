// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;



class HealFountain extends GameCinematic {
    public function new(hero: en.Hero, fountain: en.inter.Fountain) {
        super();
        var tapX: Float = (fountain.cx + fountain.xr) * 24.0 + 89.0;
        var tapY: Float = (fountain.cy + fountain.yr) * 24.0 - 20.0;
        var healSkill: tool.mainSkills.Heal = (cast hero.mainSkillsManager.getEnabledMainSkill(tool.mainSkills.Heal) : tool.mainSkills.Heal);
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (fountain.cx + fountain.xr) * 24.0 + 89.0 - 21.6, 1, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {
        var audioTmp1 = fountain._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/inter/use_fountain.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null);
    }, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("refillStart", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.75;
        }
    }, 0, null);
        this.cm.__add(function(): Void {

        hero.spr.get_anim().onEnd(() -> this.cm.signal("refillStart"));
    
        }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("refillLoop", 99999, true);
    }, 0, null);
        if (healSkill != null) {
            this.cm.__add(function(): Void {
        healSkill.setFlaskGlow();
    }, 0, null);
        }
        this.cm.__add(function(): Void {

    
        }, 0, "refillStart");
        this.cm.__add(function(): Void {

    
        }, 70, null);
        this.cm.__add(function() {
        var play2: AnimManager = fountain.liquidFX.get_anim().play("fxAlambic", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 3.0;
        }
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 150, null);
        this.cm.__add(function(): Void {

        this.repeat(function(tapX_p: Float): Void {

        pr.Game.ME.curLevel.fx.healFountainSplash(tapX, tapY, 16166819);
    
        }, 0.8, 0.05);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 250, null);
        this.cm.__add(function(): Void {
        FlashLight.create(pr.Game.ME.curLevel, (fountain.cx + fountain.xr) * 24.0, (fountain.cy + fountain.yr) * 24.0 - fountain.hei * 0.5, (cast Data.lightConf.byId.get("FountainFull") : { var animated: Bool; var color: Int; var decayPower: Dynamic; var decayStart: Dynamic; var depth: Dynamic; var disableWallShadows: Bool; var intensity: Dynamic; var name: String; var radius: Dynamic; }).color, 192.0, cast 1, cast 2, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 400, null);
        this.cm.__add(function(): Void {

        var var1: Null<Float> = 0.08;
        var var3: Null<Float> = 0.05;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16768256, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.healFountainEnd(tapX, tapY, 16, 16777215);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        fountain.applyEffect(hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("refillEnd", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        hero.spr.get_anim().onEnd(() -> this.cm.signal("refillEnd"));
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "refillEnd");
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }














}
