// This file has been completely decompiled.
package cine.br;

class BrArchitectFirstMet extends GameCinematic {
    public function new(npc: en.inter.npc.Architect, hero: en.Hero) {
        super();
        pr.Game.ME.hud.hide(null);
        this.onSkip = () -> {
        hero.setPosPixel((npc.cx + npc.xr) * 24.0 + npc.dir * 2 * 24, (hero.cy + hero.yr) * 24.0 - 1.0);
        hero.lookAt(npc);
        hero.spr.get_anim().stopWithStateAnims();
        npc.closeSay();
        pr.Game.ME.curLevel.viewport.track(hero, false);
        npc.onEndCine();
        return;
    };
        this.cm.create({
            pr.Game.ME.curLevel.viewport.track(npc, null);
            hero.lookAt(npc);
            this.heroWalkUntil(hero, (npc.cx + npc.xr) * 24.0 + npc.dir * 2 * 24, npc.dir, (null : (Void -> Void)));
            end;
            hero.lookAt(npc);
            npc.setHeadFlip(false);
            npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_1 || Dialog boss rush ARCHITECT first encounter", null), null, null, null);
            end;
            npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_2 || Dialog boss rush ARCHITECT first encounter", null), null, null, null);
            end;
            npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_3 || Dialog boss rush ARCHITECT first encounter", null), null, null, null);
            end;
            npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_4 || Dialog boss rush ARCHITECT first encounter", null), null, null, null);
            end;
            npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_5 || Dialog boss rush ARCHITECT first encounter", null), null, null, null);
            end;
            hero.dir = npc.dir;
            hero.spr.get_anim().stopWithStateAnims();
            npc.closeSay();
            pr.Game.ME.curLevel.viewport.track(hero, false);
            npc.onEndCine();
            this.destroyed = true;
        });
    }
}
