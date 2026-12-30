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
            dialogEnd = GetText.inlineL113(Lang.t, "I wish things had turned out otherwise. Cursed be the Malaise! || Queen last words with king", null);
        } else {
            dialogEnd = GetText.inlineL113(Lang.t, "I guess... the die is cast then... || Queen last words", null);
        }
        var curLevelMap: LevelMap = pr.Game.ME.curLevel.map;
        var var38: Int = queen.cx + 2 * queen.dir;
        var var41: Int = queen.cy + 1;
        var validPos: Bool = curLevelMap.hasColl(var38, var41);
        if (!validPos) {
            var var58: Int = (-queen.dir >= 0 ? 1 : -1);
            if (queen.onDirChange != null && queen.dir != var58) {
                queen.onDirChange(var58);
            }
            @:bypassAccessor queen.dir = var58;
        }
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {

        queen.spr.get_anim().play("idleDeathLoop", null, null).onEnd(() -> this.cm.signal("anim")).play("deathLoop", 99999, true);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {
            pr.Game.ME.curLevel.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), (queen.cx + queen.xr) * 24.0, (queen.cy + queen.yr) * 24.0 - queen.hei * 0.5, null, null, null);
        }, 1600, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "anim");
        this.cm.__add(function(): Void {

        queen.say(dialogEnd, null, null, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 3000, null);
        this.cm.__add(function(): Void {
        queen.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        this.onDisposeCb = _onEnd;
    }






}
