// This file has been completely decompiled.
package en.inter.npc;

import level.Room;

class Docker extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.Docker);
    public static var __eclids: Array<Int> = [5062, 151, 47977, 38538];

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.Docker);
        super.autoPlace(r, "docker", null);
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        this.dir = -1;
        this.greetDistance = 10;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/fisherman.atlas"), "npcEndgame", 0.5, 0.8074, Const.DP_ROOM_MAIN, null, null, null);
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
    }

    public override function getCLID(): Int {
        return en.inter.npc.Docker.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Docker.__eclids;
    }
}
