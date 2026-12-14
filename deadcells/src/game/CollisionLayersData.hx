// This file has been completely decompiled.
class CollisionLayersData {
    public static var collisionLayers: haxe.ds.IntMap<Int> = cast (__anon_37940)();

    public static function __anon_37940(): haxe.ds.IntMap<Int> {
        var intMap: haxe.ds.IntMap<Int> = new haxe.ds.IntMap<Int>();
        intMap.set(0, 0);
        intMap.set(1073741824, 79 | 1073741824);
        intMap.set(1, 79 | 1073741824 | 16);
        intMap.set(2, 79 | 1073741824 | 32);
        intMap.set(4, 1 | 2);
        intMap.set(8, 1 | 2);
        intMap.set(16, 1);
        intMap.set(32, 2);
        intMap.set(64, 79 | 1073741824);
        return intMap;
    }
}
