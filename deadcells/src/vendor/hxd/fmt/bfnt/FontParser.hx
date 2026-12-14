package hxd.fmt.bfnt;

private enum __ClosureCtx_17026 {
    Ctx(arg0: String, arg1: ((String) -> h2d.Tile), arg2: Array<Dynamic>, arg3: h2d.Font);
}

class FontParser {
    public static function parse(bytes: haxe.io.Bytes, path: String, resolveTile: ((String) -> h2d.Tile)): h2d.Font {
        var lines: Array<String>;
        var reg: EReg;
        var pageCount: Int;
        var idx: Int;
        var substr2: String;
        var id: Int;
        var x: Int;
        var y: Int;
        var width: Int;
        var height: Int;
        var xoffset: Int;
        var yoffset: Int;
        var xadvance: Int;
        var matchSub2: Bool;
        var matched2: String;
        var matched3: String;
        var length4: Int;
        var var442: String;
        var matched4: String;
        var length5: Int;
        var var456: String;
        var matched5: String;
        var length6: Int;
        var var470: String;
        var matched6: String;
        var length7: Int;
        var var484: String;
        var matched7: String;
        var length8: Int;
        var var498: String;
        var matched8: String;
        var length9: Int;
        var var512: String;
        var matched9: String;
        var length10: Int;
        var var526: String;
        var matched10: String;
        var length11: Int;
        var var540: String;
        var matchedPos2: { var len: Int; var pos: Int; };
        var len2: Int;
        var t: h2d.Tile;
        var fc: h2d.Font.FontChar;
        var matchSub3: Bool;
        var matched11: String;
        var matched12: String;
        var length12: Int;
        var var586: String;
        var matched13: String;
        var length13: Int;
        var var600: String;
        var matched14: String;
        var length14: Int;
        var var614: String;
        var pageCount1: Int;
        var matchedPos3: { var len: Int; var pos: Int; };
        var len3: Int;
        var matchSub4: Bool;
        var matched15: String;
        var matched16: String;
        var length15: Int;
        var var651: String;
        var matched17: String;
        var length16: Int;
        var var663: String;
        var parseInt16: Null<Int>;
        var matchedPos4: { var len: Int; var pos: Int; };
        var len4: Int;
        var first: Int;
        var second: Int;
        var advance: Int;
        var matchSub5: Bool;
        var matched18: String;
        var matched19: String;
        var length17: Int;
        var var704: String;
        var matched20: String;
        var length18: Int;
        var var718: String;
        var matched21: String;
        var length19: Int;
        var var732: String;
        var matchedPos5: { var len: Int; var pos: Int; };
        var len5: Int;
        var var18: Dynamic;
        var matchSub6: Bool;
        var matched22: String;
        var length20: Int;
        var var756: String;
        var var764: h2d.Tile = cast null;
        var var774: h2d.Tile = cast null;
        var matchedPos6: { var len: Int; var pos: Int; };
        var len6: Int;
        var padding: Int;
        var space: h2d.Font.FontChar;
        var a: h2d.Font.FontChar;
        var fallback: h2d.Font.FontChar;
        var xml: Xml;
        var firstElement2: Xml;
        var parseInt6: Null<Int>;
        var p: { function hasNext(): Bool; function next(): Xml; };
        var p1: Xml;
        var resolve2: String;
        var var163: h2d.Tile = cast null;
        var var172: h2d.Tile = cast null;
        var chars: { function hasNext(): Bool; function next(): Xml; };
        var c: { function hasNext(): Bool; function next(): Xml; };
        var c1: Xml;
        var parseInt7: Null<Int>;
        var parseInt8: Null<Int>;
        var parseInt2: Null<Int>;
        var parseInt3: Null<Int>;
        var parseInt4: Null<Int>;
        var parseInt5: Null<Int>;
        var kerns: { function hasNext(): Bool; function next(): Xml; };
        var k: { function hasNext(): Bool; function next(): Xml; };
        var k1: Xml;
        var var229: h2d.Tile;
        var parseInt9: Null<Int>;
        var kernings: Array<{ @:optional var adv: Null<Int>; var next: Int; var prev: Int; }>;
        var r: Array<String>;
        var o: Array<String>;
        var parseInt10: Null<Int>;
        var parseInt11: Null<Int>;
        var parseInt12: Null<Int>;
        var parseInt13: Null<Int>;
        var parseInt14: Null<Int>;
        var parseInt15: Null<Int>;
        var resolve3: String;
        var length2: Int;
        var code: Int;
        var resolve4: String;
        var length3: Int;
        var next: Int;
        var adv: Null<Int>;
        var k2Next: Int;
        var g: h2d.Font.FontChar;
        var k2Adv: Null<Int>;
        var var22: Int;
        var var97: hl.NativeArray<String> = null;
        var var100: h2d.Tile = cast null;
        var var106: h2d.Tile = cast null;
        var count: Int;
        var cid: Int;
        var var29: Int;
        var readUInt162: Int;
        var readUInt163: Int;
        var readUInt164: Int;
        var readInt162: Int;
        var readInt163: Int;
        var fc1: h2d.Font.FontChar;
        var bytes1Pos: Int;
        var tile: Array<h2d.Tile> = [null];
        var font: h2d.Font = new h2d.Font(null, 0);
        var glyphs: haxe.ds.IntMap<h2d.Font.FontChar> = font.glyphs;
        font.baseLine = 0;
        var sign: Int = bytes.getInt32(0);
        if (sign != 54938946) {
            if (sign != 1414415938) {
                if (sign != 1836597052 && sign != 1852794428) {
                    if (sign != 1868983913) {
                        throw "Unknown font signature " + StringTools.hex(sign, 8);
                    }
                    lines = bytes.toString().split("\n");
                    reg = new EReg(" *?([0-9a-zA-Z]+)=(\"[^\"]+\"|.+?)(?: |$)", "");
                    pageCount = 0;
                    for (line in lines) {
                        idx = line.indexOf(" ", null);
                        substr2 = line.substr(0, idx);
                        switch (substr2) {
                            case "char":
                                id = 0;
                                x = 0;
                                y = 0;
                                width = 0;
                                height = 0;
                                xoffset = 0;
                                yoffset = 0;
                                xadvance = 0;
                                while (true) {
                                    if (idx >= line.length) {
                                        break;
                                    }
                                    matchSub2 = reg.matchSub(line, idx);
                                    if (!matchSub2) {
                                        break;
                                    }
                                    matched2 = reg.matched(1);
                                    switch (matched2) {
                                        case "height":
                                            matched3 = reg.matched(2);
                                            if (matched3.charCodeAt(0) == 34) {
                                                length4 = matched3.length;
                                                var442 = matched3.substring(1, matched3.length - 1);
                                            } else {
                                                var442 = matched3;
                                            }
                                            height = cast(Std.parseInt(var442), Int);
                                        case "id":
                                            matched4 = reg.matched(2);
                                            if (matched4.charCodeAt(0) == 34) {
                                                length5 = matched4.length;
                                                var456 = matched4.substring(1, matched4.length - 1);
                                            } else {
                                                var456 = matched4;
                                            }
                                            id = cast(Std.parseInt(var456), Int);
                                        case "width":
                                            matched5 = reg.matched(2);
                                            if (matched5.charCodeAt(0) == 34) {
                                                length6 = matched5.length;
                                                var470 = matched5.substring(1, matched5.length - 1);
                                            } else {
                                                var470 = matched5;
                                            }
                                            width = cast(Std.parseInt(var470), Int);
                                        case "x":
                                            matched6 = reg.matched(2);
                                            if (matched6.charCodeAt(0) == 34) {
                                                length7 = matched6.length;
                                                var484 = matched6.substring(1, matched6.length - 1);
                                            } else {
                                                var484 = matched6;
                                            }
                                            x = cast(Std.parseInt(var484), Int);
                                        case "xadvance":
                                            matched7 = reg.matched(2);
                                            if (matched7.charCodeAt(0) == 34) {
                                                length8 = matched7.length;
                                                var498 = matched7.substring(1, matched7.length - 1);
                                            } else {
                                                var498 = matched7;
                                            }
                                            xadvance = cast(Std.parseInt(var498), Int);
                                        case "xoffset":
                                            matched8 = reg.matched(2);
                                            if (matched8.charCodeAt(0) == 34) {
                                                length9 = matched8.length;
                                                var512 = matched8.substring(1, matched8.length - 1);
                                            } else {
                                                var512 = matched8;
                                            }
                                            xoffset = cast(Std.parseInt(var512), Int);
                                        case "y":
                                            matched9 = reg.matched(2);
                                            if (matched9.charCodeAt(0) == 34) {
                                                length10 = matched9.length;
                                                var526 = matched9.substring(1, matched9.length - 1);
                                            } else {
                                                var526 = matched9;
                                            }
                                            y = cast(Std.parseInt(var526), Int);
                                        case "yoffset":
                                            matched10 = reg.matched(2);
                                            if (matched10.charCodeAt(0) == 34) {
                                                length11 = matched10.length;
                                                var540 = matched10.substring(1, matched10.length - 1);
                                            } else {
                                                var540 = matched10;
                                            }
                                            yoffset = cast(Std.parseInt(var540), Int);
                                    }
                                    matchedPos2 = reg.matchedPos();
                                    len2 = matchedPos2.len;
                                    idx = matchedPos2.pos + matchedPos2.len;
                                }
                                t = tile[0].sub(x, y, width, height, xoffset, yoffset);
                                fc = new h2d.Font.FontChar(t, xadvance);
                                glyphs.set(id, fc);
                            case "common":
                                while (true) {
                                    if (idx >= line.length) {
                                        break;
                                    }
                                    matchSub3 = reg.matchSub(line, idx);
                                    if (!matchSub3) {
                                        break;
                                    }
                                    matched11 = reg.matched(1);
                                    switch (matched11) {
                                        case "base":
                                            matched12 = reg.matched(2);
                                            if (matched12.charCodeAt(0) == 34) {
                                                length12 = matched12.length;
                                                var586 = matched12.substring(1, matched12.length - 1);
                                            } else {
                                                var586 = matched12;
                                            }
                                            font.baseLine = cast(Std.parseInt(var586), Int);
                                        case "lineHeight":
                                            matched13 = reg.matched(2);
                                            if (matched13.charCodeAt(0) == 34) {
                                                length13 = matched13.length;
                                                var600 = matched13.substring(1, matched13.length - 1);
                                            } else {
                                                var600 = matched13;
                                            }
                                            font.lineHeight = cast(Std.parseInt(var600), Int);
                                        case "pages":
                                            matched14 = reg.matched(2);
                                            if (matched14.charCodeAt(0) == 34) {
                                                length14 = matched14.length;
                                                var614 = matched14.substring(1, matched14.length - 1);
                                            } else {
                                                var614 = matched14;
                                            }
                                            pageCount1 = cast(Std.parseInt(var614), Int);
                                            if (pageCount1 != 1) {
                                            }
                                    }
                                    matchedPos3 = reg.matchedPos();
                                    len3 = matchedPos3.len;
                                    idx = matchedPos3.pos + matchedPos3.len;
                                }
                            case "info":
                                while (true) {
                                    if (idx >= line.length) {
                                        break;
                                    }
                                    matchSub4 = reg.matchSub(line, idx);
                                    if (!matchSub4) {
                                        break;
                                    }
                                    matched15 = reg.matched(1);
                                    switch (matched15) {
                                        case "face":
                                            matched16 = reg.matched(2);
                                            if (matched16.charCodeAt(0) == 34) {
                                                length15 = matched16.length;
                                                var651 = matched16.substring(1, matched16.length - 1);
                                            } else {
                                                var651 = matched16;
                                            }
                                            font.name = var651;
                                        case "size":
                                            matched17 = reg.matched(2);
                                            if (matched17.charCodeAt(0) == 34) {
                                                length16 = matched17.length;
                                                var663 = matched17.substring(1, matched17.length - 1);
                                            } else {
                                                var663 = matched17;
                                            }
                                            parseInt16 = Std.parseInt(var663);
                                            font.size = font.initSize = cast(parseInt16, Int);
                                    }
                                    matchedPos4 = reg.matchedPos();
                                    len4 = matchedPos4.len;
                                    idx = matchedPos4.pos + matchedPos4.len;
                                }
                            case "kerning":
                                first = 0;
                                second = 0;
                                advance = 0;
                                while (true) {
                                    if (idx >= line.length) {
                                        break;
                                    }
                                    matchSub5 = reg.matchSub(line, idx);
                                    if (!matchSub5) {
                                        break;
                                    }
                                    matched18 = reg.matched(1);
                                    switch (matched18) {
                                        case "amount":
                                            matched19 = reg.matched(2);
                                            if (matched19.charCodeAt(0) == 34) {
                                                length17 = matched19.length;
                                                var704 = matched19.substring(1, matched19.length - 1);
                                            } else {
                                                var704 = matched19;
                                            }
                                            advance = cast(Std.parseInt(var704), Int);
                                        case "first":
                                            matched20 = reg.matched(2);
                                            if (matched20.charCodeAt(0) == 34) {
                                                length18 = matched20.length;
                                                var718 = matched20.substring(1, matched20.length - 1);
                                            } else {
                                                var718 = matched20;
                                            }
                                            first = cast(Std.parseInt(var718), Int);
                                        case "second":
                                            matched21 = reg.matched(2);
                                            if (matched21.charCodeAt(0) == 34) {
                                                length19 = matched21.length;
                                                var732 = matched21.substring(1, matched21.length - 1);
                                            } else {
                                                var732 = matched21;
                                            }
                                            second = cast(Std.parseInt(var732), Int);
                                    }
                                    matchedPos5 = reg.matchedPos();
                                    len5 = matchedPos5.len;
                                    idx = matchedPos5.pos + matchedPos5.len;
                                }
                                var18 = glyphs.get(second);
                                fc = var18;
                                if (fc == null) {
                                    continue;
                                }
                                fc.addKerning(first, advance);
                            case "page":
                                while (true) {
                                    if (idx >= line.length) {
                                        break;
                                    }
                                    matchSub6 = reg.matchSub(line, idx);
                                    if (!matchSub6) {
                                        break;
                                    }
                                    if (reg.matched(1) == "file") {
                                        matched22 = reg.matched(2);
                                        if (matched22.charCodeAt(0) == 34) {
                                            length20 = matched22.length;
                                            var756 = matched22.substring(1, matched22.length - 1);
                                        } else {
                                            var756 = matched22;
                                        }
                                        try {
                                            font.tilePath = var756;
                                            var764 = resolveTile(haxe.io.Path.join([haxe.io.Path.directory(path), var756]));
                                            tile[0] = var764;
                                        } catch (var18:Dynamic) {
                                            font.tilePath = (new haxe.io.Path(path)).file + ".png";
                                            var774 = resolveTile(haxe.io.Path.withExtension(path, "png"));
                                            tile[0] = var774;
                                        }
                                    }
                                    matchedPos6 = reg.matchedPos();
                                    len6 = matchedPos6.len;
                                    idx = matchedPos6.pos + matchedPos6.len;
                                }
                            default:
                                continue;
                        }
                    }
                    if (glyphs.get(32) == null) {
                        glyphs.set(32, new h2d.Font.FontChar(tile[0].sub(0, 0, 0, 0), font.size >> 1));
                    }
                    font.tile = tile[0];
                    if (font.baseLine == 0) {
                        padding = 0;
                        space = glyphs.get(32);
                        if (space != null) {
                            padding = space.t.height >> 1;
                        }
                        a = glyphs.get(65);
                        if (a == null) {
                            a = glyphs.get(97);
                        }
                        if (a == null) {
                            a = glyphs.get(48);
                        }
                        if (a == null) {
                            font.baseLine = font.lineHeight - 2 - padding;
                        } else {
                            font.baseLine = a.t.dy + a.t.height - padding;
                        }
                    }
                    var18 = glyphs.get(65533);
                    fallback = var18;
                    if (fallback == null) {
                        var18 = glyphs.get(9633);
                        fallback = var18;
                    }
                    if (fallback != null) {
                        font.defaultChar = fallback;
                    }
                    return font;
                }
                xml = Xml.parse(bytes.toString());
                firstElement2 = xml.firstElement();
                if (firstElement2.nodeType != Xml.Document && firstElement2.nodeType != Xml.Element) {
                    throw "Invalid nodeType " + (cast ((firstElement2.nodeType : Xml.XmlType).toString()) : String);
                }
                xml = firstElement2;
                if (new haxe.xml.Access(xml).hasNode.resolve("info")) {
                    font.name = (cast (new haxe.xml.Access((cast (new haxe.xml.Access(firstElement2).node.resolve("info")) : Xml)).att.resolve("face")) : String);
                    parseInt6 = Std.parseInt((cast (new haxe.xml.Access((cast (new haxe.xml.Access(firstElement2).node.resolve("info")) : Xml)).att.resolve("size")) : String));
                    font.size = font.initSize = cast(parseInt6, Int);
                    font.lineHeight = cast(Std.parseInt((cast (new haxe.xml.Access((cast (new haxe.xml.Access(firstElement2).node.resolve("common")) : Xml)).att.resolve("lineHeight")) : String)), Int);
                    font.baseLine = cast(Std.parseInt((cast (new haxe.xml.Access((cast (new haxe.xml.Access(firstElement2).node.resolve("common")) : Xml)).att.resolve("base")) : String)), Int);
                    p = (cast (new haxe.xml.Access(firstElement2).node.resolve("pages")) : Xml).elements();
                    while (p.hasNext()) {
                        p1 = p.next();
                        if ((cast (new haxe.xml.Access(p1).att.resolve("id")) : String) == "0") {
                            resolve2 = (cast (new haxe.xml.Access(p1).att.resolve("file")) : String);
                            try {
                                font.tilePath = resolve2;
                                var163 = resolveTile(haxe.io.Path.join([haxe.io.Path.directory(path), resolve2]));
                                tile[0] = var163;
                                continue;
                            } catch (var18:Dynamic) {
                                font.tilePath = (new haxe.io.Path(path)).file + ".png";
                                var172 = resolveTile(haxe.io.Path.withExtension(path, "png"));
                                tile[0] = var172;
                                continue;
                            }
                        }
                    }
                    chars = (cast (new haxe.xml.Access(xml).node.resolve("chars")) : Xml).elements();
                    c = chars;
                    while (c.hasNext()) {
                        c1 = c.next();
                        parseInt7 = Std.parseInt((cast (new haxe.xml.Access(c1).att.resolve("x")) : String));
                        parseInt8 = Std.parseInt((cast (new haxe.xml.Access(c1).att.resolve("y")) : String));
                        parseInt2 = Std.parseInt((cast (new haxe.xml.Access(c1).att.resolve("width")) : String));
                        parseInt3 = Std.parseInt((cast (new haxe.xml.Access(c1).att.resolve("height")) : String));
                        parseInt4 = Std.parseInt((cast (new haxe.xml.Access(c1).att.resolve("xoffset")) : String));
                        parseInt5 = Std.parseInt((cast (new haxe.xml.Access(c1).att.resolve("yoffset")) : String));
                        t = tile[0].sub(cast(parseInt7, Int), cast(parseInt8, Int), cast(parseInt2, Int), cast(parseInt3, Int), parseInt4, parseInt5);
                        fc = new h2d.Font.FontChar(t, cast(Std.parseInt((cast (new haxe.xml.Access(c1).att.resolve("xadvance")) : String)), Int));
                        kerns = (cast (new haxe.xml.Access(xml).node.resolve("kernings")) : Xml).elements();
                        k = kerns;
                        while (k.hasNext()) {
                            k1 = k.next();
                            if ((cast (new haxe.xml.Access(k1).att.resolve("second")) : String) == (cast (new haxe.xml.Access(c1).att.resolve("id")) : String)) {
                                fc.addKerning(cast(Std.parseInt((cast (new haxe.xml.Access(k1).att.resolve("first")) : String)), Int), cast(Std.parseInt((cast (new haxe.xml.Access(k1).att.resolve("amount")) : String)), Int));
                            }
                        }
                        glyphs.set(cast(Std.parseInt((cast (new haxe.xml.Access(c1).att.resolve("id")) : String)), Int), fc);
                    }
                } else {
                    font.tilePath = (new haxe.io.Path(path)).file + ".png";
                    var229 = resolveTile(haxe.io.Path.withExtension(path, "png"));
                    tile[0] = var229;
                    font.name = (cast (new haxe.xml.Access(firstElement2).att.resolve("family")) : String);
                    parseInt9 = Std.parseInt((cast (new haxe.xml.Access(firstElement2).att.resolve("size")) : String));
                    font.size = font.initSize = cast(parseInt9, Int);
                    font.lineHeight = cast(Std.parseInt((cast (new haxe.xml.Access(firstElement2).att.resolve("height")) : String)), Int);
                    kernings = ([] : Array<{ @:optional var adv: Null<Int>; var next: Int; var prev: Int; }>);
                    c = firstElement2.elements();
                    while (c.hasNext()) {
                        c1 = c.next();
                        r = (cast (new haxe.xml.Access(c1).att.resolve("rect")) : String).split(" ");
                        o = (cast (new haxe.xml.Access(c1).att.resolve("offset")) : String).split(" ");
                        parseInt10 = Std.parseInt(r[0]);
                        parseInt11 = Std.parseInt(r[1]);
                        parseInt12 = Std.parseInt(r[2]);
                        parseInt13 = Std.parseInt(r[3]);
                        parseInt14 = Std.parseInt(o[0]);
                        parseInt15 = Std.parseInt(o[1]);
                        t = tile[0].sub(cast(parseInt10, Int), cast(parseInt11, Int), cast(parseInt12, Int), cast(parseInt13, Int), parseInt14, parseInt15);
                        fc = new h2d.Font.FontChar(t, (cast(Std.parseInt((cast (new haxe.xml.Access(c1).att.resolve("width")) : String)), Int) : Int) - 1);
                        resolve3 = (cast (new haxe.xml.Access(c1).att.resolve("code")) : String);
                        if (StringTools.startsWith(resolve3, "&#")) {
                            length2 = resolve3.length;
                            code = cast(Std.parseInt(resolve3.substr(2, resolve3.length - 3)), Int);
                        } else {
                            code = cast(resolve3.charCodeAt(0), Int);
                        }
                        k = c1.elements();
                        while (k.hasNext()) {
                            k1 = k.next();
                            resolve4 = (cast (new haxe.xml.Access(k1).att.resolve("id")) : String);
                            if (StringTools.startsWith(resolve4, "&#")) {
                                length3 = resolve4.length;
                                next = cast(Std.parseInt(resolve4.substr(2, resolve4.length - 3)), Int);
                            } else {
                                next = cast(resolve4.charCodeAt(0), Int);
                            }
                            adv = Std.parseInt((cast (new haxe.xml.Access(k1).att.resolve("advance")) : String));
                            if (glyphs.exists(next)) {
                                (glyphs.get(next) : h2d.Font.FontChar).addKerning(code, cast(adv, Int));
                            } else {
                                kernings.push({ prev: code, next: next, adv: adv });
                            }
                        }
                        glyphs.set(code, fc);
                    }
                    for (k2 in kernings) {
                        k2Next = k2.next;
                        var18 = glyphs.get(k2.next);
                        g = var18;
                        if (g == null) {
                            continue;
                        }
                        k2Adv = k2.adv;
                        g.addKerning(k2.prev, cast(k2.adv, Int));
                    }
                }
                if (glyphs.get(32) == null) {
                    glyphs.set(32, new h2d.Font.FontChar(tile[0].sub(0, 0, 0, 0), font.size >> 1));
                }
                font.tile = tile[0];
                if (font.baseLine == 0) {
                    padding = 0;
                    space = glyphs.get(32);
                    if (space != null) {
                        padding = space.t.height >> 1;
                    }
                    a = glyphs.get(65);
                    if (a == null) {
                        a = glyphs.get(97);
                    }
                    if (a == null) {
                        a = glyphs.get(48);
                    }
                    if (a == null) {
                        font.baseLine = font.lineHeight - 2 - padding;
                    } else {
                        font.baseLine = a.t.dy + a.t.height - padding;
                    }
                }
                var18 = glyphs.get(65533);
                fallback = var18;
                if (fallback == null) {
                    var18 = glyphs.get(9633);
                    fallback = var18;
                }
                if (fallback != null) {
                    font.defaultChar = fallback;
                }
                return font;
            }
            return (new hxd.fmt.bfnt.Reader(new haxe.io.BytesInput(bytes, null, null))).read((__anon_31173).bind(__ClosureCtx_17026.Ctx(path, resolveTile, tile, font), _));
        }
        var bytes1: haxe.io.BytesInput = new haxe.io.BytesInput(bytes, null, null);
        bytes1.position = (@:privateAccess bytes1.pos) + 4;
        pageCount = 0;
        while ((@:privateAccess bytes1.pos) < (@:privateAccess bytes1.totlen)) {
            id = bytes1.readByte();
            var length: Int = bytes1.readInt32();
            var pos: Int = (@:privateAccess bytes1.pos);
            switch (id) {
                case 1:
                    var22 = bytes1.readInt16();
                    font.initSize = var22;
                    font.size = var22;
                    var22 = (@:privateAccess bytes1.pos);
                    bytes1.position = (@:privateAccess bytes1.pos) + 12;
                    font.name = bytes1.readUntil(0);
                case 2:
                    font.lineHeight = bytes1.readUInt16();
                    font.baseLine = bytes1.readUInt16();
                    var22 = (@:privateAccess bytes1.pos);
                    bytes1.position = (@:privateAccess bytes1.pos) + 4;
                    pageCount1 = bytes1.readUInt16();
                    if (pageCount1 != 1) {
                    }
                case 3:
                    var name: String = bytes1.readUntil(0);
                    try {
                        font.tilePath = name;
                        var97 = new hl.NativeArray<String>(2);
                        var97[0] = haxe.io.Path.directory(path);
                        var97[1] = name;
                        var100 = resolveTile(haxe.io.Path.join(cast hl.types.ArrayObj.alloc(var97)));
                        tile[0] = var100;
                    } catch (var18:Dynamic) {
                        font.tilePath = (new haxe.io.Path(path)).file + ".png";
                        var106 = resolveTile(haxe.io.Path.withExtension(path, "png"));
                        tile[0] = var106;
                    }
                case 4:
                    count = Std.int(length / 20);
                    while (count > 0) {
                        cid = bytes1.readInt32();
                        var29 = bytes1.readUInt16();
                        readUInt162 = bytes1.readUInt16();
                        readUInt163 = bytes1.readUInt16();
                        readUInt164 = bytes1.readUInt16();
                        readInt162 = bytes1.readInt16();
                        readInt163 = bytes1.readInt16();
                        t = tile[0].sub(var29, readUInt162, readUInt163, readUInt164, readInt162, readInt163);
                        fc1 = new h2d.Font.FontChar(t, bytes1.readInt16());
                        glyphs.set(cid, fc1);
                        bytes1Pos = (@:privateAccess bytes1.pos);
                        bytes1.position = (@:privateAccess bytes1.pos) + 2;
                        count--;
                    }
                case 5:
                    count = Std.int(length / 10);
                    while (count > 0) {
                        first = bytes1.readInt32();
                        var18 = glyphs.get(bytes1.readInt32());
                        fc = var18;
                        if (fc != null) {
                            fc.addKerning(first, bytes1.readInt16());
                        } else {
                            var29 = (@:privateAccess bytes1.pos);
                            var29 = (@:privateAccess bytes1.pos) + 2;
                            bytes1.position = var29;
                        }
                        count--;
                    }
            }
            bytes1.position = pos + length;
        }
        if (glyphs.get(32) == null) {
            glyphs.set(32, new h2d.Font.FontChar(tile[0].sub(0, 0, 0, 0), font.size >> 1));
        }
        font.tile = tile[0];
        if (font.baseLine == 0) {
            padding = 0;
            space = glyphs.get(32);
            if (space != null) {
                padding = space.t.height >> 1;
            }
            a = glyphs.get(65);
            if (a == null) {
                a = glyphs.get(97);
            }
            if (a == null) {
                a = glyphs.get(48);
            }
            if (a == null) {
                font.baseLine = font.lineHeight - 2 - padding;
            } else {
                font.baseLine = a.t.dy + a.t.height - padding;
            }
        }
        fallback = glyphs.get(65533);
        if (fallback == null) {
            fallback = glyphs.get(9633);
        }
        if (fallback != null) {
            font.defaultChar = fallback;
        }
        return font;
    }

