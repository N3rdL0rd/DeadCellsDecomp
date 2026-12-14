// This file has been completely decompiled.
package cine.queen;

import level.LevelMap;
import libs.data.GetText;

enum __ClosureCtx_7376 {
    Ctx(arg0: en.mob.boss.Queen, arg1: QueenDefeated);
}

enum __ClosureCtx_7380 {
    Ctx(arg0: en.mob.boss.Queen, arg1: String);
}

class QueenDefeated extends GameCinematic {
    public var hero: en.Hero;
    public var queen: en.mob.boss.Queen;

    public function new(queen: en.mob.boss.Queen, _onEnd: (Void -> Void)) {
        var dialogEnd: String;
        super();
        this.hero = pr.Game.ME.hero;
        this.queen = queen;
        if (this.hero.hasSkin("king", null)) {
            dialogEnd = GetText.inlineL113(Lang.t, "I wish things had turned out otherwise. Cursed be the Malaise! || Queen last words with king", null);
        } else {
            dialogEnd = GetText.inlineL113(Lang.t, "I guess... the die is cast then... || Queen last words", null);
        }
        var curLevelMap: LevelMap = pr.Game.ME.curLevel.map;
        var var38: Int = queen.cx + 2 * queen.dir;
        var var41: Int = queen.cy + 1;
        if (!(var38 < 0 || var38 >= curLevelMap.wid || var41 < 0 || var41 >= curLevelMap.hei || curLevelMap.collisions[var38 + var41 * curLevelMap.wid] & 1 != 0)) {
            var var58: Int = (-queen.dir >= 0 ? 1 : -1);
            if (queen.onDirChange != null && queen.dir != var58) {
                queen.onDirChange(var58);
            }
            queen.dir = var58;
        }
        this.cm.__beginNewQueue();
        this.cm.__add((__anon_18143).bind(__ClosureCtx_7376.Ctx(queen, this)), 0, null);
        this.cm.__add(() -> this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.1, 1.1, 3.0), 1600, null), 0, null);
        this.cm.__add((__anon_18147).bind(__ClosureCtx_7376.Ctx(queen, this)), 0, null);
        this.cm.__add(__anon_18149, 0, "anim");
        this.cm.__add((__anon_18150).bind(__ClosureCtx_7380.Ctx(queen, dialogEnd)), 0, null);
        this.cm.__add(__anon_18151, 3000, null);
        this.cm.__add(() -> queen.closeSay(), 0, null);
        this.cm.__add(__anon_18153, 500, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
        this.onDisposeCb = _onEnd;
    }

    public static function __anon_18143(queen: __ClosureCtx_7376): Void {
        (switch (queen) { case __ClosureCtx_7376.Ctx(__param, _): __param; }).spr.get_anim().play("idleDeathLoop", null, null).onEnd(() -> (switch (queen) { case __ClosureCtx_7376.Ctx(_, __param): __param; }).cm.signal("anim")).play("deathLoop", 99999, true);
    }

    public static function __anon_18147(queen: __ClosureCtx_7376): Void {
        (switch (queen) { case __ClosureCtx_7376.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (queen) { case __ClosureCtx_7376.Ctx(__param, _): __param; }).cx + (switch (queen) { case __ClosureCtx_7376.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (queen) { case __ClosureCtx_7376.Ctx(__param, _): __param; }).cy + (switch (queen) { case __ClosureCtx_7376.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (queen) { case __ClosureCtx_7376.Ctx(__param, _): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    public static function __anon_18149(): Void {
    }

    public static function __anon_18150(queen: __ClosureCtx_7380): Void {
        (switch (queen) { case __ClosureCtx_7380.Ctx(__param, _): __param; }).say((switch (queen) { case __ClosureCtx_7380.Ctx(_, __param): __param; }), null, null, null);
    }

    public static function __anon_18151(): Void {
    }

    public static function __anon_18153(): Void {
    }
}
