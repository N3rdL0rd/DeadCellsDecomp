// This file has been completely decompiled.
package tiled;

class TmxXmlParser {
    public static var supportedTiledVersion: Array<Dynamic> = ["1.4", "1.5", "1.8"];
    public static var tileLayerFormatHelp: String = ("Please make sure that your .tmx file's Tile Layer Format is set to \"Base64 (zlib compressed)\".\n" + "To check this, open \"Map -> Map Properties...\" in Tiled.");

    public static function parseRes(tmxRes: hxd.res.Resource, objectTypes: haxe.ds.StringMap<haxe.ds.StringMap<String>>): tiled.Tmx {
        return tiled.TmxXmlParser.parseTmx(tmxRes.entry.getBytes(), "res" + "/" + tmxRes.entry.get_path(), objectTypes);
    }
    public static function parseTmx(tmxBytes: haxe.io.Bytes, tmxPath: String, objectTypes: haxe.ds.StringMap<haxe.ds.StringMap<String>>): tiled.Tmx {
        var tmx: tiled.Tmx = new tiled.Tmx();
        tmx.objectTypes = objectTypes;
        var node1: Xml;
        var var99: String;
        var sign: String = tmxBytes.toString().substr(0, 4);
        if (sign == "BTMX") {
            var r: haxe.io.BytesInput = new haxe.io.BytesInput(tmxBytes, null, null);
            r.readByte();
            r.readByte();
            r.readByte();
            r.readByte();
            tmx.formatVersion = tiled.TmxXmlParser.readString(r);
            tmx.tiledVersion = tiled.TmxXmlParser.readString(r);
            tmx.tileWidth = r.readUInt16();
            tmx.tileHeight = r.readUInt16();
            tmx.width = r.readUInt16();
            tmx.height = r.readUInt16();
            tmx.backgroundColor = r.readInt32();
            tmx.properties = tiled.TmxXmlParser.readProperties(r);
            tmx.rootLayer = tiled.TmxXmlParser.readRootLayer(r);
            tiled.TmxXmlParser.readTilesetImages(r, tmx);
            tiled.TmxXmlParser.readTilesetGIDs(r, tmx);
            tiled.TmxXmlParser.readObjectTypes(r, tmx);
        } else {
            var parse2: Xml = Xml.parse(tmxBytes.toString());
            if (parse2.nodeType != Xml.Document && parse2.nodeType != Xml.Element) {
                throw "Invalid nodeType " + (cast ((parse2.nodeType : Xml.XmlType).toString()) : String);
            }
            var xml: Xml = (cast ((cast parse2 : haxe.xml.Access).node.resolve("map")) : Xml);
            if ((cast xml : haxe.xml.Access).has.resolve("version")) {
                tmx.formatVersion = (cast ((cast xml : haxe.xml.Access).att.resolve("version")) : String);
            }
            tmx.tileWidth = cast(Std.parseInt((cast ((cast xml : haxe.xml.Access).att.resolve("tilewidth")) : String)), Int);
            tmx.tileHeight = cast(Std.parseInt((cast ((cast xml : haxe.xml.Access).att.resolve("tileheight")) : String)), Int);
            tmx.width = cast(Std.parseInt((cast ((cast xml : haxe.xml.Access).att.resolve("width")) : String)), Int);
            tmx.height = cast(Std.parseInt((cast ((cast xml : haxe.xml.Access).att.resolve("height")) : String)), Int);
            if ((cast xml : haxe.xml.Access).has.resolve("tiledversion")) {
                tmx.tiledVersion = (cast ((cast xml : haxe.xml.Access).att.resolve("tiledversion")) : String);
            }
            if ((cast xml : haxe.xml.Access).has.resolve("backgroundcolor")) {
                tmx.backgroundColor = tiled.TmxXmlParser.parseColor((cast ((cast xml : haxe.xml.Access).att.resolve("backgroundcolor")) : String));
            }
            if (tiled.TmxXmlParser.supportedTiledVersion.indexOf(tmx.formatVersion.substring(0, 3), null) == -1) {
            }
            if ((cast xml : haxe.xml.Access).has.resolve("infinite") && (cast ((cast xml : haxe.xml.Access).att.resolve("infinite")) : String) != "0") {
                throw "TMX: Infinite maps are not supported. In Tiled, please turn off 'Infinite' in Map Properties.";
            }
            var node: { function hasNext(): Bool; function next(): Xml; } = xml.elements();
            while (node.hasNext()) {
                node1 = node.next();
                if (node1.nodeType == Xml.Document) {
                    var99 = "Document";
                } else {
                    if (node1.nodeType != Xml.Element) {
                        throw "Bad node type, expected Element but found " + (cast ((node1.nodeType : Xml.XmlType).toString()) : String);
                    }
                    var99 = node1.nodeName;
                }
                switch (var99) {
                    case "group":
                        tmx.rootLayer.addChild(tiled.TmxXmlParser.parseGroupLayer(tmx, node1));
                    case "layer":
                        tmx.rootLayer.addChild(tiled.TmxXmlParser.parseTileLayer(tmx, node1));
                    case "objectgroup":
                        tmx.rootLayer.addChild(tiled.TmxXmlParser.parseObjectLayer(tmx, node1));
                    case "properties":
                        tiled.TmxXmlParser.parseProperties(node1, tmx.properties);
                    case "tileset":
                        tiled.TmxXmlParser.parseTileset(tmx, node1, tmxPath);
                    default:
                        continue;
                }
            }
        }
        return tmx;
    }

