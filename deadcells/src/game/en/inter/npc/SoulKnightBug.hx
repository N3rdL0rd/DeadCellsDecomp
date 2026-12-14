// This file has been completely decompiled.
package en.inter.npc;

import level.Room;

class SoulKnightBug extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.SoulKnightBug);
    public static var __eclids: Array<Int> = [8961, 151, 47977, 38538];

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.SoulKnightBug);
        super.autoPlace(r, null, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/legacyBug.atlas"), "idle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("idle", 0, 0.3, null, true, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public function onBlueprintsDropped(): Void {
        this.spr.get_anim().removeAllStateAnims();
        this.spr.get_anim().stopWithStateAnims();
    }

    public override function getCLID(): Int {
        return en.inter.npc.SoulKnightBug.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.SoulKnightBug.__eclids;
    }
}
