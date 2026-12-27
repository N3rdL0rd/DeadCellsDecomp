// This file has been completely decompiled.
package spine.support.graphics;

class TextureAtlas {
    public var pages: Array<AtlasPage>;
    public var regions: Array<spine.support.graphics.TextureAtlas.AtlasRegion>;
    public var textureLoader: spine.support.graphics.TextureLoader;

    public function new(object: String, textureLoader: spine.support.graphics.TextureLoader) {
        this.regions = new Array();
        this.pages = new Array();
        if (object == null) {
            return;
        }
        this.load(Std.string(object), textureLoader);
    }

    public function load(atlasText: String, textureLoader: spine.support.graphics.TextureLoader): Void {
        if (textureLoader == null) {
            throw new spine.support.error.IllegalArgumentException("textureLoader cannot be null.");
        }
        this.textureLoader = textureLoader;
        var reader: spine.support.graphics.TextureAtlas.Reader = new spine.support.graphics.TextureAtlas.Reader(atlasText);
        var tuple: Array<Dynamic> = [null, null, null, null];
        var page: spine.support.graphics.TextureAtlas.AtlasPage = null;
        while (true) {
            var line: String = reader.readLine();
            if (line == null) {
                break;
            }
            line = reader.trim(line);
            if (line.length == 0) {
                page = null;
            } else {
                if (page == null) {
                    var atlasPage: spine.support.graphics.TextureAtlas.AtlasPage = new spine.support.graphics.TextureAtlas.AtlasPage();
                    page = atlasPage;
                    page.name = line;
                    if (reader.readTuple(cast tuple) == 2) {
                        atlasPage.width = cast(Std.parseInt(tuple[0]), Int);
                        atlasPage.height = cast(Std.parseInt(tuple[1]), Int);
                        reader.readTuple(cast tuple);
                    }
                    page.format = tuple[0];
                    reader.readTuple(cast tuple);
                    page.minFilter = tuple[0];
                    page.magFilter = tuple[1];
                    var direction: String = reader.readValue();
                    page.uWrap = spine.support.graphics.TextureWrap.clampToEdge;
                    page.vWrap = spine.support.graphics.TextureWrap.clampToEdge;
                    if (direction == "x") {
                        atlasPage.uWrap = spine.support.graphics.TextureWrap.repeat;
                    } else if (direction == "y") {
                        atlasPage.vWrap = spine.support.graphics.TextureWrap.repeat;
                    } else if (direction == "xy") {
                        atlasPage.uWrap = atlasPage.vWrap = spine.support.graphics.TextureWrap.repeat;
                    }
                    textureLoader.loadPage(page, line);
                    this.pages[this.pages.length] = page;
                } else {
                    var region: spine.support.graphics.TextureAtlas.AtlasRegion = new spine.support.graphics.TextureAtlas.AtlasRegion();
                    region.name = line;
                    region.page = page;
                    region.rotate = reader.readValue() == "true";
                    reader.readTuple(cast tuple);
                    var x: Int = cast(Std.parseInt(tuple[0]), Int);
                    var y: Int = cast(Std.parseInt(tuple[1]), Int);
                    reader.readTuple(cast tuple);
                    var width: Int = cast(Std.parseInt(tuple[0]), Int);
                    var height: Int = cast(Std.parseInt(tuple[1]), Int);
                    region.u = x / page.width;
                    region.v = y / page.height;
                    if (region.rotate) {
                        region.u2 = (x + height) / page.width;
                        region.v2 = (y + width) / page.height;
                    } else {
                        region.u2 = (x + width) / page.width;
                        region.v2 = (y + height) / page.height;
                    }
                    region.x = x;
                    region.y = y;
                    region.width = Std.int(Math.abs(width));
                    region.height = Std.int(Math.abs(height));
                    if (reader.readTuple(cast tuple) == 4) {
                        region.splits = new Array<Int>();
                        if (reader.readTuple(cast tuple) == 4) {
                            region.pads = cast [cast(Std.parseInt(tuple[0]), Int), cast(Std.parseInt(tuple[1]), Int), cast(Std.parseInt(tuple[2]), Int), cast(Std.parseInt(tuple[3]), Int)];
                            reader.readTuple(cast tuple);
                        }
                    }
                    region.originalWidth = cast(Std.parseInt(tuple[0]), Int);
                    region.originalHeight = cast(Std.parseInt(tuple[1]), Int);
                    if (region.rotate) {
                        region.packedWidth = region.originalHeight;
                        region.packedHeight = region.originalWidth;
                    } else {
                        region.packedWidth = region.originalWidth;
                        region.packedHeight = region.originalHeight;
                    }
                    reader.readTuple(cast tuple);
                    region.offsetX = cast(Std.parseInt(tuple[0]), Int);
                    region.offsetY = cast(Std.parseInt(tuple[1]), Int);
                    region.index = cast(Std.parseInt(reader.readValue()), Int);
                    textureLoader.loadRegion(region);
                    this.regions[this.regions.length] = region;
                }
            }
        }
    }

