// This file has been completely decompiled.
package en.inter.exit;

import cine.ExitLevelStairs;
import libs.data.GetText;

enum __ClosureCtx_11092 {
    Ctx(arg0: Int, arg1: Bool);
}

class RichterCastleExit extends en.inter.exit.BgDoor {
    public static var __eclids: Array<Int> = [22698, 20446, 52268, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.exit.RichterCastleExit);

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String, _destName: String, _destColor: Null<Int>, shouldServeAsTp: Null<Bool> = false) {
        super(lvl, x, y, destLevel, _destName, _destColor, shouldServeAsTp);
    }

    public override function startExitCinematic(hero: en.Hero): Void {
        var gameCine: ExitLevelStairs = new ExitLevelStairs(this._level.game, hero, this, null);
        var richterCells: Int = hero.cells;
        var tpSwordFound: Bool = hero.hasBlueprint("TPSword") && !Main.ME.user.itemMeta.hasRevealedItem("TPSword");
        gameCine.cm.onAllComplete = function() {
            Main.ME.launchGame(LaunchMode.LoadSave, null, null);
            Main.ME.mainSignals.userLoaded.add(function() {
                if (tpSwordFound) {
                    Main.ME.user.story.counters.set("richterCastleTpSword", 1);
                }
                Main.ME.user.story.counters.set("richterCastleComplete", 1);
                var user: User = Main.ME.user;
                user.deathCells += richterCells;
            }, true, null, null);
        };
    }

    public override function getDestName(): String {
        return GetText.inlineL113(Lang.t, "Next level", null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.RichterCastleExit.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.exit.RichterCastleExit.__clid;
    }

    public static function __anon_25267(richterCells: __ClosureCtx_11092): Void {
        Main.ME.launchGame(LaunchMode.LoadSave, null, null);
        Main.ME.mainSignals.userLoaded.add(function() {
        if ((switch (richterCells) { case __ClosureCtx_11092.Ctx(_, __param): __param; })) {
            Main.ME.user.story.counters.set("richterCastleTpSword", 1);
        }
        Main.ME.user.story.counters.set("richterCastleComplete", 1);
        var user2: User = Main.ME.user;
        user2.deathCells += (switch (richterCells) { case __ClosureCtx_11092.Ctx(__param, _): __param; });
    }, true, null, null);
    }
}