    public static function readString(r: haxe.io.BytesInput): String {
        var length: Int = r.readByte();
        if (length == 0) {
            return null;
        }
        if (length == 255) {
            length = r.readUInt16();
        }
        return r.readString(length, null);
    }

    public static function readProperties(r: haxe.io.BytesInput): haxe.ds.StringMap<String> {
        var nItems: Int = r.readUInt16();
        var ret: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        for (i in 0...nItems) {
            var key: String = tiled.TmxXmlParser.readString(r);
            var value: String = tiled.TmxXmlParser.readString(r);
            ret.set(key, value);
        }
        return ret;
    }

    public static function readBaseObject(r: haxe.io.BytesInput, object: tiled.TmxBaseObject): Void {
        object.id = r.readInt32();
        object.name = tiled.TmxXmlParser.readString(r);
        object.properties = tiled.TmxXmlParser.readProperties(r);
    }

    public static function readRootLayer(r: haxe.io.BytesInput): tiled.TmxGroupLayer {
        if (r.readByte() != 1) {
            throw "Expect root layer to be a group layer";
        }
        return tiled.TmxXmlParser.readGroupLayer(r);
    }

    public static function readBaseLayer(r: haxe.io.BytesInput, layer: tiled.TmxBaseLayer): Void {
        tiled.TmxXmlParser.readBaseObject(r, layer);
        var compactified: Int = r.readByte();
        layer.visible = compactified >>> 1 != 0;
        compactified -= compactified >>> 1 << 1;
        layer.locked = compactified != 0;
        layer.tintColor = r.readInt32();
        layer.opacity = r.readFloat();
        layer.offsetX = r.readFloat();
        layer.offsetY = r.readFloat();
    }

    public static function readGroupLayer(r: haxe.io.BytesInput): tiled.TmxGroupLayer {
        var layer: tiled.TmxGroupLayer = new tiled.TmxGroupLayer();
        tiled.TmxXmlParser.readBaseLayer(r, layer);
        var length: Int = r.readUInt16();
        var i: Int = 0;
        while (i < length) {
            i++;
            layer.addChild(tiled.TmxXmlParser.readAnyLayer(r));
        }
        return layer;
    }

    public static function readObject(r: haxe.io.BytesInput): tiled.TmxObject {
        var var10: tiled.TmxShape;
        var object: tiled.TmxObject = new tiled.TmxObject();
        tiled.TmxXmlParser.readBaseObject(r, object);
        object.type = tiled.TmxXmlParser.readString(r);
        object.gid = r.readInt32();
        object.x = r.readFloat();
        object.y = r.readFloat();
        object.width = r.readFloat();
        object.height = r.readFloat();
        object.rotationDegrees = r.readFloat();
        var compactified: Int = r.readByte();
        object.flipX = compactified >>> 4 != 0;
        var var24: Int = compactified - (compactified >>> 4 << 4);
        compactified = var24;
        object.flipY = var24 >>> 3 != 0;
        compactified -= compactified >>> 3 << 3;
        switch (compactified) {
            case 0:
                var10 = tiled.TmxShape.Rectangle;
            case 1:
                var10 = tiled.TmxShape.Point;
            case 2:
                var10 = tiled.TmxShape.Ellipse;
            case 3:
                var10 = tiled.TmxShape.Polyline;
            case 4:
                var10 = tiled.TmxShape.Polygon;
            default:
                throw "Unexpected shape";
        }
        object.shape = var10;
        var pLength: Int = r.readUInt16();
        if (pLength != 0) {
            object.points = ([] : Array<{ var x: Float; var y: Float; }>);
            var i: Int = 0;
            while (i < pLength) {
                i++;
                object.points.push(cast { x: r.readFloat(), y: r.readFloat() });
            }
        }
        return object;
    }

