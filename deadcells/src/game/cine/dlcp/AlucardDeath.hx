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
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        var audioTmp = pr.Game.ME.curLevel.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/cine/rtc_death_arena_alucard.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
    }, 0, null);
        this.cm.__add(() -> {
        var hero: en.Hero = this.hero;
        var this2: AlucardDeath = this;
        this2.heroWalkUntil(this.hero, ((npc.cx + 3 * npc.dir) * 24), ((npc == null ? hero.dir : ((hero.cx + hero.xr) * 24.0 > (npc.cx + npc.xr) * 24.0 ? -1 : 1)) : Int), (null : (Void -> Void)));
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
        npc.spr.get_anim().play("alucardBatFly", null, null).loop(null);
    }, 0, null);
        this.cm.__add(() -> {
        var dir: Int;
        var hero: en.Hero = this.hero;
        if (hero == null) {
            dir = npc.dir;
        } else {
            var value: Float = npc.cx + npc.xr;
            dir = ((hero.cx + hero.xr) * 24.0 < value * 24.0 ? -1 : 1);
        }
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (npc.onDirChange != null && npc.dir != dir2) {
            npc.onDirChange(dir2);
        }
        @:bypassAccessor npc.dir = dir2;
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;

        var _tween: Tween = curLevelTw.create_(function(): Dynamic { return npc.spr.x; }, function(basePosX_cap: Dynamic) {
        var spr: HSprite = npc.spr;
        spr.x = cast(basePosX_cap, Float);
    }, basePosX, (npc.cx + npc.xr) * 24.0, TType.TBurnIn, cast 2000);
        }, 0, null);
        this.cm.__add(function(): Void {
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;

        var _tween: Tween = curLevelTw.create_(function(): Dynamic { return npc.spr.y; }, function(basePosY_cap: Dynamic) {
        var spr: HSprite = npc.spr;
        spr.y = cast(basePosY_cap, Float);
    }, basePosY, (npc.cy + npc.yr) * 24.0, TType.TBurnIn, cast 2000);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 2000, null);
        this.cm.__add(function(): Void {
        var reverse: AnimManager = npc.spr.get_anim().play("alucardMorphBat", null, null).reverse();
        if (!reverse.destroyed && reverse.stack.length > 0) {
            reverse.stack[reverse.stack.length - 1].speed = 0.4;
        }
        reverse.onEnd(() -> this.cm.signal("next"));
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "next");
        this.cm.__add(function(): Void {
        var play: AnimManager = npc.spr.get_anim().play("alucardCoffinTPStart", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.4;
        }
        play.onEnd(() -> this.cm.signal("next1"));
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "next1");
        this.cm.__add(function(): Void {
        var play: AnimManager = npc.spr.get_anim().play("alucardCoffinTP", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.4;
        }
        play.onEnd(() -> this.cm.signal("next2"));
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(2.0, 2.0, 0.1);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.landHeavy((npc.cx + npc.xr) * 24.0, (npc.cy + npc.yr) * 24.0, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "next2");
        this.cm.__add(function(): Void {
        npc.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        npc.hei = 60.0;
    }, 0, null);
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_1", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_2", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_3", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_4", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_DEATH_CINE_5", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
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
