// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.Room;

class TailorDaughterCine extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, daughter: en.inter.npc.TailorDaughter) {
        super();
        var story: tool.StoryManager = pr.Game.ME.user.story;
        this.hero = h;
        var tailor: en.inter.npc.Tailor = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 21542) : Array<en.inter.npc.Tailor>)[0];
        var var21: Room;
        for (fe in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 8781) : Array<en.FocusEntity>)) {
            var var19: Room;
            if (fe._level == null) {
                var19 = null;
            } else {
                var var20: LevelMap = (fe._level == null ? null : fe._level.map);
                var19 = var20.getRoomAt(fe.cx, fe.cy);
            }
            if (tailor._level == null) {
                var21 = null;
            } else {
                var var49: LevelMap = (tailor._level == null ? null : tailor._level.map);
                var21 = var49.getRoomAt(tailor.cx, tailor.cy);
            }
            if (var21 == var19) {
                fe.isActive = false;
            }
        }
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
    }, 0, null);
        this.cm.__add(function(): Void {
        var hero2: en.Hero = this.hero;
        this.heroWalkUntil(this.hero, (daughter.cx - 3) * 24, cast((daughter == null ? hero2.dir : ((hero2.cx + hero2.xr) * 24.0 > (daughter.cx + daughter.xr) * 24.0 ? -1 : 1)), Int), (null : (Void -> Void)));
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.hero.lookAt(daughter);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(daughter, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        tailor.say(Lang.t.get("U34_TAILOR_CINE_1", null), null, -24, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        tailor.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        daughter.say(Lang.t.get("U34_TAILORDAUGHTER_CINE_1", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        daughter.say(Lang.t.get("U34_TAILORDAUGHTER_CINE_2", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        daughter.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        tailor.say(Lang.t.get("U34_TAILOR_CINE_2", null), null, -24, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        tailor.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        daughter.say(Lang.t.get("U34_TAILORDAUGHTER_CINE_3", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        daughter.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        tailor.say(Lang.t.get("U34_TAILOR_CINE_3", null), null, -24, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        tailor.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        daughter.say(Lang.t.get("U34_TAILORDAUGHTER_CINE_4", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        daughter.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        tailor.say(Lang.t.get("U34_TAILOR_CINE_4", null), null, -24, null);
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
        daughter.onEndCine();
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
