// This file has been completely decompiled.
package cine.kf;

import level.LevelMap;
import libs.misc.Tweenie;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;

class Revealed extends GameCinematic {
    public var hero: en.Hero;

    public function new() {
        super();
        this.hero = pr.Game.ME.hero;
        var throne: en.inter.Throne = this.hero._level.getEntities(en.inter.Throne)[0];
        (new en.UsableBody(this.hero._level, throne.cx - 3, throne.cy, 1, pr.Game.ME.user.heroSkin.toString())).init();
        pr.Game.ME.hero.applySkin("KingDefault");
        this.hero.setPosCase(throne.cx, throne.cy - 5, null, null);
        var hero: en.Hero = this.hero;
        hero.dir = 1;
        var tw2: Tweenie = this.tw;
        tw2.terminateWithoutCallbacks(this.bars);
        this.bars = 1.0;
        pr.Game.ME.curLevel.viewport.setZoom(1.3);
        pr.Game.ME.curLevel.viewport.track(this.hero, true);
        this.cm.create({
            2000;
            this.hero.spr.get_anim().play("lookAtHimself", null, null);
            this.hero.say(Lang.t.get("Wooo, regardez moi ça...Mon corps est tellement bien conservé !", null), null, null, null);
            2500;
            end("next");
            this.closeAllSays();
            this.hero.spr.get_anim().play("kickChest", null, null);
            1750;
            this.hero.say(Lang.t.get("Woooooo ! Et cette armure ! Ca va être tellement plus stylé de casser du monstre maintenant, c'est moi qui t'le dit !", null), null, null, null);
            end;
            this.closeAllSays();
            this.hero.spr.get_anim().play("dragonPunchLoad", null, null).play("dragonPunchLoop", 99999, true);
            270 >> this.doHeroJump();
            300 >> (this).cd.setF("waitForFall", 99999.0 * (this).cd.baseFps, true, null);
            end("startFall");
            this.cd.setS("waitForGround", 99999.0, true, null);
            200 >> this.hero.spr.get_anim().stopWithStateAnims();
            end("touchGround");
            300;
            this.hero.say(Lang.t.get("WOOOOOOOOOOOOOO !", null), null, null, null);
            end;
            this.hero.spr.get_anim().play("idleThink", null, null).play("think", 99999, true);
            this.hero.say(Lang.t.get("J'avais complètement oublié que je pouvais faire ça...", null), null, null, null);
            end;
            this.hero.spr.get_anim().play("yes", null, null);
            this.hero.say(Lang.t.get("Vive la mémoire musculaire !", null), null, null, null);
            end;
            this.closeAllSays();
            this.hero.spr.get_anim().play("snif", null, null);
            300 >> pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_giant_sniff, null, null, null);
            600 >> pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_giant_sniff, null, null, null);
            2000;
            this.hero.say(Lang.t.get("Oumpf ! Par contre, je sens que mon corps commence déja à se dégrader à cause de la corruption du Mal-Être environnant...", null), null, null, null);
            end;
            this.hero.spr.get_anim().play("determined", null, null);
            this.hero.say(Lang.t.get("À cause de MA corruption...", null), null, null, null);
            end;
            this.hero.spr.get_anim().play("yes", null, null);
            this.hero.say(Lang.t.get("Je dois chercher un moyen de le conserver définitivement !", null), null, null, null);
            end;
            this.closeAllSays();
            this.hero.spr.get_anim().stopWithStateAnims();
            this.destroyed = true;
        });
        this.onDisposeCb = function(): Void {
        pr.Game.ME.curLevel.viewport.tweenZoom(1.0, 500.0);
        };
    }

    public function doHeroJump(): Void {
        var jumpSkill: tool.mainSkills.Jump = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.Jump) : tool.mainSkills.Jump);
        if (jumpSkill != null) {
            jumpSkill.normalJump();
        }
    }

    public override function update(): Void {
        super.update();
        if (this.cd.has("waitForFall") && this.hero.dy > 0.0) {
            this.cd.unset("waitForFall");
            this.cm.signal("startFall");
        }
        var flag: Bool;
        if (this.cd.has("waitForGround")) {
            flag = this.hero.isOnGround();
        } else {
            flag = false;
        }
        if (flag) {
            this.cd.unset("waitForGround");
            this.cm.signal("touchGround");
        }
    }
}
