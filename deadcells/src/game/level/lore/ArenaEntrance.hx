// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class ArenaEntrance extends LoreManager {
    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

    public override function onDropLoot(e: en.inter.Examinable, by: Entity, examinableId: String): Void {
        super.onDropLoot(e, by, examinableId);
        var loreAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Lore);
        if (e.customId == "trevorcabinet") {
            var cabinetSpr: HSprite = super.getSprite("trevorPainting");
            var cabinetClose: HSprite = loreAtlas.h_get("trevorPaintingOff");
            cabinetClose.x = cabinetSpr.x;
            cabinetClose.y = cabinetSpr.y;
            this.level.scroller.addChildAt(cabinetClose, Const.DP_ROOM_WALLS);
            this.get_fx().flashMask(16777215, 0.15, 0.3);
            if (cabinetSpr != null && cabinetSpr.parent != null) {
                cabinetSpr.parent.removeChild(cabinetSpr);
            }
        }
        if (e.customId == "syphastatue") {
            var spr: HSprite = super.getSprite("syphaStatue");
            var sprOff: HSprite = loreAtlas.h_get("syphaStatueOff");
            sprOff.x = spr.x;
            sprOff.y = spr.y;
            this.level.scroller.addChildAt(sprOff, Const.DP_ROOM_BACK_DECO);
            this.get_fx().flashMask(16777215, 0.15, 0.3);
            if (spr != null && spr.parent != null) {
                spr.parent.removeChild(spr);
            }
        }
    }

    public override function onCreateExaminable(custId: String, exam: en.inter.Examinable): Bool {
        super.onCreateExaminable(custId, exam);
        if (custId == "trevorcabinet" && (pr.Game.ME.user.itemMeta.hasRevealedItem("Trevor") || pr.Game.ME.user.itemMeta.hasUnlockedItem("Trevor"))) {
            return false;
        }
        if (custId == "syphastatue" && (pr.Game.ME.user.itemMeta.hasRevealedItem("Sypha") || pr.Game.ME.user.itemMeta.hasUnlockedItem("Sypha"))) {
            return false;
        }
        return true;
    }
}
