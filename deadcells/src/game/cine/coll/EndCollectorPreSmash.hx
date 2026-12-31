// This file has been completely decompiled.
package cine.coll;

import ui.LightTip;
import cine.coll.SmashCinem;

class EndCollectorPreSmash extends GameCinematic {
    public var hero: en.Hero;
    public var collector: en.mob.Boss;

    public function new(collector: en.mob.Boss, onEnd: (Void -> Void)) {
        super();
        this.hero = pr.Game.ME.hero;
        this.collector = collector;
        var lt: LightTip = collector.createLightTip(Direction.Up);
        var label: String = Lang.t.get("En finir", null);
        lt.addControlLabel([14], label, null);
        lt.hide();
        pr.Game.ME.data.stopGameTime = true;
        var reduceCollectorHei = function(): Float {
        collector.hei = 36.0;
        return collector.hei;
    };
        var m: hxd.snd.Channel = Audio.ME.playMusic(tool.MusicManager.get("observatory_ambiance_full", null), null);
        m.set_volume(0.0);
        m.fadeTo(1.0, 10.0, null);
        this.cm.create({
            collector.lookAt(this.hero);
            pr.Game.ME.curLevel.viewport.goTo((collector.cx + collector.xr) * 24.0, (collector.cy + collector.yr) * 24.0 - collector.hei * 0.5, null);
            collector.spr.get_anim().play("lethalHit", null, null).onEnd(() -> this.cm.signal("anim"));
            end("anim");
            250;
            collector.say(Lang.t.get("Vous...", null), null, null, null);
            1500;
            this.closeAllSays();
            this.walkUntil(this.hero, (collector.cx + collector.xr) * 24.0 + 24 * (this.hero.getFootX() > (collector.cx + collector.xr) * 24.0 ? 1 : -1) * 2, null, 0.15, true, 4.0, null);
            1500;
            reduceCollectorHei();
            collector.say(Lang.t.get("Qu'avez vous fait, misérable...", null), null, null, null);
            end("next");
            this.closeAllSays();
            collector.say(Lang.t.get("Tout ce que je voulais, c'était sauver le Royaume...", null), null, null, null);
            end("next");
            this.closeAllSays();
            collector.say(Lang.t.get("...", null), null, null, null);
            end;
            this.closeAllSays();
            this.hero.spr.get_anim().play("remain", null, null);
            1000;
            collector.say(Lang.t.get("Le sauver...d'un couillon comme vous !!!", null), null, null, null);
            end;
            this.closeAllSays();
            this.hero.spr.get_anim().play("fuckOff", null, null);
            1000;
            collector.say(Lang.t.get("Nous sommes tellement foutus, ah ah ah...", null), null, null, null);
            end;
            this.closeAllSays();
            lt.show();
            lt.setDelayS(1.5);
            1500;
            end;
            lt.hide();
            this.destroyed = true;
        });
        this.onDisposeCb = function(): Void {
        this.disableBars();
        new SmashCinem(this.hero.hasSkin("king", null), onEnd);
        return;
    };
    }
}
