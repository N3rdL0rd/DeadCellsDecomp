// This file has been completely decompiled.
class CdbKindsByName {
    public static var roomMarker: haxe.ds.StringMap<String>;

    public static function getRoomMarkerKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (roomMarker == null) {
            roomMarker = new haxe.ds.StringMap<String>();
            var varArr: Array<Data.RoomMarker> = Data.roomMarker.all;
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                roomMarker.set(k.id.toString(), k.id.toString());
            }
        }
        if (!roomMarker.exists(name)) {
            throw "CdbKindsByName: unknown roomMarker \"" + name + "\"";
        }
        return roomMarker.get(name);
    }

    public static var lightConf: haxe.ds.StringMap<String>;

    public static function getLightConfKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (lightConf == null) {
            lightConf = new haxe.ds.StringMap<String>();
            var varArr: Array<Data.LightConf> = Data.lightConf.all;
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                lightConf.set(k.name.toString(), k.name.toString());
            }
        }
        if (!lightConf.exists(name)) {
            throw "CdbKindsByName: unknown lightConf \"" + name + "\"";
        }
        return lightConf.get(name);
    }

    public static var mob: haxe.ds.StringMap<String>;

    public static function getMobKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (mob == null) {
            mob = new haxe.ds.StringMap<String>();
            var varArr: Array<Data.Mob> = Data.mob.all;
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                mob.set(k.id.toString(), k.id.toString());
            }
        }
        if (!mob.exists(name)) {
            throw "CdbKindsByName: unknown mob \"" + name + "\"";
        }
        return mob.get(name);
    }

    public static var item: haxe.ds.StringMap<String>;

    public static function getItemKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (item == null) {
            item = new haxe.ds.StringMap<String>();
            var varArr: Array<Data.Item> = Data.item.all;
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                item.set(k.id.toString(), k.id.toString());
            }
        }
        if (!item.exists(name)) {
            throw "CdbKindsByName: unknown item \"" + name + "\"";
        }
        return item.get(name);
    }

    public static var level: haxe.ds.StringMap<String>;

    public static function getLevelKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (level == null) {
            level = new haxe.ds.StringMap<String>();
            var varArr: Array<Data.Level> = Data.level.all;
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                level.set(k.id.toString(), k.id.toString());
            }
        }
        if (!level.exists(name)) {
            throw "CdbKindsByName: unknown level \"" + name + "\"";
        }
        return level.get(name);
    }

    public static var layer: haxe.ds.StringMap<String>;

    public static function getLayerKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (layer == null) {
            layer = new haxe.ds.StringMap<String>();
            var varArr: Array<Data.Layer> = Data.layer.all;
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                layer.set(k.id.toString(), k.id.toString());
            }
        }
        if (!layer.exists(name)) {
            throw "CdbKindsByName: unknown layer \"" + name + "\"";
        }
        return layer.get(name);
    }

    public static var dlc: haxe.ds.StringMap<String>;

    public static function getDlcKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (dlc == null) {
            dlc = new haxe.ds.StringMap<String>();
            var varArr: Array<Data.Dlc> = Data.dlc.all;
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                dlc.set(k.id.toString(), k.id.toString());
            }
        }
        if (!dlc.exists(name)) {
            throw "CdbKindsByName: unknown dlc \"" + name + "\"";
        }
        return dlc.get(name);
    }
}