    public static function readObjectLayer(r: haxe.io.BytesInput): tiled.TmxObjectLayer {
        var layer: tiled.TmxObjectLayer = new tiled.TmxObjectLayer();
        tiled.TmxXmlParser.readBaseLayer(r, layer);
        layer.color = r.readInt32();
        var length: Int = r.readUInt16();
        var i: Int = 0;
        while (i < length) {
            i++;
            layer.objects.push(tiled.TmxXmlParser.readObject(r));
        }
        return layer;
    }

    public static function readTileLayer(r: haxe.io.BytesInput): tiled.TmxTileLayer {
        var layer: tiled.TmxTileLayer = new tiled.TmxTileLayer();
        tiled.TmxXmlParser.readBaseLayer(r, layer);
        layer.width = r.readUInt16();
        layer.height = r.readUInt16();
        var length: Int = r.readInt32();
        var data: haxe.io.Bytes = haxe.io.Bytes.alloc(length);
        r.readFullBytes(data, 0, length);
        var var8: String = data.toString();
        data = haxe.crypto.Base64.decode(var8);
        data = haxe.zip.Uncompress.run(data, null);
        var var20: Int = Std.int(data.length / 4.0);
        for (i in 0...var20) {
            layer.data.push(data.getInt32(i * 4));
        }
        return layer;
    }

    public static function readAnyLayer(r: haxe.io.BytesInput): tiled.TmxBaseLayer {
        var kind: Int = r.readByte();
        switch (kind) {
            case 1:
                return tiled.TmxXmlParser.readGroupLayer(r);
            case 2:
                return tiled.TmxXmlParser.readObjectLayer(r);
            case 3:
                return tiled.TmxXmlParser.readTileLayer(r);
            default:
                throw "Unexpected layer kind " + kind;
        }
    }

    public static function readTilesetImage(r: haxe.io.BytesInput): tiled.TmxTilesetImage {
        var tilesetImage: tiled.TmxTilesetImage = new tiled.TmxTilesetImage();
        tilesetImage.id = r.readInt32();
        tilesetImage.type = tiled.TmxXmlParser.readString(r);
        tilesetImage.probability = r.readFloat();
        tilesetImage.properties = tiled.TmxXmlParser.readProperties(r);
        tilesetImage.imageSource = tiled.TmxXmlParser.readString(r);
        tilesetImage.width = r.readUInt16();
        tilesetImage.height = r.readUInt16();
        return tilesetImage;
    }

    public static function readTilesetImages(r: haxe.io.BytesInput, tmx: tiled.Tmx): Void {
        var length: Int = r.readUInt16();
        var i: Int = 0;
        while (i < length) {
            i++;
            var tmxTilesetImages: haxe.Constraints.IMap<Dynamic, Dynamic> = tmx.tilesetImages;
            var readUInt162: Int = r.readUInt16();
            var readTilesetImage2: tiled.TmxTilesetImage = tiled.TmxXmlParser.readTilesetImage(r);
            (cast tmxTilesetImages : haxe.ds.IntMap<Dynamic>).set(readUInt162, readTilesetImage2);
        }
    }

    public static function readTilesetGIDs(r: haxe.io.BytesInput, tmx: tiled.Tmx): Void {
        var length: Int = r.readUInt16();
        var i: Int = 0;
        while (i < length) {
            i++;
            var source: String = tiled.TmxXmlParser.readString(r);
            var gid: Int = r.readUInt16();
            var sourcePath: String = tiled.TmxXmlParser.readString(r);
            tmx.tilesetGIDs.set(source, gid);
            tmx.tilesetGIDPaths.set(gid, sourcePath);
        }
    }

