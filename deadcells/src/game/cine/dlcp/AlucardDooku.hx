// This file has been completely decompiled.
package cine.dlcp;

class AlucardDooku extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, npc: en.inter.npc.AlucardNpc) {
        super();
        var user: User = pr.Game.ME.user;
        this.hero = h;
        this.cm.create({
            this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            this.heroWalkUntil(this.hero, ((npc.cx + 3 * npc.dir) * 24), this.hero.dirTo(npc), (null : (Void -> Void)));
            end;
            this.hero.lookAt(npc);
            pr.Game.ME.curLevel.viewport.track(npc, null);
            100;
            npc.say(Lang.t.get("DLCP_ALUCARD_DOOKU_CINE_1", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_ALUCARD_DOOKU_CINE_2", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_ALUCARD_DOOKU_CINE_3", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_ALUCARD_DOOKU_CINE_4", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_ALUCARD_DOOKU_CINE_5", null), null, null, null);
            end;
            if (!user.itemMeta.hasRevealedItem("Alucard") && !user.itemMeta.hasUnlockedItem("Alucard")) {
                user.itemMeta.revealItem("Alucard", true);
                pr.Game.ME.log.blueprint("Alucard", "Always", true, false);
            }
            pr.Game.ME.curLevel.viewport.track(this.hero, null);
            this.closeAllSays();
            npc.onEndCine();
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
