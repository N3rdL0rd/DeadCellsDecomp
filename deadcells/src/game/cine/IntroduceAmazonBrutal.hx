// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

class IntroduceAmazonBrutal extends GameCinematic {
    public var servante: en.mob.AmazonBrutal;
    public var hero: en.Hero;

    public function new(_hero: en.Hero) {
        super();
        this.hero = _hero;
        this.servante = (cast this.hero._level.entitiesByClass.get(38651) : Array<en.mob.AmazonBrutal>)[0];
        var langT: GetText = Lang.t;
        var name: String = langT.get(this.servante.infos.name, null);
        var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
        pr.Game.ME.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var x: Int = Std.int(customStageWidth - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
        nameBossTxt.x = x;
        var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        nameBossTxt.y = customStageHeight * 0.18;
        nameBossTxt.alpha = 0.0;
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        if (this.servante != null && this.servante.didIntroduce == false) {
            this.servante.didIntroduce = true;
            this.cm.create({
                this.servante.setAffectS(27, 99999.0);
                this.servante.setAffectS(25, 99999.0);
                this.servante.setAffectS(5, 99999.0);
                this.servante.manager.inFightAmazon = 0;
                HUD.ME.hide(null);
                this.servante.spr.get_anim().play("sit", null, null).loop(null);
                500;
                pr.Game.ME.curLevel.viewport.track(this.servante, false);
                this.servante._level.viewport.tweenZoom(1.3, 300.0);
                this.hero.lookAt(this.servante);
                pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
                this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
                2000;
                this.servante.spr.get_anim().play("introduction", null, null);
                pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
                pr.Game.ME.curLevel.fx.attackAnnounce(this.servante);
                this.servante.scream();
                500;
                pr.Game.ME.curLevel.viewport.track(this.hero, false);
                pr.Game.ME.tw.createMs(nameBossTxt.alpha, 0.0, 600.0).end(nameBossTxt.remove);
                500;
                this.hero.lookAt(this.servante);
                this.servante.removeAllAffects(27);
                this.servante.removeAllAffects(25);
                this.servante.removeAllAffects(5);
                pr.Game.ME.curLevel.viewport.track(this.hero, false);
                HUD.ME.show(null);
                this.servante.setNemesisTarget(this.hero);
                this.servante.cd.unset("deactivated");
                this.servante.unlockAi();
                this.hero._level.viewport.tweenZoom(1.0, 500.0);
                this.hero.hasGravity = true;
                this.destroyed = true;
            });
        } else {
            this.destroyed = true;
        }
    }
}