    public static function readTypeDef(r: haxe.io.BytesInput): haxe.ds.StringMap<Dynamic> {
        var length: Int = r.readUInt16();
        if (length == 0) {
            return null;
        }
        var typeDefs: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        for (i in 0...length) {
            var key: String = tiled.TmxXmlParser.readString(r);
            var value: String = tiled.TmxXmlParser.readString(r);
            typeDefs.set(key, value);
        }
        return typeDefs;
    }

    public static function readObjectTypes(r: haxe.io.BytesInput, tmx: tiled.Tmx): Void {
        var length: Int = r.readUInt16();
        if (length == 0) {
            return;
        }
        if (tmx.objectTypes == null) {
            tmx.objectTypes = new haxe.ds.StringMap<haxe.ds.StringMap<String>>();
        }
        var i: Int = 0;
        while (i < length) {
            i++;
            var tmxObjectTypes: haxe.Constraints.IMap<Dynamic, Dynamic> = tmx.objectTypes;
            var readString2: String = tiled.TmxXmlParser.readString(r);
            var readTypeDef2: haxe.ds.StringMap<Dynamic> = tiled.TmxXmlParser.readTypeDef(r);
            (cast tmxObjectTypes : haxe.ds.StringMap<Dynamic>).set(readString2, readTypeDef2);
        }
    }

    public static function parseUInt32(s: String): Int {
        return haxe.Int64Helper.parseString(s).low;
    }

    public static function parseColor(hex: String): Int {
        if (hex.indexOf("#", null) != 0 || hex.length != 7 && hex.length != 9) {
            throw "tmx color formatting error: " + hex;
        }
        var color: Int = cast(Std.parseInt("0x" + hex.substr(1, null)), Int);
        if (hex.length == 7) {
            color = color | -16777216;
        }
        return color;
    }

    public static function parseCommonLayerAttributes(xml: Xml, o: tiled.TmxBaseLayer): Void {
        if ((cast xml : haxe.xml.Access).has.resolve("id")) {
            o.id = cast(Std.parseInt((cast ((cast xml : haxe.xml.Access).att.resolve("id")) : String)), Int);
        }
        if ((cast xml : haxe.xml.Access).has.resolve("name")) {
            o.name = (cast ((cast xml : haxe.xml.Access).att.resolve("name")) : String);
        }
        if ((cast xml : haxe.xml.Access).has.resolve("visible")) {
            o.visible = (cast ((cast xml : haxe.xml.Access).att.resolve("visible")) : String) == "1";
        }
        if ((cast xml : haxe.xml.Access).has.resolve("locked")) {
            o.locked = (cast ((cast xml : haxe.xml.Access).att.resolve("locked")) : String) == "1";
        }
        if ((cast xml : haxe.xml.Access).has.resolve("tintcolor")) {
            o.tintColor = tiled.TmxXmlParser.parseColor((cast ((cast xml : haxe.xml.Access).att.resolve("tintcolor")) : String));
        }
        if ((cast xml : haxe.xml.Access).has.resolve("offsetx")) {
            o.offsetX = Std.parseFloat((cast ((cast xml : haxe.xml.Access).att.resolve("offsetx")) : String));
        }
        if ((cast xml : haxe.xml.Access).has.resolve("offsety")) {
            o.offsetY = Std.parseFloat((cast ((cast xml : haxe.xml.Access).att.resolve("offsety")) : String));
        }
        if ((cast xml : haxe.xml.Access).has.resolve("opacity")) {
            o.opacity = Std.parseFloat((cast ((cast xml : haxe.xml.Access).att.resolve("opacity")) : String));
        }
        if ((cast xml : haxe.xml.Access).hasNode.resolve("properties")) {
            tiled.TmxXmlParser.parseProperties((cast ((cast xml : haxe.xml.Access).node.resolve("properties")) : Xml), o.properties);
        }
    }

    public static function parseProperties(xml: Xml, o: haxe.ds.StringMap<String>): Void {
        for (prop in (cast (cast ((cast xml : haxe.xml.Access).nodes.resolve("property")) : Array<Dynamic>) : Array<Xml>)) {
            var key: String = (cast ((cast prop : haxe.xml.Access).att.resolve("name")) : String);
            var value: String = (cast ((cast prop : haxe.xml.Access).att.resolve("value")) : String);
            o.set(key, value);
        }
    }

