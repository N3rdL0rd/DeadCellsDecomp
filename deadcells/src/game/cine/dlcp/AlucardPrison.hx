// This file has been completely decompiled.
package cine.dlcp;

class AlucardPrison extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, npc: en.inter.npc.AlucardNpc) {
        super();
        var story: tool.StoryManager = pr.Game.ME.user.story;
        this.hero = h;
        this.cm.create({
            this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
            pr.Game.ME.curLevel.fx.attackAnnounce(npc);
            npc.headFlip = npc.dirTo(this.hero) != npc.dir;
            this.heroWalkUntil(this.hero, (npc.cx + 3 * -npc.dir) * 24, this.hero.dirTo(npc), (null : (Void -> Void)));
            end;
            this.hero.lookAt(npc);
            pr.Game.ME.curLevel.viewport.track(npc, null);
            100;
            npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_1", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_2", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_3", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_4", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_5", null), null, null, null);
            end;
            pr.Game.ME.curLevel.viewport.track(this.hero, null);
            this.closeAllSays();
            npc.onEndCine(true);
            this.destroyed = true;
        });
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.hero != null && pr.Game.ME.curLevel.viewport != null) {
            pr.Game.ME.curLevel.viewport.track(this.hero, false);
        }
    }
}
