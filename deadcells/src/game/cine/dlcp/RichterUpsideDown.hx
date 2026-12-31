// This file has been completely decompiled.
package cine.dlcp;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class RichterUpsideDown extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, npc: en.inter.npc.RichterNpc) {
        super();
        var story: tool.StoryManager = pr.Game.ME.user.story;
        this.hero = h;
        this.cm.create({
            this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            this.heroWalkUntil(this.hero, ((npc.cx + 3 * -npc.dir) * 24), this.hero.dirTo(npc), (null : (Void -> Void)));
            end;
            this.hero.lookAt(npc);
            pr.Game.ME.curLevel.viewport.track(npc, null);
            100;
            npc.say(Lang.t.get("DLCP_RICHTER_UPSIDE_DOWN_CINE_1", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_RICHTER_UPSIDE_DOWN_CINE_2", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_RICHTER_UPSIDE_DOWN_CINE_3", null), null, null, null);
            end;
            this.heroWalkUntil(this.hero, ((npc.cx + 2 * -npc.dir) * 24), this.hero.dirTo(npc), (null : (Void -> Void)));
            end;
            this.hero.spr.get_anim().play("kickChest", null, null);
            600;
            pr.Game.ME.curLevel.fx.footKick(this.hero);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.door_break, 0.75, null, null);
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.3, 0.6);
            npc.cage.set(null, "upsideDownCage", 1);
            500;
            npc.spr.get_anim().play("npcRichterJump", null, null).setSpeed(0.3).onEnd(() -> this.cm.signal("jumped"));
            200;
            npc.setDepth(Const.DP_ROOM_MAIN);
            end("jumped");
            500;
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
