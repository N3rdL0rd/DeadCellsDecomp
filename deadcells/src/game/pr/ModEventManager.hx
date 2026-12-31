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
            var roomAt: Room;
            if (hero4._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (hero4._level == null ? null : hero4._level.map);
                roomAt = levelMap.getRoomAt(hero4.cx, hero4.cy);
            }
            if (roomAt != null) {
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                var roomAt2: Room;
                if (hero2._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = (hero2._level == null ? null : hero2._level.map);
                    roomAt2 = levelMap2.getRoomAt(hero2.cx, hero2.cy);
                }
                var roomName: String;
                roomName = roomAt2.name;
                if (this.lastRoom != roomName) {
                    var hero3: en.Hero;
                    hero3 = pr.Game.ME.hero;
                    var roomAt3: Room;
                    if (hero3._level == null) {
                        roomAt3 = null;
                    } else {
                        var levelMap3: LevelMap = (hero3._level == null ? null : hero3._level.map);
                        roomAt3 = levelMap3.getRoomAt(hero3.cx, hero3.cy);
                    }
                    if (roomAt3.rType == "Exit" && this.lastRoom != roomName) {
                        this.onHeroEnteredExitRoom.invoke(roomName);
                    }
                    this.lastRoom = roomName;
                }
            }
        }
    }
}
