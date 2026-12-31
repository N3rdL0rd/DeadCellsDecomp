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
        var tailor: en.inter.npc.Tailor = (cast pr.Game.ME.curLevel.entitiesByClass.get(21542) : Array<en.inter.npc.Tailor>)[0];
        var roomAt: Room;
        for (fe in (cast pr.Game.ME.curLevel.entitiesByClass.get(8781) : Array<en.FocusEntity>)) {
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
        this.cm.create({
            this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
            this.heroWalkUntil(this.hero, (daughter.cx - 3) * 24, this.hero.dirTo(daughter), (null : (Void -> Void)));
            end;
            this.hero.lookAt(daughter);
            pr.Game.ME.curLevel.viewport.track(daughter, null);
            500;
            tailor.say(Lang.t.get("U34_TAILOR_CINE_1", null), null, -24, null);
            end;
            tailor.closeSay();
            daughter.say(Lang.t.get("U34_TAILORDAUGHTER_CINE_1", null), null, null, null);
            end;
            daughter.say(Lang.t.get("U34_TAILORDAUGHTER_CINE_2", null), null, null, null);
            end;
            daughter.closeSay();
            tailor.say(Lang.t.get("U34_TAILOR_CINE_2", null), null, -24, null);
            end;
            tailor.closeSay();
            daughter.say(Lang.t.get("U34_TAILORDAUGHTER_CINE_3", null), null, null, null);
            end;
            daughter.closeSay();
            tailor.say(Lang.t.get("U34_TAILOR_CINE_3", null), null, -24, null);
            end;
            tailor.closeSay();
            daughter.say(Lang.t.get("U34_TAILORDAUGHTER_CINE_4", null), null, null, null);
            end;
            daughter.closeSay();
            tailor.say(Lang.t.get("U34_TAILOR_CINE_4", null), null, -24, null);
            end;
            pr.Game.ME.curLevel.viewport.track(this.hero, null);
            this.closeAllSays();
            daughter.onEndCine();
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
