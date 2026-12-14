// This file has been completely decompiled.
package tool.mainSkills.blackboards;

class MainSkillBlackBoard implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.blackboards.MainSkillBlackBoard);

    public var __uid: Int;

    public function new() {
        var var5: Int = hxbit.Serializer.SEQ << 24;
        var var8: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var8;
        this.__uid = var5 | var8;
    }

    public function get_user(): User {
        return Main.ME.user;
    }

    public function get_game(): pr.Game {
        return Main.ME.user.game;
    }

    public function getCLID(): Int {
        return tool.mainSkills.blackboards.MainSkillBlackBoard.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.mainSkills.blackboards.MainSkillBlackBoard.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
    }
}
