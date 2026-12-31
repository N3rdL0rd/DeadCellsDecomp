// This file has been completely decompiled.
package cine.queen;

import level.LevelMap;
import libs.data.GetText;

class QueenDefeated extends GameCinematic {
    public var hero: en.Hero;
    public var queen: en.mob.boss.Queen;

    public function new(queen: en.mob.boss.Queen, _onEnd: (Void -> Void)) {
        super();
        this.hero = pr.Game.ME.hero;
        this.queen = queen;
        var hasKing: Bool = this.hero.hasSkin("king", null);
        var dialogEnd: String;
        if (hasKing) {
            dialogEnd = Lang.t.get("I wish things had turned out otherwise. Cursed be the Malaise! || Queen last words with king",null);
        } else {
            dialogEnd = Lang.t.get("I guess... the die is cast then... || Queen last words",null);
        }
        var curLevelMap: LevelMap = pr.Game.ME.curLevel.map;
        var n: Int = queen.cx + 2 * queen.dir;
        var n2: Int = queen.cy + 1;
        var validPos: Bool = curLevelMap.hasColl(n, n2);
        if (!validPos) {
            var dir: Int = (-queen.dir >= 0 ? 1 : -1);
            if (queen.onDirChange != null && queen.dir != dir) {
                queen.onDirChange(dir);
            }
            @:bypassAccessor queen.dir = dir;
        }
        this.cm.create({
            queen.spr.get_anim().play("idleDeathLoop", null, null).onEnd(() -> this.cm.signal("anim")).play("deathLoop", 99999, true);
            1600 >> pr.Game.ME.curLevel.viewport.shakeS(0.1, 1.1, 3.0);
            1600 >> pr.Game.ME.curLevel.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), (queen.cx + queen.xr) * 24.0, (queen.cy + queen.yr) * 24.0 - queen.hei * 0.5, null, null, null);
            end("anim");
            queen.say(dialogEnd, null, null, null);
            3000;
            queen.closeSay();
            500;
            this.destroyed = true;
        });
        this.onDisposeCb = _onEnd;
    }
}
