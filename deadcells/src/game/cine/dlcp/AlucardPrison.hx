// This file has been completely decompiled.
package cine.dlcp;

enum __ClosureCtx_7250 {
    Ctx(arg0: en.inter.npc.AlucardNpc, arg1: cine.dlcp.AlucardPrison);
}

class AlucardPrison extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, npc: en.inter.npc.AlucardNpc) {
        super();
        var story: tool.StoryManager = pr.Game.ME.user.story;
        this.hero = h;
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(npc), 0, null);
        this.cm.__add((__anon_17513).bind(__ClosureCtx_7250.Ctx(npc, this)), 0, null);
        this.cm.__add(() -> {
        var var25: Int;
        var hero2: en.Hero = this.hero;
        var var17: cine.dlcp.AlucardPrison = this;
        var hero3: en.Hero = this.hero;
        var var10: Float = (npc.cx + 3 * -npc.dir) * 24;
        if (npc == null) {
            var25 = hero2.dir;
        } else {
            var var27: Float = hero2.cx + hero2.xr;
            var25 = ((npc.cx + npc.xr) * 24.0 < var27 * 24.0 ? -1 : 1);
        }
        var17.heroWalkUntil(hero3, var10, var25, 2.0, null);
        return;
    }, 0, null);
        this.cm.__add(__anon_17515, 0, "");
        this.cm.__add(() -> this.hero.lookAt(npc), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(npc, null), 0, null);
        this.cm.__add(__anon_17518, 100, null);
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_1", null), null, null, null), 0, null);
        this.cm.__add(__anon_17520, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_2", null), null, null, null), 0, null);
        this.cm.__add(__anon_17522, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_3", null), null, null, null), 0, null);
        this.cm.__add(__anon_17524, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_4", null), null, null, null), 0, null);
        this.cm.__add(__anon_17526, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_5", null), null, null, null), 0, null);
        this.cm.__add(__anon_17528, 0, "");
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.hero, null), 0, null);
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> npc.onEndCine(true), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.hero != null && pr.Game.ME.curLevel.viewport != null) {
            pr.Game.ME.curLevel.viewport.track(this.hero, false);
        }
    }

    public static function __anon_17513(npc: __ClosureCtx_7250): Void {
        var var6: Int;
        var hero2: en.Hero = (switch (npc) { case __ClosureCtx_7250.Ctx(_, __param): __param; }).hero;
        var var4: en.inter.npc.AlucardNpc = (switch (npc) { case __ClosureCtx_7250.Ctx(__param, _): __param; });
        if (hero2 == null) {
            var6 = (switch (npc) { case __ClosureCtx_7250.Ctx(__param, _): __param; }).dir;
        } else {
            var var15: Float = (switch (npc) { case __ClosureCtx_7250.Ctx(__param, _): __param; }).cx + (switch (npc) { case __ClosureCtx_7250.Ctx(__param, _): __param; }).xr;
            var6 = ((hero2.cx + hero2.xr) * 24.0 < var15 * 24.0 ? -1 : 1);
        }
        var4.headFlip = var6 != (switch (npc) { case __ClosureCtx_7250.Ctx(__param, _): __param; }).dir;
    }

    public static function __anon_17515(): Void {
    }

    public static function __anon_17518(): Void {
    }

    public static function __anon_17520(): Void {
    }

    public static function __anon_17522(): Void {
    }

    public static function __anon_17524(): Void {
    }

    public static function __anon_17526(): Void {
    }

    public static function __anon_17528(): Void {
    }
}
