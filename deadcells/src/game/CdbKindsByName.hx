// This file has been completely decompiled.
class CdbKindsByName {
    public static var roomMarker: haxe.ds.StringMap<String>;

    public static function getRoomMarkerKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.roomMarker == null) {
            CdbKindsByName.roomMarker = new haxe.ds.StringMap<String>();
            var varArr: Array<{ @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: Rows.ItemRowIcon; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }> = cast (cast (Data.roomMarker.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.roomMarker.set(k.id, k.id);
            }
        }
        if (!CdbKindsByName.roomMarker.exists(name)) {
            throw "CdbKindsByName: unknown roomMarker \"" + name + "\"";
        }
        return CdbKindsByName.roomMarker.get(name);
    }

    public static var lightConf: haxe.ds.StringMap<String>;

    public static function getLightConfKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.lightConf == null) {
            CdbKindsByName.lightConf = new haxe.ds.StringMap<String>();
            var varArr: Array<{ var animated: Bool; var color: Int; var decayPower: Dynamic; var decayStart: Dynamic; var depth: Dynamic; var disableWallShadows: Bool; var intensity: Dynamic; var name: String; var radius: Dynamic; }> = cast (cast (Data.lightConf.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.lightConf.set(k.name, k.name);
            }
        }
        if (!CdbKindsByName.lightConf.exists(name)) {
            throw "CdbKindsByName: unknown lightConf \"" + name + "\"";
        }
        return CdbKindsByName.lightConf.get(name);
    }

    public static var mob: haxe.ds.StringMap<String>;

    public static function getMobKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.mob == null) {
            CdbKindsByName.mob = new haxe.ds.StringMap<String>();
            var varArr: Array<Rows.MobRow> = cast (cast (Data.mob.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.mob.set(k.id, k.id);
            }
        }
        if (!CdbKindsByName.mob.exists(name)) {
            throw "CdbKindsByName: unknown mob \"" + name + "\"";
        }
        return CdbKindsByName.mob.get(name);
    }

    public static var item: haxe.ds.StringMap<String>;

    public static function getItemKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.item == null) {
            CdbKindsByName.item = new haxe.ds.StringMap<String>();
            var varArr: Array<Rows.ItemRow2> = cast (cast (Data.item.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.item.set(k.id, k.id);
            }
        }
        if (!CdbKindsByName.item.exists(name)) {
            throw "CdbKindsByName: unknown item \"" + name + "\"";
        }
        return CdbKindsByName.item.get(name);
    }

    public static var level: haxe.ds.StringMap<String>;

    public static function getLevelKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.level == null) {
            CdbKindsByName.level = new haxe.ds.StringMap<String>();
            var varArr: Array<Rows.LevelRow2> = cast (cast (Data.level.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.level.set(k.id, k.id);
            }
        }
        if (!CdbKindsByName.level.exists(name)) {
            throw "CdbKindsByName: unknown level \"" + name + "\"";
        }
        return CdbKindsByName.level.get(name);
    }

    public static var layer: haxe.ds.StringMap<String>;

    public static function getLayerKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.layer == null) {
            CdbKindsByName.layer = new haxe.ds.StringMap<String>();
            var varArr: Array<{ var id: String; }> = cast (cast (Data.layer.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.layer.set(k.id, k.id);
            }
        }
        if (!CdbKindsByName.layer.exists(name)) {
            throw "CdbKindsByName: unknown layer \"" + name + "\"";
        }
        return CdbKindsByName.layer.get(name);
    }

    public static var dlc: haxe.ds.StringMap<String>;

    public static function getDlcKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.dlc == null) {
            CdbKindsByName.dlc = new haxe.ds.StringMap<String>();
            var varArr: Array<{ var icon: Rows.ItemRowIcon; var id: String; var lockByDefault: Bool; var pressHidden: Bool; }> = cast (cast (Data.dlc.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.dlc.set(k.id, k.id);
            }
        }
        if (!CdbKindsByName.dlc.exists(name)) {
            throw "CdbKindsByName: unknown dlc \"" + name + "\"";
        }
        return CdbKindsByName.dlc.get(name);
    }







}
