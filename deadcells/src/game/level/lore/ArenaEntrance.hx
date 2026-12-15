// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class ArenaEntrance extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(ArenaEntrance);

    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

    public override function onDropLoot(e: en.inter.Examinable, by: Entity, examinableId: String): Void {
        super.onDropLoot(e, by, examinableId);
        var loreAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Lore);
        if (e.customId == "trevorcabinet") {
            var cabinetSpr: HSprite = super.getSprite("trevorPainting");
            var cabinetClose: HSprite = new HSprite(loreAtlas, "trevorPaintingOff", 0, null);
            if (null != null) {
                null.addChild(cabinetClose);
            }
            var cabinetClosePivot: SpritePivot = cabinetClose.pivot;
            cabinetClosePivot.centerFactorX = 0.0;
            cabinetClosePivot.centerFactorY = 0.0;
            cabinetClosePivot.usingFactor = true;
            cabinetClosePivot.isUndefined = false;
            if (null != null) {
                cabinetClose.smooth = null;
            }
            cabinetClose.posChanged = true;
            cabinetClose.x = cabinetSpr.x;
            cabinetClose.posChanged = true;
            cabinetClose.y = cabinetSpr.y;
            this.level.scroller.addChildAt(cabinetClose, Const.DP_ROOM_WALLS);
            var var24: Null<Float> = 0.15;
            var var25: Null<Float> = 0.3;
            if (var25 == null) {
                var25 = 0.1;
            }
            if (var24 == null) {
                var24 = 0.35;
            }
            this.get_fx().customMask(16777215, cast(var24, Float), 0.04, cast(var25, Float), cast(var25, Float) * 1.5, null);
            if (cabinetSpr != null && cabinetSpr.parent != null) {
                cabinetSpr.parent.removeChild(cabinetSpr);
            }
        }
        if (e.customId == "syphastatue") {
            var spr: HSprite = super.getSprite("syphaStatue");
            var sprOff: HSprite = new HSprite(loreAtlas, "syphaStatueOff", 0, null);
            if (null != null) {
                null.addChild(sprOff);
            }
            var sprOffPivot: SpritePivot = sprOff.pivot;
            sprOffPivot.centerFactorX = 0.0;
            sprOffPivot.centerFactorY = 0.0;
            sprOffPivot.usingFactor = true;
            sprOffPivot.isUndefined = false;
            if (null != null) {
                sprOff.smooth = null;
            }
            sprOff.posChanged = true;
            sprOff.x = spr.x;
            sprOff.posChanged = true;
            sprOff.y = spr.y;
            this.level.scroller.addChildAt(sprOff, Const.DP_ROOM_BACK_DECO);
            var var72: Null<Float> = 0.15;
            var var74: Null<Float> = 0.3;
            if (var74 == null) {
                var74 = 0.1;
            }
            if (var72 == null) {
                var72 = 0.35;
            }
            this.get_fx().customMask(16777215, cast(var72, Float), 0.04, cast(var74, Float), cast(var74, Float) * 1.5, null);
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

    public override function getCLID(): Int {
        return ArenaEntrance.__clid;
    }
}