    public static function parseTileset(tmx: tiled.Tmx, xml: Xml, tmxPath: String): Void {
        var tilesetNode: Xml;
        var bytes: haxe.io.Bytes;
        var tsxLines: String;
        var parse2: Xml;
        var id: Int;
        var imageTag: Xml;
        var imageSource: String;
        var lastIndexOf2: Int;
        var substr2: String;
        var needle: String;
        var imageSource1: String;
        var tsi: tiled.TmxTilesetImage;
        var tsi1: tiled.TmxTilesetImage;
        var firstGID: Int = cast(Std.parseInt((cast ((cast xml : haxe.xml.Access).att.resolve("firstgid")) : String)), Int);
        if (!(cast xml : haxe.xml.Access).has.resolve("source")) {
            tilesetNode = xml;
            tmx.tilesetGIDPaths.set(firstGID, tmxPath);
        } else {
            var source: String = (cast ((cast xml : haxe.xml.Access).att.resolve("source")) : String);
            var tsxPath: String = tmxPath.substr(0, tmxPath.lastIndexOf("/", null) + 1);
            tsxPath = tsxPath + source;
            var normalize2: String = haxe.io.Path.normalize(tsxPath);
            tsxPath = normalize2;
            if (tiled.Tmx.cachedTilesets.exists(tsxPath)) {
                tilesetNode = tiled.Tmx.cachedTilesets.get(normalize2);
            } else {
                bytes = hxd.File.getBytes(normalize2);
                tsxLines = bytes.toString();
                parse2 = Xml.parse(tsxLines);
                if (parse2.nodeType != Xml.Document && parse2.nodeType != Xml.Element) {
                    throw "Invalid nodeType " + (cast ((parse2.nodeType : Xml.XmlType).toString()) : String);
                }
                tilesetNode = (cast ((cast parse2 : haxe.xml.Access).node.resolve("tileset")) : Xml);
                tiled.Tmx.cachedTilesets.set(tsxPath, tilesetNode);
            }
            tmx.tilesetGIDPaths.set(firstGID, source);
        }
        tmx.tilesetGIDs.set((cast ((cast tilesetNode : haxe.xml.Access).att.resolve("name")) : String), firstGID);
        var tag: Xml = null;
        for (tag_it in (cast (cast ((cast tilesetNode : haxe.xml.Access).nodes.resolve("tile")) : Array<Dynamic>) : Array<Xml>)) {
            tag = tag_it;
            id = firstGID + cast(Std.parseInt((cast ((cast tag : haxe.xml.Access).att.resolve("id")) : String)), Int);
            imageTag = (cast ((cast tag : haxe.xml.Access).node.resolve("image")) : Xml);
            imageSource = (cast ((cast imageTag : haxe.xml.Access).att.resolve("source")) : String);
            lastIndexOf2 = imageSource.lastIndexOf(".", null);
            substr2 = imageSource.substr(0, lastIndexOf2);
            imageSource = substr2;
            needle = "tiles/";
            imageSource1 = imageSource.substr(needle.length + imageSource.lastIndexOf(needle, null), null);
            tsi = new tiled.TmxTilesetImage();
            tsi.id = id;
            tsi.imageSource = imageSource1;
            tsi.width = cast(Std.parseInt((cast ((cast imageTag : haxe.xml.Access).att.resolve("width")) : String)), Int);
            tsi.height = cast(Std.parseInt((cast ((cast imageTag : haxe.xml.Access).att.resolve("height")) : String)), Int);
            if ((cast tag : haxe.xml.Access).has.resolve("type")) {
                tsi.type = (cast ((cast tag : haxe.xml.Access).att.resolve("type")) : String);
            }
            if ((cast tag : haxe.xml.Access).has.resolve("probability")) {
                tsi.probability = Std.parseFloat((cast ((cast tag : haxe.xml.Access).att.resolve("probability")) : String));
            }
            if ((cast tag : haxe.xml.Access).hasNode.resolve("properties")) {
                tiled.TmxXmlParser.parseProperties((cast ((cast tag : haxe.xml.Access).node.resolve("properties")) : Xml), tsi.properties);
            }
            tmx.tilesetImages.set(id, tsi);
        }
        for (tag in (cast (cast ((cast tilesetNode : haxe.xml.Access).nodes.resolve("packedtile")) : Array<Dynamic>) : Array<Xml>)) {
            tsi1 = new tiled.TmxTilesetImage();
            tsi1.id = firstGID + cast(Std.parseInt((cast ((cast tag : haxe.xml.Access).att.resolve("id")) : String)), Int);
            tsi1.imageSource = (cast ((cast tag : haxe.xml.Access).att.resolve("source")) : String);
            tsi1.width = cast(Std.parseInt((cast ((cast tag : haxe.xml.Access).att.resolve("width")) : String)), Int);
            tsi1.height = cast(Std.parseInt((cast ((cast tag : haxe.xml.Access).att.resolve("height")) : String)), Int);
            if ((cast tag : haxe.xml.Access).has.resolve("type")) {
                tsi1.type = (cast ((cast tag : haxe.xml.Access).att.resolve("type")) : String);
            }
            if ((cast tag : haxe.xml.Access).has.resolve("probability")) {
                tsi1.probability = Std.parseFloat((cast ((cast tag : haxe.xml.Access).att.resolve("probability")) : String));
            }
            if ((cast tag : haxe.xml.Access).hasNode.resolve("properties")) {
                tiled.TmxXmlParser.parseProperties((cast ((cast tag : haxe.xml.Access).node.resolve("properties")) : Xml), tsi1.properties);
            }
            tmx.tilesetImages.set(tsi1.id, tsi1);
        }
    }

