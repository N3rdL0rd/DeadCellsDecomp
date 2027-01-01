// This file has been completely decompiled.
import libs.data.GetText;

class ItemTools {
    public static function getBlueprintLocalizedName(item: Data.Item): String {
        if (item.id != Data.ItemKind.SnakeSwordWeapon && item.id != Data.ItemKind.SnakeSwordWeaponAlt) {
            if (item.id == Data.ItemKind.TickScytheLeft) {
                return Lang.t.get("Faux-griffe",null);
            }
            return Lang.t.get(item.name, null);
        }
        return Lang.t.get("DLCP_SNAKE_SWORD_UNLOCK_NAME",null);
    }

    public static function hasTag(item: Data.Item, tagId: String): Bool {
        var tags = item.tags;
        var i = 0;
        while (i < tags.length) {
            var tag = tags[i++];
            if (tagId == tag.tagId.toString()) {
                return true;
            }
        }
        return false;
    }
}

class MobTools {
    public static function hasTag(mob: Data.Mob, tagId: String): Bool {
        for (tag in mob.mobTags.castArray()) {
            if (tagId == tag.tagId.toString()) {
                return true;
            }
        }
        return false;
    }
}
