// This file has been completely decompiled.
package tiled;

class Tmx {
    public static var CLEAR_UPPER_BITS: Int = 536870911;
    public static var FLIPPED_HORIZONTALLY_FLAG: Int = -2147483648;
    public static var FLIPPED_VERTICALLY_FLAG: Int = 1073741824;
    public static var cachedTilesets: haxe.ds.StringMap<Xml> = new haxe.ds.StringMap();

    public var formatVersion: String;
    public var tiledVersion: String;
    public var tileWidth: Int;
    public var tileHeight: Int;
    public var width: Int;
    public var height: Int;
    public var backgroundColor: Int;
    public var properties: haxe.ds.StringMap<String>;
    public var rootLayer: tiled.TmxGroupLayer;
    public var tilesetImages: haxe.ds.IntMap<tiled.TmxTilesetImage>;
    public var tilesetGIDs: haxe.ds.StringMap<Int>;
    public var tilesetGIDPaths: haxe.ds.IntMap<Dynamic>;
    public var objectTypes: haxe.ds.StringMap<haxe.ds.StringMap<String>>;

    public function new() {
        this.formatVersion = "unknown";
        this.tiledVersion = "unknown";
        this.tileWidth = 32;
        this.tileHeight = 32;
        this.width = 100;
        this.height = 100;
        this.backgroundColor = -7763575;
        this.properties = new haxe.ds.StringMap<String>();
        this.tilesetImages = new haxe.ds.IntMap<tiled.TmxTilesetImage>();
        this.tilesetGIDs = new haxe.ds.StringMap<Int>();
        this.tilesetGIDPaths = new haxe.ds.IntMap<Dynamic>();
        this.rootLayer = new tiled.TmxGroupLayer();
        this.objectTypes = null;
    }
}
