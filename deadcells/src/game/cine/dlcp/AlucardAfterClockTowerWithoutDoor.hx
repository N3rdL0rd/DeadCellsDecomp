// This file has been completely decompiled.
package cine.dlcp;

import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;



class AlucardAfterClockTowerWithoutDoor extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, npc: en.inter.npc.AlucardNpc) {
        super();
        var story: tool.StoryManager = pr.Game.ME.user.story;
        this.hero = h;
        var basePosX: Float = (npc.cx + npc.xr) * 24.0;
        var basePosY: Float = (npc.cy + npc.yr) * 24.0;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(() -> {
        var var25: Int;
        var hero2: en.Hero = this.hero;
        var var17: AlucardAfterClockTowerWithoutDoor = this;
        var hero3: en.Hero = this.hero;
        var var10: Float = (npc.cx - 3 * -npc.dir) * 24;
        if (npc == null) {
            var25 = hero2.dir;
        } else {
            var var27: Float = hero2.cx + hero2.xr;
            var25 = ((npc.cx + npc.xr) * 24.0 < var27 * 24.0 ? -1 : 1);
        }
        var17.heroWalkUntil(hero3, var10, var25, 2.0, null);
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
        npc.say(Lang.t.get("DLCP_ALUCARD_CLOCK_NO_DOOR_CINE_1", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_CLOCK_NO_DOOR_CINE_2", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_CLOCK_NO_DOOR_CINE_3", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {

        var play2: AnimManager = npc.spr.get_anim().play("alucardMorphBat", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.4;
        }
        play2.onEnd(() -> this.cm.signal("next"));
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "next");
        this.cm.__add(function() {
        var loop2: AnimManager = npc.spr.get_anim().play("alucardBatFly", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.4;
        }
    }, 0, null);
        this.cm.__add(function() {
        if (npc.onDirChange != null && npc.dir != 1) {
            npc.onDirChange(1);
        }
        npc.dir = 1;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var var6: (Void -> Dynamic) = () -> (npc.cx + npc.xr) * 24.0;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = function(basePosX_cap: Dynamic) {
        var curLevelTw: Float = cast(basePosX_cap, Float);
        npc.setPosPixel(curLevelTw, (npc.cy + npc.yr) * 24.0);
    };
        var9 = var8;
        var _tween: Tween = curLevelTw.create_(var7, var9, basePosX, (npc.cx + npc.xr) * 24.0 + 700.0, TType.TBurnIn, 6500.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var var6: (Void -> Dynamic) = () -> (npc.cy + npc.yr) * 24.0;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = function(basePosY_cap: Dynamic) {
        var curLevelTw: Float = cast(basePosY_cap, Float);
        npc.setPosPixel((npc.cx + npc.xr) * 24.0, curLevelTw);
    };
        var9 = var8;
        var _tween: Tween = curLevelTw.create_(var7, var9, basePosY, (npc.cy + npc.yr) * 24.0 - 500.0, TType.TBurnIn, 6500.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        npc.setDepth(Const.DP_FOREGROUND);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("what", null, null).onEnd(() -> this.cm.signal("next1"));
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "next1");
        this.cm.__add(function(): Void {
        story.counters.set("alucardInClockTowerWithoutDoor", 1);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.closeAllSays();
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