    public function findRegion(name: String): spine.support.graphics.TextureAtlas.AtlasRegion {
        var i: Int = 0;
        var n: Int = this.regions.length;
        while (i < n) {
            if (this.regions[i].name == name) {
                return this.regions[i];
            }
            i++;
        }
        return null;
    }
}

class Reader {
    public var lines: Array<Dynamic>;
    public var index: Int;

    public function new(text: String) {
        this.lines = StringTools.replace(StringTools.replace(StringTools.trim(text), "\r\n", "\n"), "\r", "\n").split("\n");
        this.index = 0;
    }

    public function trim(value: String): String {
        return StringTools.trim(value);
    }

    public function readLine(): String {
        if (this.index >= this.lines.length) {
            return null;
        }
        var dyn: Dynamic = this.lines[this.index++];
        var var10: String = (dyn == null ? null : Std.string(dyn));
        return var10;
    }

    public function readValue(): String {
        var line: String = this.readLine();
        var colon: Int = line.indexOf(":", null);
        if (colon == -1) {
            throw new spine.support.error.Error("Invalid line: " + line);
        }
        return this.trim(line.substring(colon + 1, null));
    }

    public function readTuple(tuple: Array<Dynamic>): Int {
        var line: String = this.readLine();
        var colon: Int = line.indexOf(":", null);
        if (colon == -1) {
            throw new spine.support.error.Error("Invalid line: " + line);
        }
        var i: Int = 0;
        var lastMatch: Int = colon + 1;
        while (i < 3) {
            var comma: Int = line.indexOf(",", lastMatch);
            if (comma == -1) {
                break;
            }
            tuple[i] = this.trim(line.substr(lastMatch, comma - lastMatch));
            lastMatch = comma + 1;
            i++;
        }
        tuple[i] = this.trim(line.substring(lastMatch, null));
        return i + 1;
    }
}

class AtlasPage {
    public var name: String;
    public var format: String;
    public var minFilter: String;
    public var magFilter: String;
    public var uWrap: spine.support.graphics.TextureWrap;
    public var vWrap: spine.support.graphics.TextureWrap;
    public var rendererObject: Dynamic;
    public var width: Int;
    public var height: Int;

    public function new() {
    }
}

class AtlasRegion extends spine.support.graphics.TextureRegion {
    public var name: String;
    public var x: Int;
    public var y: Int;
    public var width: Int;
    public var height: Int;
    public var packedWidth: Int;
    public var packedHeight: Int;
    public var offsetX: Float;
    public var offsetY: Float;
    public var originalWidth: Int;
    public var originalHeight: Int;
    public var index: Int;
    public var rotate: Bool;
    public var splits: Array<Int>;
    public var pads: Array<Int>;
    public var page: spine.support.graphics.TextureAtlas.AtlasPage;

    public function new() {
        this.rotate = false;
        this.index = 0;
        this.originalHeight = 0;
        this.originalWidth = 0;
        this.offsetY = 0.0;
        this.offsetX = 0.0;
        this.packedHeight = 0;
        this.packedWidth = 0;
        this.height = 0;
        this.width = 0;
        this.y = 0;
        this.x = 0;
        super();
    }
}
