// This file has been completely decompiled.
package tool.mainSkills.blackboards;

class MainSkillBlackBoard implements hxbit.Serializable {
    public function new() {
    }

    public function get_user(): User {
        return Main.ME.user;
    }

    public function get_game(): pr.Game {
        return Main.ME.user.game;
    }

}