    public static function parseTileLayer(tmx: tiled.Tmx, xml: Xml): tiled.TmxTileLayer {
        var decodedBytes: haxe.io.Bytes;
        var var77: Int;
        var newLayer: tiled.TmxTileLayer = new tiled.TmxTileLayer();
        tiled.TmxXmlParser.parseCommonLayerAttributes(xml, newLayer);
        newLayer.width = cast(Std.parseInt((cast ((cast xml : haxe.xml.Access).att.resolve("width")) : String)), Int);
        newLayer.height = cast(Std.parseInt((cast ((cast xml : haxe.xml.Access).att.resolve("height")) : String)), Int);
        var layerData: Xml = (cast ((cast xml : haxe.xml.Access).node.resolve("data")) : Xml);
        var rawData: String = StringTools.trim((cast ((cast layerData : haxe.xml.Access.Access).innerHTML) : String));
        if (!(cast layerData : haxe.xml.Access).has.resolve("encoding")) {
            throw "tmx: couldn't find \"encoding\" attribute in Tile Layer.\n" + tiled.TmxXmlParser.tileLayerFormatHelp;
        }
        if ((cast ((cast layerData : haxe.xml.Access).att.resolve("encoding")) : String) == "csv") {
            var var13: Array<Int> = ([] : Array<Int>);
            for (var45 in rawData.split(",")) {
                var13.push(tiled.TmxXmlParser.parseUInt32(var45));
            }
            newLayer.data = var13;
        } else {
            if ((cast ((cast layerData : haxe.xml.Access).att.resolve("encoding")) : String) == "base64") {
                decodedBytes = haxe.crypto.Base64.decode(rawData);
                if ((cast layerData : haxe.xml.Access).has.resolve("compression")) {
                    if ((cast ((cast layerData : haxe.xml.Access).att.resolve("compression")) : String) == "zlib") {
                        decodedBytes = haxe.zip.Uncompress.run(decodedBytes, null);
                    } else {
                        throw 'tmx: unsupported Tile Layer compression "${(cast ((cast layerData : haxe.xml.Access).att.resolve("compression")) : String)}".\n${tiled.TmxXmlParser.tileLayerFormatHelp}';
                    }
                }
                if ((decodedBytes.length : Int) % 4 != 0) {
                    throw "decoded tmx layer data has weird size: " + decodedBytes.length;
                }
                var77 = Std.int(decodedBytes.length / 4.0);
                for (i in 0...var77) {
                    newLayer.data.push(decodedBytes.getInt32(i * 4));
                }
            } else {
                throw 'tmx: unsupported Tile Layer encoding "${(cast ((cast layerData : haxe.xml.Access).att.resolve("encoding")) : String)}".\n${tiled.TmxXmlParser.tileLayerFormatHelp}';
            }
        }
        return newLayer;
    }

