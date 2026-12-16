// This file has been completely decompiled.
package cine.dlcp;

import achievements.EAchievement;
import level.Platform;

class FlyingSwordJealousCat extends GameCinematic {
    public var hero: en.Hero;
    public var cat: en.mob.S_Cat;

    public function new(h: en.Hero, sword: en.pet.FlyingSword, cat: en.mob.S_Cat) {
        super();
        this.hero = h;
        this.cat = cat;
        var oldOnTargetReached: (Void -> Void) = sword.move.onTargetReached;
        sword.move.onTargetReached = () -> {
        sword.cancelVelocities();
        this.cm.signal("targetReached");
        return;
    };
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.hero.cancelVelocities();
    }, 0, null);
        this.cm.__add(function(): Void {
        cat.lookAt(sword);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        this.catTp();
    }, 0, null);
        this.cm.__add(() -> {
        var var20: Int;
        var move2: tool.mv.MvFly = sword.move;
        var var16: Float = (cat.cx + cat.xr) * 24.0;
        if (cat == null) {
            var20 = sword.dir;
        } else {
            var var24: Float = sword.cx + sword.xr;
            var20 = ((cat.cx + cat.xr) * 24.0 < var24 * 24.0 ? -1 : 1);
        }
        move2.gotoPixel(var16 - 36.0 * var20, (cat.cy + cat.yr) * 24.0 - 24.0);
        return;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "targetReached");
        this.cm.__add(function(): Void {
        sword.lockAiS(99999.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("what", null, null).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.lookAt(cat);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.catCharge();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(sword);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 400, null);
        this.cm.__add(function(): Void {
        this.catAttack();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        sword.depop();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(function() {
        var var31: Float;
        var var35: Float;
        var var37: Int;
        var pf: Platform;
        var var44: Float;
        var arg0Hero: en.Hero = this.hero;
        var var19: Float = -this.hero.dir * 0.15;
        if (arg0Hero.life > 0 && !arg0Hero.destroyed) {
            var var21: Int = (var19 > 0.0 ? 1 : -1);
            var var29: Float = 0.5 + (arg0Hero.dx + arg0Hero.bdx + (var19 < 0.0 ? -var19 : var19)) * 5.0;
            if (arg0Hero.get_pf() == null) {
                var31 = 0.0;
            } else {
                var35 = arg0Hero.cx + arg0Hero.xr;
                if (var21 == -1) {
                    var37 = arg0Hero.get_pf().left;
                } else {
                    pf = arg0Hero.get_pf();
                    var37 = pf.left + pf.wid - 1 + 1;
                }
                var44 = var35 - var37;
                var31 = (var44 < 0.0 ? -var44 : var44);
            }
            if (var29 < var31) {
                arg0Hero.bump(var19, -0.1, true);
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1500, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.heroWalkUntil(this.hero, (cat.cx + cat.xr) * 24.0 - this.hero.dir * 0.8 * 24.0, this.hero.dir, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("Petting", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        cat.spr.get_anim().play("Petting", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/weapon/purpleDLC_cat_pet.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 3000, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        cat.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        Achievements.setAchievement(EAchievement.FEAT_FLYINGSWORD_JEALOUSY);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public function catTp(): Void {
        if (this.hero.get_pf() != this.cat.get_pf()) {
            this.cat.tpTo(this.hero);
        }
    }

    public function catCharge(): Void {
        this.cat.spr.get_anim().play("LoadAtkA", null, null).loop(null);
        this.cat.randomClawSkill.playChargeSfx(null, null);
    }

    public function catAttack(): Void {
        this.cat.spr.get_anim().play("AtkA", null, null);
        var speed: Null<Float> = null;
        pr.Game.ME.curLevel.fx.playWeaponFx(this.cat, "fxCatAtkA", speed, null, null, null);
        this.cat.randomClawSkill.playReleaseSfx(null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
    }











}
