// This file has been completely decompiled.
package cine.br;

class BrNpcFirstMet extends GameCinematic {
    public function new(npc: en.inter.npc.BossRushNPC, hero: en.Hero) {
        super();
        pr.Game.ME.hud.hide(null);
        this.onSkip = () -> {
        npc.closeSay();
        pr.Game.ME.curLevel.viewport.track(hero, false);
        hero.spr.get_anim().stopWithStateAnims();
        npc.onEndCine();
        return;
    };
        this.cm.create({
            pr.Game.ME.curLevel.viewport.track(npc, null);
            hero.lookAt(npc);
            this.heroWalkUntil(hero, (npc.cx + npc.xr) * 24.0 - npc.dir * 4 * 24, npc.dir, (null : (Void -> Void)));
            end;
            npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_MET_1 || Dialog boss rush NPC first encounter in Prison", null), null, null, null);
            end;
            npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_MET_2 || Dialog boss rush NPC first encounter in Prison", null), null, null, null);
            end;
            npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_MET_3 || Dialog boss rush NPC first encounter in Prison", null), null, null, null);
            end;
            npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_MET_4 || Dialog boss rush NPC first encounter in Prison", null), null, null, null);
            end;
            npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_MET_5 || Dialog boss rush NPC first encounter in Prison", null), null, null, null);
            end;
            hero.spr.get_anim().play("yes", null, null).onEnd(() -> this.cm.signal("anim"));
            end("anim");
            hero.spr.get_anim().stopWithStateAnims();
            npc.closeSay();
            pr.Game.ME.curLevel.viewport.track(hero, false);
            npc.onEndCine();
            this.destroyed = true;
        });
    }
}
