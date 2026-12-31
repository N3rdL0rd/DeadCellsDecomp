// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;

class HealFountain extends GameCinematic {
    public function new(hero: en.Hero, fountain: en.inter.Fountain) {
        super();
        var tapX: Float = (fountain.cx + fountain.xr) * 24.0 + 89.0;
        var tapY: Float = (fountain.cy + fountain.yr) * 24.0 - 20.0;
        var healSkill: tool.mainSkills.Heal = (cast hero.mainSkillsManager.getEnabledMainSkill(tool.mainSkills.Heal) : tool.mainSkills.Heal);
        this.cm.create({
            this.heroWalkUntil(hero, (fountain.cx + fountain.xr) * 24.0 + 89.0 - 21.6, 1, (null : (Void -> Void)));
            end("walk");
            fountain._level.lAudio.playEvent(hxd.Res.sfx.inter.use_fountain, 1.0, 1.0, null);
            hero.spr.get_anim().play("refillStart", null, null).setSpeed(1.75);
            hero.spr.get_anim().onEnd(() -> this.cm.signal("refillStart"));
            hero.spr.get_anim().play("refillLoop", 99999, true);
            if (healSkill != null) {
                healSkill.setFlaskGlow();
            }
            end("refillStart");
            70;
            fountain.liquidFX.get_anim().play("fxAlambic", null, null).setSpeed(3.0);
            150;
            this.repeat(function(tapX_p: Float): Void {
            pr.Game.ME.curLevel.fx.healFountainSplash(tapX, tapY, 16166819);
            }, 0.8, 0.05);
            250;
            FlashLight.create(pr.Game.ME.curLevel, (fountain.cx + fountain.xr) * 24.0, (fountain.cy + fountain.yr) * 24.0 - fountain.hei * 0.5, (cast Data.lightConf.byId.get("FountainFull") : { var animated: Bool; var color: Int; var decayPower: Dynamic; var decayStart: Dynamic; var depth: Dynamic; var disableWallShadows: Bool; var intensity: Dynamic; var name: String; var radius: Dynamic; }).color, 192.0, cast 1, cast 2, null);
            400;
            pr.Game.ME.curLevel.fx.flashMask(16768256, 0.08, 0.05);
            pr.Game.ME.curLevel.fx.healFountainEnd(tapX, tapY, 16, 16777215);
            200;
            fountain.applyEffect(hero);
            200;
            hero.spr.get_anim().play("refillEnd", null, null);
            hero.spr.get_anim().onEnd(() -> this.cm.signal("refillEnd"));
            end("refillEnd");
            this.destroyed = true;
        });
    }
}
