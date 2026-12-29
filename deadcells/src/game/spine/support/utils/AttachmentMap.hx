// This file has been completely decompiled.
package spine.support.utils;

abstract AttachmentMap(haxe.ds.IntMap<std.Array<Dynamic>>) from haxe.ds.IntMap<std.Array<Dynamic>> to haxe.ds.IntMap<std.Array<Dynamic>> {
    public function put(key: spine.Skin.Key, value: spine.attachments.Attachment): Void {
        var hashCode: Int = key.hashCode;
        var entries: std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = (cast this : haxe.ds.IntMap<std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>>>).get(hashCode);
        if (entries == null) {
            entries = ([] : std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>>);
            (cast this : haxe.ds.IntMap<std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>>>).set(hashCode, entries);
        }
        var i: Int = 0;
        var didSet: Bool = false;
        var traversal = entries;
        for (entry in traversal) {
            var entryKey: spine.Skin.Key;
            entryKey = entry.key;
            var var20: Bool;
            if (key == null) {
                var20 = false;
            } else {
                var var18: spine.Skin.Key;
                var18 = cast(key, spine.Skin.Key);
                if (entryKey.slotIndex != var18.slotIndex) {
                    var20 = false;
                } else {
                    var20 = entryKey.name == var18.name;
                }
            }
            if (var20) {
                entries[i].key = key;
                entries[i].value = value;
                didSet = true;
                break;
            }
            i++;
        }
        if (!didSet) {
            entries.push(new spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>(key, value));
        }
    }
    public function entries(): std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> {
        var entries: std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = ([] : std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>>);
        var entryList: { function hasNext(): Bool; function next(): std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>>; } = (cast this : haxe.ds.IntMap<std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>>>).iterator();
        while (entryList.hasNext()) {
            var entryList1: std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = entryList.next();
            for (entry in entryList1) {
                entries.push(entry);
            }
        }
        return entries;
    }


    extern public inline function get(key: spine.Skin.Key, defaultValue: spine.attachments.Attachment = null): spine.attachments.Attachment {
        var entries: std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = (cast this : haxe.ds.IntMap<std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>>>).get(key.getHashCode());
        var result: spine.attachments.Attachment = defaultValue;
        if (entries != null) {
            for (i in 0...entries.length) {
                var entry: spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment> = entries[i];
                if ((entry.key : spine.Skin.Key).equals(key)) {
                    result = entry.value;
                    break;
                }
            }
        }
        return result;
    }
}

class Entry<T, T1> {
    public var key: T;
    public var value: T1;

    public function new(key: Dynamic, value: Dynamic) {
        this.key = key;
        this.value = value;
    }
}