    public static function parseObjectLayer(tmx: tiled.Tmx, xml: Xml): tiled.TmxObjectLayer {
        var tmxObject: tiled.TmxObject;
        var newLayer: tiled.TmxObjectLayer = new tiled.TmxObjectLayer();
        tiled.TmxXmlParser.parseCommonLayerAttributes(xml, newLayer);
        if ((cast xml : haxe.xml.Access).has.resolve("color")) {
            newLayer.color = tiled.TmxXmlParser.parseColor((cast ((cast xml : haxe.xml.Access).att.resolve("color")) : String));
        }
        for (objectNode in (cast (cast ((cast xml : haxe.xml.Access).nodes.resolve("object")) : Array<Dynamic>) : Array<Xml>)) {
            tmxObject = tiled.TmxXmlParser.parseObject(tmx, objectNode);
            newLayer.objects.push(tmxObject);
        }
        return newLayer;
    }

    public static function parseObject(tmx: tiled.Tmx, xml: Xml): tiled.TmxObject {
        var def: haxe.ds.StringMap<Dynamic>;
        var propKey: { function hasNext(): Bool; function next(): String; };
        var propKey1: String;
        var value: String;
        var k: { function hasNext(): Bool; function next(): String; };
        var k1: String;
        var tmxObjProperties: haxe.Constraints.IMap<Dynamic, Dynamic>;
        var get2: String;
        var tmxObj: tiled.TmxObject = new tiled.TmxObject();
        if ((cast xml : haxe.xml.Access).has.resolve("type")) {
            tmxObj.type = (cast ((cast xml : haxe.xml.Access).att.resolve("type")) : String);
            if (tmx.objectTypes != null && tmx.objectTypes.exists(tmxObj.type)) {
                def = tmx.objectTypes.get(tmxObj.type);
                propKey = def.keys();
                while (propKey.hasNext()) {
                    propKey1 = propKey.next();
                    value = def.get(propKey1);
                    if (value != null) {
                        tmxObj.properties.set(propKey1, value);
                    }
                }
            }
        }
        if ((cast xml : haxe.xml.Access).hasNode.resolve("properties")) {
            tiled.TmxXmlParser.parseProperties((cast ((cast xml : haxe.xml.Access).node.resolve("properties")) : Xml), tmxObj.properties);
        }
        if ((cast xml : haxe.xml.Access).has.resolve("gid")) {
            var rawGid: Int = tiled.TmxXmlParser.parseUInt32((cast ((cast xml : haxe.xml.Access).att.resolve("gid")) : String));
            tmxObj.flipX = rawGid & tiled.Tmx.FLIPPED_HORIZONTALLY_FLAG != 0;
            tmxObj.flipY = rawGid & tiled.Tmx.FLIPPED_VERTICALLY_FLAG != 0;
            tmxObj.gid = rawGid & tiled.Tmx.CLEAR_UPPER_BITS;
            var tsi: tiled.TmxTilesetImage = tmx.tilesetImages.get(rawGid);
            if (tsi != null) {
                tmxObj.type = tsi.type;
                k = tsi.properties.keys();
                while (k.hasNext()) {
                    k1 = k.next();
                    tmxObjProperties = tmxObj.properties;
                    get2 = tsi.properties.get(k1);
                    (cast tmxObjProperties : haxe.ds.StringMap<Dynamic>).set(k1, get2);
                }
            }
        }
        if ((cast xml : haxe.xml.Access).has.resolve("name")) {
            tmxObj.name = (cast ((cast xml : haxe.xml.Access).att.resolve("name")) : String);
        }
        if ((cast xml : haxe.xml.Access).has.resolve("id")) {
            tmxObj.id = cast(Std.parseInt((cast ((cast xml : haxe.xml.Access).att.resolve("id")) : String)), Int);
        }
        tmxObj.x = Std.parseFloat((cast ((cast xml : haxe.xml.Access).att.resolve("x")) : String));
        tmxObj.y = Std.parseFloat((cast ((cast xml : haxe.xml.Access).att.resolve("y")) : String));
        if ((cast xml : haxe.xml.Access).has.resolve("width")) {
            tmxObj.width = Std.parseFloat((cast ((cast xml : haxe.xml.Access).att.resolve("width")) : String));
        }
        if ((cast xml : haxe.xml.Access).has.resolve("height")) {
            tmxObj.height = Std.parseFloat((cast ((cast xml : haxe.xml.Access).att.resolve("height")) : String));
        }
        if ((cast xml : haxe.xml.Access).has.resolve("rotation")) {
            tmxObj.rotationDegrees = Std.parseFloat((cast ((cast xml : haxe.xml.Access).att.resolve("rotation")) : String));
        }
        var assertObjectHasDefaultShape: (Void -> Void) = function() {
        if (tmxObj.shape != tiled.TmxShape.Rectangle) {
            throw "tmx: object " + tmxObj.id + " has more than one shape";
        }
    };
        tmxObj.shape = tiled.TmxShape.Rectangle;
        if ((cast xml : haxe.xml.Access).hasNode.resolve("ellipse")) {
            assertObjectHasDefaultShape();
            tmxObj.shape = tiled.TmxShape.Ellipse;
        }
        if ((cast xml : haxe.xml.Access).hasNode.resolve("point")) {
            assertObjectHasDefaultShape();
            tmxObj.shape = tiled.TmxShape.Point;
        }
        if ((cast xml : haxe.xml.Access).hasNode.resolve("polyline")) {
            assertObjectHasDefaultShape();
            tmxObj.shape = tiled.TmxShape.Polyline;
            tiled.TmxXmlParser.parsePointList((cast ((cast (cast ((cast xml : haxe.xml.Access).node.resolve("polyline")) : Xml) : haxe.xml.Access).att.resolve("points")) : String), tmxObj);
        }
        if ((cast xml : haxe.xml.Access).hasNode.resolve("polygon")) {
            assertObjectHasDefaultShape();
            tmxObj.shape = tiled.TmxShape.Polygon;
            tiled.TmxXmlParser.parsePointList((cast ((cast (cast ((cast xml : haxe.xml.Access).node.resolve("polygon")) : Xml) : haxe.xml.Access).att.resolve("points")) : String), tmxObj);
        }
        return tmxObj;
    }

