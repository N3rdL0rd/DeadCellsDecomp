// This file has been completely decompiled.
package level.lore;

import cine.dlcp.EncounterAlucard;
import level.LoreManager;
import level.Room;
import libs.heaps.slib.HSprite;

class AlucardIntroRoom extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(AlucardIntroRoom);

    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

    public override function onDropLoot(e: en.inter.Examinable, by: Entity, examinableId: String): Void {
        super.onDropLoot(e, by, examinableId);
        var shieldSpr: HSprite = super.getSprite("ukood_shield");
        if (shieldSpr != null && shieldSpr != null && shieldSpr.parent != null) {
            shieldSpr.parent.removeChild(shieldSpr);
        }
    }

    public override function onCustomEvent(id: String, e: en.inter.Examinable): Void {
        super.onCustomEvent(id, e);
        var h: en.Hero = pr.Game.ME.hero;
        switch (id) {
            case "stealAluShield":
                tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "AlucardShield", e.cx, e.cy - 1);
                this.get_viewport().bumpDir(pr.Game.ME.hero.dir, null);
                this.get_viewport().shakeS(0.2, 0.4, 1.0);
                var la: level.LevelAudio = this.level.lAudio;
                var loader = hxd.Res.get_loader();
                la.playEvent((cast loader.loadCache("sfx/cine/rtc_alucard_shield_loot.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            case "wakeAlucard":
                new EncounterAlucard(h);
        }
    }

    public override function onCreateExaminable(custId: String, exam: en.inter.Examinable): Bool {
        return !(custId == "alucoffin" && cast(pr.Game.ME.user.story.getNpcProgress(NpcId.AlucardNpc), Int) > 0);
    }

    public override function getCLID(): Int {
        return AlucardIntroRoom.__clid;
    }
}
