// This file has been completely decompiled.
package cine;

import level.LevelTypes.Marker;
import level.Room;
import libs.data.GetText;
import libs.misc.Tweenie;
import ui.LogManager;
class FirstCastleScreamerMeeting extends GameCinematic {
    public var mob: en.mob.Screamer;
    public var levelsDone: Array<pr.Level>;

    public function new(room: Room) {
        var var17: Null<Int>;
        this.levelsDone = ([] : Array<pr.Level>);
        super();
        var cpoint: Marker = room.getMarker("SpecialEquipment", null);
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var userStory2: tool.StoryManager = pr.Game.ME.user.story;
        if (userStory2.counters.exists("hasMetCastleScreamer")) {
            var17 = userStory2.counters.get("hasMetCastleScreamer");
        } else {
            var17 = 0;
        }
        userStory.counters.set("hasMetCastleScreamer", cast(var17, Int) + 1);
        this.mob = this.getScreamerWithScroll(pr.Game.ME.curLevel);
        var var58: pr.Level = this.mob._level;
        if (var58 != pr.Game.ME.curLevel) {
            var oldMob: en.mob.Screamer = this.mob;
            var screamer: en.mob.Screamer = new en.mob.Screamer(pr.Game.ME.curLevel, room.x + cpoint.cx, room.y + cpoint.cy, Std.int((oldMob.brutalityTier + oldMob.survivalTier + oldMob.tacticTier) / 3.0), Std.int((oldMob.brutalityTier + oldMob.survivalTier + oldMob.tacticTier) / 3.0));
            screamer.init();
            this.mob = screamer;
            for (loot in oldMob.loots) {
                this.mob.addToLoot(loot);
            }
            oldMob.us.destroy();
            oldMob.destroy();
        }
        this.mob.us.disposeGfx();
        for (l in this.mob.loots) {
            switch ((l : LootType)) {
                case InvItem(i):
                    if (i.hasTag("TierUpgrade")) {
                        this.mob.us.item = i;
                    }
                default:
            }
        }
        this.mob.us.initGfx();
        this.mob.lockAiS(99999.0);
        this.mob.setPosCase(room.x + cpoint.cx, room.y + cpoint.cy, 0.5, null);
        this.mob.us.setPosCase(room.x + cpoint.cx + 3, room.y + cpoint.cy, 0.5, null);
        var h: en.Hero = pr.Game.ME.hero;
        this.mob.lookAt(h);
        this.cm.__beginNewQueue();
        this.cm.__add(__anon_13211, 100, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(h), 0, null);
        this.cm.__add(__anon_13213, 500, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.mob, null), 0, null);
        this.cm.__add(__anon_13215, 600, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.mob), 0, null);
        this.cm.__add(__anon_13217, 300, null);
        this.cm.__add(function() {
        var arg0Mob: en.mob.Screamer = this.mob;
        this.walkUntil(this.mob, (arg0Mob.cx + arg0Mob.xr) * 24.0 + 48.0, null, 0.35, false, 2.0, null);
    }, 0, null);
        this.cm.__add(__anon_13219, 0, "walk");
        this.cm.__add(__anon_13220, 300, null);
        this.cm.__add(__anon_13221, 0, null);
        this.cm.__add(__anon_13224, 200, null);
        this.cm.__add(() -> this.mob.spr.get_anim().play("atkA", null, null), 0, null);
        this.cm.__add(__anon_13226, 150, null);
        this.cm.__add(() -> this.mob.us.breakIt(), 0, null);
        this.cm.__add(__anon_13228, 200, null);
        this.cm.__add(__anon_13229, 0, null);
        this.cm.__add(__anon_13232, 300, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
        this.onDisposeCb = function() {
        var cdInst: tool.Cooldown.CdInst;
        this.mob.unlockAi();
        var arg0Mob: en.mob.Screamer = this.mob;
        var cd2: tool.Cooldown = arg0Mob.cd;
        var var40: Float = Math.ffloor(5.0 * arg0Mob.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(656408576);
        if (get2 == null || var40 >= get2.frames || !false) {
            if (var40 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var40;
                } else {
                    cdInst = new tool.Cooldown.CdInst(656408576, var40);
                    cd2.fastCheck.set(656408576, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        arg0Mob.isAwake = true;
        arg0Mob.isAlwaysUpdated = true;
        arg0Mob.setNemesisTarget(arg0Mob._level.game.hero);
        var gameLog: LogManager = arg0Mob._level.game.log;
        var langT: GetText = Lang.t;
        var langT2: GetText = Lang.t;
        if (arg0Mob._infos == null) {
            arg0Mob._infos = Data.mob.byId.get(arg0Mob.type);
        }
        gameLog.textWithTitle(langT.get("Un ::name:: !", { _name: langT2.get(arg0Mob._infos.name, null) }), Lang.t.get("Rattrapez le vite !", null), null, null);
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
    };
    }

    public function getLevelUndone(): pr.Level {
        var b: Bool;
        for (le in pr.Game.ME.subLevels) {
            b = true;
            for (ld in this.levelsDone) {
                if (ld == le) {
                    b = false;
                    break;
                }
            }
            if (b) {
                return le;
            }
        }
        throw "There is no Screamer with a Scroll";
    }

    public function getScreamerWithScroll(le: pr.Level): en.mob.Screamer {
        for (s in (cast pr.Level.inlineL41(le.entitiesByClass, 60101) : Array<en.mob.Screamer>)) {
            for (l in s.loots) {
                switch ((l : LootType)) {
                    case InvItem(i):
                        if (i.hasTag("TierUpgrade") && !s.elite) {
                            return s;
                        }
                    default:
                }
            }
        }
        this.levelsDone.push(le);
        return this.getScreamerWithScroll(this.getLevelUndone());
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_13211(): Void {
    }

    public static function __anon_13213(): Void {
    }

    public static function __anon_13215(): Void {
    }

    public static function __anon_13217(): Void {
    }

    public static function __anon_13219(): Void {
    }

    public static function __anon_13220(): Void {
    }

    public static function __anon_13221(): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var7: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        var10 = var9;
        tw2.create_(var8, var10, null, 1.25, null, 200.0).update(curLevelViewport.updateSizes);
    }

    public static function __anon_13224(): Void {
    }

    public static function __anon_13226(): Void {
    }

    public static function __anon_13228(): Void {
    }

    public static function __anon_13229(): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var7: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
    }

    public static function __anon_13232(): Void {
    }
}
