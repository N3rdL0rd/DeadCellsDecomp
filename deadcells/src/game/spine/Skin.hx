// This file has been completely decompiled.
package spine;

class Skin {
    public var name: String;
    public var attachments: haxe.ds.IntMap<Array<Dynamic>>;
    public var lookup: spine.Skin.Key;
    public var keyPool: spine.support.utils.Pool;

    public function new(name: String) {
        this.keyPool = new KeyPool(64);
        this.lookup = new spine.Skin.Key();
        this.attachments = new haxe.ds.IntMap<Array<Dynamic>>();
        if (name == null) {
            throw new spine.support.error.IllegalArgumentException("name cannot be null.");
        }
        this.name = name;
    }

    public function toString(): String {
        return this.name;
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }

    extern public inline function addAttachment(slotIndex: Int, name: String, attachment: spine.attachments.Attachment): Void {
        if (attachment == null) {
            throw new spine.support.error.IllegalArgumentException("attachment cannot be null.");
        }
        if (slotIndex < 0) {
            throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
        }
        var key: spine.Skin.Key = this.keyPool.obtain();
        key.set(slotIndex, name);
        (this.attachments : spine.support.utils.AttachmentMap.AttachmentMap).put(key, attachment);
    }

    extern public inline function getAttachment(slotIndex: Int, name: String): spine.attachments.Attachment {
        if (slotIndex < 0) {
            throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
        }
        this.lookup.set(slotIndex, name);
        return (this.attachments : spine.support.utils.AttachmentMap.AttachmentMap).get(this.lookup);
    }
}

class Key {
    public var slotIndex: Int;
    public var name: String;
    public var hashCode: Int;

    public function new() {
        this.hashCode = 0;
        this.slotIndex = 0;
    }

    extern public inline function set(slotIndex: Int, name: String): Void {
        if (name == null) {
            throw new spine.support.error.IllegalArgumentException("name cannot be null.");
        }
        this.slotIndex = slotIndex;
        this.name = name;
        var code: Float = 31 * (31 + spine.Skin.Key.hashString(name)) + slotIndex;
        this.hashCode = Std.int(code);
    }

    extern public inline function getHashCode(): Int {
        return this.hashCode;
    }

    extern public inline function equals(object: Dynamic): Bool {
        if (object == null) {
            return false;
        }
        var other: spine.Skin.Key = object;
        if (this.slotIndex != other.slotIndex) {
            return false;
        }
        if (this.name != other.name) {
            return false;
        }
        return true;
    }

    extern public static inline function hashString(str: String): Int {
        var hash: Int = 0;
        if (str.length == 0) {
            return hash;
        }
        for (i in 0...str.length) {
            var chr: Null<Int> = str.charCodeAt(i);
            hash = ((hash << 5) - hash) + chr;
        }
        return hash;
    }
}

@:native("spine._Skin.KeyPool")
class KeyPool extends spine.support.utils.Pool {
    public function new(initialCapacity: Int) {
        super(initialCapacity, 999999999);
    }

    public override function newObject(): Dynamic {
        return new spine.Skin.Key();
    }
}