    public static function parsePointList(pl: String, tmxObj: tiled.TmxObject): Void {
        var components: Array<String>;
        var x: Float;
        var y: Float;
        var p: { var x: Float; var y: Float; };
        var outPoints: Array<{ var x: Float; var y: Float; }> = ([] : Array<{ var x: Float; var y: Float; }>);
        var xMin: Float = 3.4028234663852886e+38;
        var xMax: Float = -3.4028234663852886e+38;
        var yMin: Float = 3.4028234663852886e+38;
        var yMax: Float = -3.4028234663852886e+38;
        for (pointStr in pl.split(" ")) {
            components = pointStr.split(",");
            x = Std.parseFloat(components[0]);
            y = Std.parseFloat(components[1]);
            if (x < xMin) {
                xMin = x;
            }
            if (xMax < x) {
                xMax = x;
            }
            if (y < yMin) {
                yMin = y;
            }
            if (yMax < y) {
                yMax = y;
            }
            outPoints.push({ x: x, y: y });
        }
        tmxObj.points = outPoints;
        tmxObj.width = xMax - xMin;
        tmxObj.height = yMax - yMin;
        tmxObj.x += xMin;
        tmxObj.y += yMin;
        var pointsLength: Int = tmxObj.points.length;
        for (i in 0...pointsLength) {
            p = tmxObj.points[i];
            tmxObj.points[i] = { x: p.x - xMin, y: p.y - yMin };
        }
    }

    public static function parseGroupLayer(tmx: tiled.Tmx, xml: Xml): tiled.TmxGroupLayer {
        var node1: Xml;
        var var10: String;
        var group: tiled.TmxGroupLayer = new tiled.TmxGroupLayer();
        tiled.TmxXmlParser.parseCommonLayerAttributes(xml, group);
        var node: { function hasNext(): Bool; function next(): Xml; } = xml.elements();
        while (node.hasNext()) {
            node1 = node.next();
            if (node1.nodeType == Xml.Document) {
                var10 = "Document";
            } else {
                if (node1.nodeType != Xml.Element) {
                    throw "Bad node type, expected Element but found " + (cast ((node1.nodeType : Xml.XmlType).toString()) : String);
                }
                var10 = node1.nodeName;
            }
            switch (var10) {
                case "group":
                    group.addChild(tiled.TmxXmlParser.parseGroupLayer(tmx, node1));
                case "layer":
                    group.addChild(tiled.TmxXmlParser.parseTileLayer(tmx, node1));
                case "objectgroup":
                    group.addChild(tiled.TmxXmlParser.parseObjectLayer(tmx, node1));
                case "properties":
                    continue;
                default:
                    continue;
            }
        }
        return group;
    }


}
