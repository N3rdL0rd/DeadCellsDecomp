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
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(npc, null), 0, null);
        this.cm.__add(() -> hero.lookAt(npc), 0, null);
        this.cm.__add(() -> this.heroWalkUntil(hero, (npc.cx + npc.xr) * 24.0 + npc.dir * 2 * 24, npc.dir, 2.0, null), 0, null);
        this.cm.__add(__anon_16801, 0, "");
        this.cm.__add(() -> hero.lookAt(npc), 0, null);
        this.cm.__add(() -> npc.setHeadFlip(false), 0, null);
        this.cm.__add(() -> npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_1 || Dialog boss rush ARCHITECT first encounter", null), null, null, null), 0, null);
        this.cm.__add(__anon_16805, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_2 || Dialog boss rush ARCHITECT first encounter", null), null, null, null), 0, null);
        this.cm.__add(__anon_16807, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_3 || Dialog boss rush ARCHITECT first encounter", null), null, null, null), 0, null);
        this.cm.__add(__anon_16809, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_4 || Dialog boss rush ARCHITECT first encounter", null), null, null, null), 0, null);
        this.cm.__add(__anon_16811, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("U31_BOSSRUSH_ARCHITECT_TALK_MET_5 || Dialog boss rush ARCHITECT first encounter", null), null, null, null), 0, null);
        this.cm.__add(__anon_16813, 0, "");
        this.cm.__add(() -> {
        var var7: Int = (npc.dir >= 0 ? 1 : -1);
        if (hero.onDirChange != null && hero.dir != var7) {
            hero.onDirChange(var7);
        }
        hero.dir = var7;
        return;
    }, 0, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> npc.closeSay(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, false), 0, null);
        this.cm.__add(() -> npc.onEndCine(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_16801(): Void {
    }

    public static function __anon_16805(): Void {
    }

    public static function __anon_16807(): Void {
    }

    public static function __anon_16809(): Void {
    }

    public static function __anon_16811(): Void {
    }

    public static function __anon_16813(): Void {
    }
}
