// This file has been completely decompiled.
package cine.dlcp;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class AlucardDeath extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, npc: en.inter.npc.AlucardNpc) {
        super();
        var story: tool.StoryManager = pr.Game.ME.user.story;
        this.hero = h;
        var basePosX: Float = npc.spr.x;
        var basePosY: Float = npc.spr.y;
        this.cm.create({
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_death_arena_alucard, null, null, null);
            this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
            this.heroWalkUntil(this.hero, ((npc.cx + 3 * npc.dir) * 24), this.hero.dirTo(npc), (null : (Void -> Void)));
            end;
            this.hero.lookAt(npc);
            pr.Game.ME.curLevel.viewport.track(npc, null);
            npc.spr.get_anim().play("alucardBatFly", null, null).loop(null);
            @:step {
                var dir: Int;
                var hero: en.Hero = this.hero;
                if (hero == null) {
                    dir = npc.dir;
                } else {
                    var npcCellX: Float = npc.cx + npc.xr;
                    dir = ((hero.cx + hero.xr) * 24.0 < npcCellX * 24.0 ? -1 : 1);
                }
                npc.dir = dir;
            };
            pr.Game.ME.curLevel.tw.createMs(npc.spr.x, basePosX>(npc.cx + npc.xr) * 24.0, TType.TBurnIn, 2000);
            pr.Game.ME.curLevel.tw.createMs(npc.spr.y, basePosY>(npc.cy + npc.yr) * 24.0, TType.TBurnIn, 2000);
            2000;
            npc.spr.get_anim().play("alucardMorphBat", null, null).reverse().setSpeed(0.4).onEnd(() -> this.cm.signal("next"));
            end("next");
            npc.spr.get_anim().play("alucardCoffinTPStart", null, null).setSpeed(0.4).onEnd(() -> this.cm.signal("next1"));
            end("next1");
            npc.spr.get_anim().play("alucardCoffinTP", null, null).setSpeed(0.4).onEnd(() -> this.cm.signal("next2"));
            pr.Game.ME.curLevel.viewport.shakeS(2.0, 2.0, 0.1);
            pr.Game.ME.curLevel.fx.landHeavy((npc.cx + npc.xr) * 24.0, (npc.cy + npc.yr) * 24.0, null, null);
            end("next2");
            npc.spr.get_anim().stopWithStateAnims();
            npc.hei = 60.0;
            npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_1", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_2", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_3", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_4", null), null, null, null);
            end;
            npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_5", null), null, null, null);
            end;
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
