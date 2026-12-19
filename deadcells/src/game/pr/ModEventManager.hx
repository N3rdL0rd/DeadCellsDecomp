// This file has been completely decompiled.
package pr;

import level.LevelMap;
import level.Room;
import libs.Process;

class ModEventManager extends Process {
    public static var instance: pr.ModEventManager;

    public var onHeroEnteredExitRoom: tool.mod.Event;
    public var onHeroDies: tool.mod.Event;
    public var lastRoom: String;

    public function new() {
        this.lastRoom = "";
        this.onHeroDies = new tool.mod.Event();
        this.onHeroEnteredExitRoom = new tool.mod.Event();
        super(null);
        pr.ModEventManager.instance = this;
    }

    public static function get_instance(): pr.ModEventManager {
        if (pr.ModEventManager.p_Instance == null) {
            pr.ModEventManager.p_Instance = new pr.ModEventManager();
        }
        return pr.ModEventManager.p_Instance;
    }

    public static var p_Instance: pr.ModEventManager;

    public function heroDies(): Void {
        this.onHeroDies.invoke(null);
    }

    public override function update(): Void {
        if (pr.Game.ME != null && pr.Game.ME.hero != null) {
            var hero4: en.Hero = pr.Game.ME.hero;
            var var5: Room;
            if (hero4._level == null) {
                var5 = null;
            } else {
                var var8: LevelMap;
                if (hero4._level == null) {
                    var8 = null;
                } else {
                    var8 = hero4._level.map;
                }
                var5 = var8.getRoomAt(hero4.cx, hero4.cy);
            }
            if (var5 != null) {
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                var var26: Room;
                if (hero2._level == null) {
                    var26 = null;
                } else {
                    var var28: LevelMap;
                    if (hero2._level == null) {
                        var28 = null;
                    } else {
                        var28 = hero2._level.map;
                    }
                    var26 = var28.getRoomAt(hero2.cx, hero2.cy);
                }
                var roomName: String;
                roomName = var26.name;
                if (this.lastRoom != roomName) {
                    var hero3: en.Hero;
                    hero3 = pr.Game.ME.hero;
                    var var35: Room;
                    if (hero3._level == null) {
                        var35 = null;
                    } else {
                        var var37: LevelMap;
                        if (hero3._level == null) {
                            var37 = null;
                        } else {
                            var37 = hero3._level.map;
                        }
                        var35 = var37.getRoomAt(hero3.cx, hero3.cy);
                    }
                    if (var35.rType == "Exit" && this.lastRoom != roomName) {
                        this.onHeroEnteredExitRoom.invoke(roomName);
                    }
                    this.lastRoom = roomName;
                }
            }
        }
    }
}
