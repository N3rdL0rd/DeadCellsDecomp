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
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(npc, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.lookAt(npc);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (npc.cx + npc.xr) * 24.0 + npc.dir * 2 * 24, npc.dir, (null : (Void -> Void)));
    }, 0, null);
        this.cm.__add(function(): Void {


        }, 0, "");
        this.cm.__add(function(): Void {
        hero.lookAt(npc);
    }, 0, null);
        this.cm.__add(function(): Void {
        npc.setHeadFlip(false);
    }, 0, null);
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_1 || Dialog boss rush ARCHITECT first encounter", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {


        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_2 || Dialog boss rush ARCHITECT first encounter", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {


        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_3 || Dialog boss rush ARCHITECT first encounter", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {


        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_4 || Dialog boss rush ARCHITECT first encounter", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {


        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_5 || Dialog boss rush ARCHITECT first encounter", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {


        }, 0, "");
        this.cm.__add(() -> {
        var var7: Int = (npc.dir >= 0 ? 1 : -1);
        if (hero.onDirChange != null && hero.dir != var7) {
            hero.onDirChange(var7);
        }
        @:bypassAccessor hero.dir = var7;
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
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
