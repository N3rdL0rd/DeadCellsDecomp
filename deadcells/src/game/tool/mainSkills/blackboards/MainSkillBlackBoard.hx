// This file has been completely decompiled.
package tool.mainSkills.blackboards;

class MainSkillBlackBoard implements hxbit.Serializable {
    public function new() {
    }

    public var user(get, never): User;
    public function get_user(): User {
        return Main.ME.user;
    }

    public var game(get, never): pr.Game;
    public function get_game(): pr.Game {
        return Main.ME.user.game;
    }
}
