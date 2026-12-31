#if deadcells_debug_console
import Module.Data;
import light.LightedLayers;

/**
    `-D deadcells_debug_console`: console commands for the debugging features the
    game has code for but no way to switch on.
**/
class DebugCommands {
    /** Flags the game tests for. `flag <name>` also accepts any other name. **/
    static var FLAGS:Array<{name:String, help:String}> = [
        {name: "area", help: "draw hitboxes and attack areas"},
        {name: "elights", help: "draw light sources"},
        {name: "markers", help: "draw debug markers: fall respawn and teleport candidates, and more"},
        {name: "loot", help: "draw boiler room loot placement"},
        {name: "rally", help: "log health rally"},
        {name: "pet", help: "log pet attack results"},
        {name: "out", help: "log out-of-game mobs"},
        {name: "itemId", help: "log item cooldown saves"},
        {name: "active", help: "mark the cells of active items (needs markers)"},
        {name: "demon", help: "demon targeting debugging (needs markers to draw)"},
        {name: "aggTel", help: "aggressive teleport debugging"},
        {name: "noTrack", help: "stop the camera changing its target"},
    ];

    /** Draws the markers whose bodies were compiled out of the game. **/
    public static function marker(fx:Fx, x:Float, y:Float, radius:Float, color:Null<Int>, durationS:Null<Float>):Void {
        if (ui.Console.ME.flags.exists("markers"))
            fx.debugCircle(x, y, radius, color == null ? 0xFF00FF : color, 1.0, 0.0, durationS == null ? 1.0 : durationS);
    }

    public static function register(console:ui.Console):Void {
        console.addCommand("flag", "Toggle a debug flag, or list them", [{name: "name", t: AString, opt: true}], function(?name:String) {
            if (name == null) {
                for (flag in FLAGS)
                    console.log('${console.flags.exists(flag.name) ? "[x]" : "[ ]"} ${flag.name}: ${flag.help}');
                return;
            }
            if (!console.flags.remove(name))
                console.flags.set(name, true);
            console.log('$name ${console.flags.exists(name) ? "ON" : "OFF"}');
        });

        console.addCommand("hud", "Toggle the performance and position HUD", [], function() {
            var hud = ui.DebugHud.ME;
            if (hud == null)
                hud = new ui.DebugHud();
            var show = !hud.root.visible;
            hud.root.visible = show;
            if (show) {
                console.flags.remove(ui.Console.HIDE_DEBUG);
                hud.refreshGraphicsObjectsTimer.run();
                hud.onResize();
            }
        });

        console.addCommand("freecam", "Toggle the free camera", [], function() {
            var game = pr.Game.ME;
            if (game == null || game.curLevel == null)
                return;
            var level = game.curLevel;
            level.viewportDebug = !level.viewportDebug;
            if (level.viewportDebug) {
                level.viewport.stopTracking();
                level.controller.rightDeadZone = 0.2;
                level.viewport.dx = level.viewport.dy = 0.0;
            } else if (game.hero != null && game.hero._level == level) {
                level.viewport.track(game.hero, false);
            }
            console.log('free camera ${level.viewportDebug ? "ON" : "OFF"}');
        });

        console.addCommand("level", "Start a run in a level, or list the level ids", [{name: "id", t: AString, opt: true}], function(?id:String) {
            var levels:Array<Rows.LevelRow2> = cast(cast Data.level.all);
            var ids = [for (level in levels) level.id];
            if (id == null) {
                var i = 0;
                while (i < ids.length) {
                    console.log(ids.slice(i, i + 6).join(", "));
                    i += 6;
                }
                return;
            }
            if (ids.indexOf(id) < 0) {
                console.logError('Unknown level $id');
                return;
            }
            var options = Main.ME.options;
            if (options.debug == null)
                options.debug = {};
            options.debug.level = id;
            Main.ME.launchGame(LaunchMode.Debug(false, false, false), null, null);
        });

        console.addCommand("capture", "Save the render targets of the next frame to capture/", [], function() {
            var layers = tool.ObjectHelper.getChildOfType(LightedLayers, new hxd.impl.ArrayIterator<h2d.Object>(cast Boot.ME.s2d.children));
            if (layers == null) {
                console.logError("No level is being drawn");
                return;
            }
            (cast layers : LightedLayers).captureFrameRTs = true;
            console.log("Saving render targets to capture/");
        });
    }
}
#end
