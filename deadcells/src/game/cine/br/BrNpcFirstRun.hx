// This file has been completely decompiled.
package cine.br;

class BrNpcFirstRun extends GameCinematic {
    public function new(npc: en.inter.npc.BossRushNPC, hero: en.Hero) {
        super();
        pr.Game.ME.hud.hide(null);
        this.onSkip = () -> {
        npc.closeSay();
        pr.Game.ME.curLevel.viewport.track(hero, false);
        npc.onEndCine();
        return;
    };
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(npc, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.lookAt(npc);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (npc.cx + npc.xr) * 24.0 - npc.dir * 4 * 24, npc.dir, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_FIRST_RUN_1 || Dialog boss rush NPC first run encounter", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_FIRST_RUN_2 || Dialog boss rush NPC first run encounter", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_FIRST_RUN_3 || Dialog boss rush NPC first run encounter", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_FIRST_RUN_4 || Dialog boss rush NPC first run encounter", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_FIRST_RUN_5 || Dialog boss rush NPC first run encounter", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        npc.onEndCine();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }






}
