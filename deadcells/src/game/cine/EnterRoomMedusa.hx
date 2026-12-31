// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.data.GetText;
import libs.misc.Tweenie;

class EnterRoomMedusa extends GameCinematic {
    public var medusa: en.mob.Medusa;

    public function new(hero: en.Hero, medusa: en.mob.Medusa) {
        super();
        var game: pr.Game = pr.Game.ME;
        this.medusa = medusa;
        var bossDoors: Array<en.inter.door.BossDoor> = cast hero._level.entitiesByClass.get(30847);
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        hero.resetTpItems();
        for (e in (cast medusa._level.entitiesByClass.get(1428) : Array<en.Bullet>)) {
            e.destroy();
        }
        var langT: GetText = Lang.t;
        var name: String = langT.get(medusa.infos.name, null);
        this.cm.create({
            medusa.lookAt(hero);
            HUD.ME.hide(null);
            if (medusa.infos.props.combatMusic != null) {
                Audio.ME.overrideMusic(tool.MusicManager.get(medusa.infos.props.combatMusic, null), tool.MusicManager.get(medusa.infos.props.combatMusicIntro, null), null);
            }
            500;
            medusa._level.viewport.tweenZoom(1.3, 300.0);
            pr.Game.ME.curLevel.viewport.track(medusa, false);
            500;
            1000;
            for (e in bossDoors) {
                e.closeAndLock(null);
            }
            500;
            hero.lookAt(medusa);
            pr.Game.ME.curLevel.viewport.track(hero, false);
            HUD.ME.show(null);
            medusa.setNemesisTarget(hero);
            medusa._level.viewport.tweenZoom(1.0, 500.0);
            medusa.unlockAi();
            medusa.setReady();
            medusa.removeAllAffects(5);
            this.destroyed = true;
        });
    }
}
