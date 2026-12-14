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
}

class Key {
    public var slotIndex: Int;
    public var name: String;
    public var hashCode: Int;

    public function new() {
        this.hashCode = 0;
        this.slotIndex = 0;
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
