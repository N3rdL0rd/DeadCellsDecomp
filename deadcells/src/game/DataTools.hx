// This file has been completely decompiled.
import libs.data.GetText;

class ItemTools {
    public static function getBlueprintLocalizedName(item: Rows.ItemRow2): String {
        if (item.id != "SnakeSwordWeapon" && item.id != "SnakeSwordWeaponAlt") {
            if (item.id == "TickScytheLeft") {
                return GetText.inlineL113(Lang.t, "Faux-griffe", null);
            }
            return Lang.t.get(item.name, null);
        }
        return GetText.inlineL113(Lang.t, "DLCP_SNAKE_SWORD_UNLOCK_NAME", null);
    }

    public static function hasTag(item: Rows.ItemRow2, tagId: String): Bool {
        var tags = item.tags;
        var i = 0;
        while (i < tags.length) {
            var tag = tags[i++];
            if (tagId == tag.tag) {
                return true;
            }
        }
        return false;
    }
}

class MobTools {
    public static function hasTag(mob: Rows.MobRow, tagId: String): Bool {
        for (tag in mob.mobTags) {
            if (tagId == tag.tag) {
                return true;
            }
        }
        return false;
    }
}