    public static function __anon_31173(path: __ClosureCtx_17026, resolveTile: String): h2d.Tile {
        try {
            (switch (path) { case __ClosureCtx_17026.Ctx(_, _, _, __param): __param; }).tilePath = resolveTile;
            var var7: hl.NativeArray<String> = new hl.NativeArray<String>(2);
            var var5: String = (switch (path) { case __ClosureCtx_17026.Ctx(__param, _, _, _): __param; });
            var7[0] = haxe.io.Path.directory(var5);
            var7[1] = resolveTile;
            var join2: String = haxe.io.Path.join(cast hl.types.ArrayObj.alloc(var7));
            var var10: h2d.Tile = (switch (path) { case __ClosureCtx_17026.Ctx(_, __param, _, _): __param; })(join2);
            var var20: Array<Dynamic> = (switch (path) { case __ClosureCtx_17026.Ctx(_, _, __param, _): __param; });
            var20[0] = var10;
        } catch (var2:Dynamic) {
            (switch (path) { case __ClosureCtx_17026.Ctx(_, _, _, __param): __param; }).tilePath = (new haxe.io.Path((switch (path) { case __ClosureCtx_17026.Ctx(__param, _, _, _): __param; }))).file + ".png";
            var withExtension2: String = haxe.io.Path.withExtension((switch (path) { case __ClosureCtx_17026.Ctx(__param, _, _, _): __param; }), "png");
            var var31: h2d.Tile = (switch (path) { case __ClosureCtx_17026.Ctx(_, __param, _, _): __param; })(withExtension2);
            var var32: Array<Dynamic> = (switch (path) { case __ClosureCtx_17026.Ctx(_, _, __param, _): __param; });
            var32[0] = var31;
        }
        return (switch (path) { case __ClosureCtx_17026.Ctx(_, _, __param, _): __param; })[0];
    }
}
