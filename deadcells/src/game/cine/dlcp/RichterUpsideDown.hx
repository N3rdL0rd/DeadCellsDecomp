// This file has been completely decompiled.
package cine.dlcp;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(() -> {
        var hero: en.Hero = this.hero;
        var this2: RichterUpsideDown = this;
        this2.heroWalkUntil(this.hero, ((npc.cx + 3 * -npc.dir) * 24), ((npc == null ? hero.dir : ((hero.cx + hero.xr) * 24.0 > (npc.cx + npc.xr) * 24.0 ? -1 : 1)) : Int), (null : (Void -> Void)));
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        this.hero.lookAt(npc);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(npc, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 100, null);
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_RICHTER_UPSIDE_DOWN_CINE_1", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_RICHTER_UPSIDE_DOWN_CINE_2", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_RICHTER_UPSIDE_DOWN_CINE_3", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(() -> {
        var hero: en.Hero = this.hero;
        var this2: RichterUpsideDown = this;
        this2.heroWalkUntil(this.hero, ((npc.cx + 2 * -npc.dir) * 24), ((npc == null ? hero.dir : ((hero.cx + hero.xr) * 24.0 > (npc.cx + npc.xr) * 24.0 ? -1 : 1)) : Int), (null : (Void -> Void)));
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("kickChest", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 600, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.footKick(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp = pr.Game.ME.curLevel.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.3, 0.6);
    }, 0, null);
        this.cm.__add(function() {
        var pivot: SpritePivot;
        var libGroup: LibGroup;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        var npcCage: HSprite = npc.cage;
                npcCage.set(null, "upsideDownCage", 1);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        var play: AnimManager = npc.spr.get_anim().play("npcRichterJump", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.3;
        }
        play.onEnd(() -> this.cm.signal("jumped"));
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 200, null);
        this.cm.__add(function(): Void {
        npc.setDepth(Const.DP_ROOM_MAIN);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "jumped");
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        npc.onEndCine();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.hero != null && pr.Game.ME.curLevel.viewport != null) {
            pr.Game.ME.curLevel.viewport.track(this.hero, false);
        }
    }
}
