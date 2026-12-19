// This file has been completely decompiled.
package en.inter.door;

class MariaDoor extends en.inter.door.LockedDoor {
    public static var __eclids: Array<Int> = [65215, 13827, 30924, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.MariaDoor);

    public function new(lvl: pr.Level, cx: Int, cy: Int, key: String, customId: String) {
        super(lvl, cx, cy, key, customId);
    }

    public override function init(): Void {
        super.init();
        var userStory: tool.StoryManager = this._level.game.user.story;
        var var6: Null<Int>;
        if (userStory.counters.exists("mariaFree")) {
            var6 = userStory.counters.get("mariaFree");
        } else {
            var6 = 0;
        }
        if (var6 == 1 && this._closed) {
            super.open(-1, null, null);
        }
    }

    public override function openWithAKick(by: en.Hero): Void {
        super.openWithAKick(by);
        this._level.game.user.story.counters.set("mariaFree", 1);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.MariaDoor.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.door.MariaDoor.__clid;
    }
}
