// This file has been completely decompiled.
package cine.br;

enum __ClosureCtx_7146 {
    Ctx(arg0: en.Hero, arg1: cine.br.BrNpcFirstMet);
}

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
        this.cm.__beginNewQueue();
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(npc, null), 0, null);
        this.cm.__add(() -> hero.lookAt(npc), 0, null);
        this.cm.__add(() -> this.heroWalkUntil(hero, (npc.cx + npc.xr) * 24.0 - npc.dir * 4 * 24, npc.dir, 2.0, null), 0, null);
        this.cm.__add(__anon_16845, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_MET_1 || Dialog boss rush NPC first encounter in Prison", null), null, null, null), 0, null);
        this.cm.__add(__anon_16847, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_MET_2 || Dialog boss rush NPC first encounter in Prison", null), null, null, null), 0, null);
        this.cm.__add(__anon_16849, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_MET_3 || Dialog boss rush NPC first encounter in Prison", null), null, null, null), 0, null);
        this.cm.__add(__anon_16851, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_MET_4 || Dialog boss rush NPC first encounter in Prison", null), null, null, null), 0, null);
        this.cm.__add(__anon_16853, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("U31_BOSSRUSH_NPC_TALK_MET_5 || Dialog boss rush NPC first encounter in Prison", null), null, null, null), 0, null);
        this.cm.__add(__anon_16855, 0, "");
        this.cm.__add((__anon_16856).bind(__ClosureCtx_7146.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_16858, 0, "anim");
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> npc.closeSay(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, false), 0, null);
        this.cm.__add(() -> npc.onEndCine(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_16845(): Void {
    }

    public static function __anon_16847(): Void {
    }

    public static function __anon_16849(): Void {
    }

    public static function __anon_16851(): Void {
    }

    public static function __anon_16853(): Void {
    }

    public static function __anon_16855(): Void {
    }

    public static function __anon_16856(hero: __ClosureCtx_7146): Void {
        (switch (hero) { case __ClosureCtx_7146.Ctx(__param, _): __param; }).spr.get_anim().play("yes", null, null).onEnd(() -> (switch (hero) { case __ClosureCtx_7146.Ctx(_, __param): __param; }).cm.signal("anim"));
    }

    public static function __anon_16858(): Void {
    }
}
