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
        var roomAt: Room;
        for (fe in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 8781) : Array<en.FocusEntity>)) {
            var roomAt2: Room;
            if (fe._level == null) {
                roomAt2 = null;
            } else {
                var levelMap: LevelMap = (fe._level == null ? null : fe._level.map);
                roomAt2 = levelMap.getRoomAt(fe.cx, fe.cy);
            }
            if (tailor._level == null) {
                roomAt = null;
            } else {
                var levelMap2: LevelMap = (tailor._level == null ? null : tailor._level.map);
                roomAt = levelMap2.getRoomAt(tailor.cx, tailor.cy);
            }
            if (roomAt == roomAt2) {
                fe.isActive = false;
            }
        }
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
    }, 0, null);
        this.cm.__add(function(): Void {
        var hero: en.Hero = this.hero;
        this.heroWalkUntil(this.hero, (daughter.cx - 3) * 24, cast((daughter == null ? hero.dir : ((hero.cx + hero.xr) * 24.0 > (daughter.cx + daughter.xr) * 24.0 ? -1 : 1)), Int), (null : (Void -> Void)));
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
