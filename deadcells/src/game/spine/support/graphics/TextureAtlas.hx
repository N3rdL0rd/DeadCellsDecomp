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
            var line: String;
            line = reader.readLine();
            if (line == null) {
                break;
            }
            var trim2: String = reader.trim(line);
            line = trim2;
            if (line.length == 0) {
                page = null;
            } else {
                var x: Int;
                var y: Int;
                var width: Int;
                var height: Int;
                if (page == null) {
                    var atlasPage: spine.support.graphics.TextureAtlas.AtlasPage;
                    atlasPage = new spine.support.graphics.TextureAtlas.AtlasPage();
                    page = atlasPage;
                    page.name = trim2;
                    if (reader.readTuple(cast tuple) == 2) {
                        var dyn: Dynamic;
                        dyn = tuple[0];
                        var var49: String;
                        if (dyn == null) {
                            var49 = null;
                        } else {
                            var49 = Std.string(dyn);
                        }
                        atlasPage.width = cast(Std.parseInt(var49), Int);
                        var tupleDyn: Dynamic;
                        tupleDyn = tuple[1];
                        var var53: String;
                        if (tupleDyn == null) {
                            var53 = null;
                        } else {
                            var53 = Std.string(tupleDyn);
                        }
                        atlasPage.height = cast(Std.parseInt(var53), Int);
                        reader.readTuple(cast tuple);
                    }
                    var tupleDyn2: Dynamic;
                    tupleDyn2 = tuple[0];
                    var var59: String;
                    if (tupleDyn2 == null) {
                        var59 = null;
                    } else {
                        var59 = Std.string(tupleDyn2);
                    }
                    page.format = var59;
                    reader.readTuple(cast tuple);
                    var tupleDyn3: Dynamic;
                    tupleDyn3 = tuple[0];
                    var var63: String;
                    if (tupleDyn3 == null) {
                        var63 = null;
                    } else {
                        var63 = Std.string(tupleDyn3);
                    }
                    page.minFilter = var63;
                    var tupleDyn4: Dynamic;
                    tupleDyn4 = tuple[1];
                    var var66: String;
                    if (tupleDyn4 == null) {
                        var66 = null;
                    } else {
                        var66 = Std.string(tupleDyn4);
                    }
                    page.magFilter = var66;
                    var direction: String;
                    direction = reader.readValue();
                    page.uWrap = spine.support.graphics.TextureWrap.clampToEdge;
                    page.vWrap = spine.support.graphics.TextureWrap.clampToEdge;
                    if (direction == "x") {
                        atlasPage.uWrap = spine.support.graphics.TextureWrap.repeat;
                    } else {
                        if (direction == "y") {
                            atlasPage.vWrap = spine.support.graphics.TextureWrap.repeat;
                        } else {
                            if (direction == "xy") {
                                atlasPage.uWrap = atlasPage.vWrap = spine.support.graphics.TextureWrap.repeat;
                            }
                        }
                    }
                    textureLoader.loadPage(page, line);
                    var pages2: Array<Dynamic>;
                    pages2 = this.pages;
                    var pagesLength: Int;
                    pagesLength = this.pages.length;
                    pages2[pagesLength] = page;
                } else {
                    var region: spine.support.graphics.TextureAtlas.AtlasRegion;
                    region = new spine.support.graphics.TextureAtlas.AtlasRegion();
                    region.name = trim2;
                    region.page = page;
                    region.rotate = reader.readValue() == "true";
                    reader.readTuple(cast tuple);
                    var tupleDyn5: Dynamic;
                    tupleDyn5 = tuple[0];
                    var var86: String;
                    if (tupleDyn5 == null) {
                        var86 = null;
                    } else {
                        var86 = Std.string(tupleDyn5);
                    }
                    x = cast(Std.parseInt(var86), Int);
                    var tupleDyn6: Dynamic;
                    tupleDyn6 = tuple[1];
                    var var90: String;
                    if (tupleDyn6 == null) {
                        var90 = null;
                    } else {
                        var90 = Std.string(tupleDyn6);
                    }
                    y = cast(Std.parseInt(var90), Int);
                    reader.readTuple(cast tuple);
                    var tupleDyn7: Dynamic;
                    tupleDyn7 = tuple[0];
                    var var94: String;
                    if (tupleDyn7 == null) {
                        var94 = null;
                    } else {
                        var94 = Std.string(tupleDyn7);
                    }
                    width = cast(Std.parseInt(var94), Int);
                    var tupleDyn8: Dynamic;
                    tupleDyn8 = tuple[1];
                    var var97: String;
                    if (tupleDyn8 == null) {
                        var97 = null;
                    } else {
                        var97 = Std.string(tupleDyn8);
                    }
                    height = cast(Std.parseInt(var97), Int);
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
                            var var33: hl.Bytes;
                            var33 = new hl.Bytes(16);
                            var tupleDyn9: Dynamic;
                            tupleDyn9 = tuple[0];
                            var var138: String;
                            if (tupleDyn9 == null) {
                                var138 = null;
                            } else {
                                var138 = Std.string(tupleDyn9);
                            }
                            var parseInt2: Int;
                            parseInt2 = cast(Std.parseInt(var138), Int);
                            var33.setI32(0 << 2, parseInt2);
                            var var142: Int;
                            var142 = 0 + 1;
                            var tupleDyn10: Dynamic;
                            tupleDyn10 = tuple[1];
                            var var145: String;
                            if (tupleDyn10 == null) {
                                var145 = null;
                            } else {
                                var145 = Std.string(tupleDyn10);
                            }
                            var parseInt3: Int;
                            parseInt3 = cast(Std.parseInt(var145), Int);
                            var33.setI32(var142 << 2, parseInt3);
                            var var150: Int;
                            var150 = var142 + 1;
                            var tupleDyn11: Dynamic;
                            tupleDyn11 = tuple[2];
                            var var153: String;
                            if (tupleDyn11 == null) {
                                var153 = null;
                            } else {
                                var153 = Std.string(tupleDyn11);
                            }
                            var parseInt4: Int;
                            parseInt4 = cast(Std.parseInt(var153), Int);
                            var33.setI32(var150 << 2, parseInt4);
                            var tupleDyn12: Dynamic;
                            tupleDyn12 = tuple[3];
                            var var161: String;
                            if (tupleDyn12 == null) {
                                var161 = null;
                            } else {
                                var161 = Std.string(tupleDyn12);
                            }
                            var parseInt5: Int;
                            parseInt5 = cast(Std.parseInt(var161), Int);
                            var33.setI32(var150 + 1 << 2, parseInt5);
                            region.pads = cast hl.types.ArrayBase.allocI32(var33, 4);
                            reader.readTuple(cast tuple);
                        }
                    }
                    var tupleDyn13: Dynamic;
                    tupleDyn13 = tuple[0];
                    var var172: String;
                    if (tupleDyn13 == null) {
                        var172 = null;
                    } else {
                        var172 = Std.string(tupleDyn13);
                    }
                    region.originalWidth = cast(Std.parseInt(var172), Int);
                    var tupleDyn14: Dynamic;
                    tupleDyn14 = tuple[1];
                    var var177: String;
                    if (tupleDyn14 == null) {
                        var177 = null;
                    } else {
                        var177 = Std.string(tupleDyn14);
                    }
                    region.originalHeight = cast(Std.parseInt(var177), Int);
                    if (region.rotate) {
                        region.packedWidth = region.originalHeight;
                        region.packedHeight = region.originalWidth;
                    } else {
                        region.packedWidth = region.originalWidth;
                        region.packedHeight = region.originalHeight;
                    }
                    reader.readTuple(cast tuple);
                    var tupleDyn15: Dynamic;
                    tupleDyn15 = tuple[0];
                    var var188: String;
                    if (tupleDyn15 == null) {
                        var188 = null;
                    } else {
                        var188 = Std.string(tupleDyn15);
                    }
                    region.offsetX = cast(Std.parseInt(var188), Int);
                    var tupleDyn16: Dynamic;
                    tupleDyn16 = tuple[1];
                    var var194: String;
                    if (tupleDyn16 == null) {
                        var194 = null;
                    } else {
                        var194 = Std.string(tupleDyn16);
                    }
                    region.offsetY = cast(Std.parseInt(var194), Int);
                    region.index = cast(Std.parseInt(reader.readValue()), Int);
                    textureLoader.loadRegion(region);
                    var regions2: Array<spine.support.graphics.TextureAtlas.AtlasRegion>;
                    regions2 = cast this.regions;
                    var regionsLength: Int;
                    regionsLength = this.regions.length;
                    regions2[regionsLength] = region;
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
        var var10: String;
        if (dyn == null) {
            var10 = null;
        } else {
            var10 = Std.string(dyn);
        }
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
