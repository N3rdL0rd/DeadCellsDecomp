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
        this.cm.create({
            this.hero.cancelVelocities();
            cat.lookAt(sword);
            200;
            this.catTp();
            sword.move.gotoPixel(((cat.cx + cat.xr) * 24.0) - 36.0 * sword.dirTo(cat), (cat.cy + cat.yr) * 24.0 - 24.0);
            end("targetReached");
            sword.lockAiS(99999.0);
            500;
            this.hero.spr.get_anim().play("what", null, null).stopOnLastFrame();
            this.hero.lookAt(cat);
            1000;
            this.catCharge();
            100;
            pr.Game.ME.curLevel.fx.attackAnnounce(sword);
            400;
            this.catAttack();
            200;
            sword.depop();
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            @:step {
                var absDiff: Float;
                var arg0HeroCellX: Float;
                var left: Int;
                var pf: Platform;
                var arg0Hero: en.Hero = this.hero;
                var value3: Float = -this.hero.dir * 0.15;
                if (arg0Hero.life > 0 && !arg0Hero.destroyed) {
                    var n: Int = (value3 > 0.0 ? 1 : -1);
                    var value4: Float = 0.5 + (arg0Hero.dx + arg0Hero.bdx + (value3 < 0.0 ? -value3 : value3)) * 5.0;
                    if (arg0Hero.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        arg0HeroCellX = arg0Hero.cx + arg0Hero.xr;
                        if (n == -1) {
                            left = arg0Hero.get_pf().left;
                        } else {
                            pf = arg0Hero.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var diff: Float = arg0HeroCellX - left;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value4 < absDiff) {
                        (arg0Hero : Entity).bump(value3, -0.1, true);
                    }
                }
            };
            1500;
            this.hero.spr.get_anim().stopWithStateAnims();
            this.heroWalkUntil(this.hero, (cat.cx + cat.xr) * 24.0 - this.hero.dir * 0.8 * 24.0, this.hero.dir, (null : (Void -> Void)));
            end("walk");
            300;
            this.hero.spr.get_anim().play("Petting", null, null).loop(null);
            cat.spr.get_anim().play("Petting", null, null).loop(null);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.weapon.purpleDLC_cat_pet, null, null, null);
            3000;
            this.hero.spr.get_anim().stopWithStateAnims();
            cat.spr.get_anim().stopWithStateAnims();
            this.closeAllSays();
            Achievements.setAchievement(EAchievement.FEAT_FLYINGSWORD_JEALOUSY);
            this.destroyed = true;
        });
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
