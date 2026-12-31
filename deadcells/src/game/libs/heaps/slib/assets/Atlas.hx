// This file has been completely decompiled.
package libs.heaps.slib.assets;

import libs.heaps.AnyExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;

class Atlas {
    public static var CACHE_ANIMS: Array<Array<Int>> = [];
    public static var LOADING_TICK_FUN: (Void -> Void);
    public static var MULTI_ATLAS: Array<String> = [];

    public static function ltick(): Void {
        if (Atlas.LOADING_TICK_FUN != null) {
            Atlas.LOADING_TICK_FUN();
        }
    }

    public static var reloading: haxe.ds.StringMap<Dynamic> = new haxe.ds.StringMap();

    public static function load(atlasPath: String, onReload: (Void -> Void), notZeroBaseds: Array<String>, properties: Array<String>): SpriteLib {
        var notZeroMap: haxe.ds.StringMap<Bool> = new haxe.ds.StringMap<Bool>();
        if (notZeroBaseds != null) {
            for (id in notZeroBaseds) {
                notZeroMap.set(id, true);
            }
        }
        var propertiesMap: haxe.ds.StringMap<Int> = new haxe.ds.StringMap<Int>();
        if (properties != null) {
            for (i in 0...properties.length) {
                propertiesMap.set(properties[i], properties.length - 1 - i);
            }
        }
        var atlas = hxd.Res.load(atlasPath).to(hxd.res.Atlas);
        var lib: SpriteLib = Atlas.convertToSlib(atlas, notZeroMap, propertiesMap, atlasPath);
        return lib;
    }

    public static function convertToSlib(atlas: hxd.res.Atlas, notZeroBaseds: haxe.ds.StringMap<Dynamic>, properties: haxe.ds.StringMap<Int>, atlasName: String): SpriteLib {
        var prio: Null<Int>;
        var e1: { var rawName: String; var score: Int; };
        var tex: h3d.mat.Texture;
        var page: Null<Int>;
        var name: String;
        var nameLength: Int;
        var nrmName: String;
        var tile: h2d.Tile;
        var content: Array<{ var height: Int; var t: h2d.Tile; var width: Int; }>;
        var e: { var height: Int; var t: h2d.Tile; var width: Int; };
        var k: String;
        var length: Int;
        var currentGroup: LibGroup;
        var cacheAnims: Array<Array<Int>>;
        var id2: String;
        var group1: LibGroup;
        Atlas.ltick();
        var contents: haxe.ds.StringMap<Array<{ var height: Int; var t: h2d.Tile; var width: Int; }>> = cast atlas.getContents();
        Atlas.ltick();
        var bestVariants: haxe.ds.StringMap<Dynamic> = new haxe.ds.StringMap<Dynamic>();
        var propertiesReg: EReg = new EReg("(.*)((\\.[a-z_\\-]+)+)$", "gi");
        var rawName1001: { function hasNext(): Bool; function next(): String; } = contents.keys();
        while (rawName1001.hasNext()) {
            var rawName1: String = rawName1001.next();
            var groupName1001: String = rawName1;
            var groupProps: Array<String> = new Array();
            var match3: Bool = propertiesReg.match(rawName1);
            if (match3) {
                var str: String = propertiesReg.matched(2).substr(1, null);
                groupProps = str.split(".");
                groupName1001 = propertiesReg.matched(1);
            }
            var score: Int = 0;
            if (groupProps.length > 0) {
                for (i in 0...groupProps.length) {
                    prio = properties.get(groupProps[i]);
                    if (prio != null) {
                        score = score | 1 << cast(prio, Int);
                    }
                }
                if (score == 0) {
                    continue;
                }
            }
            e1 = bestVariants.get(groupName1001);
            if (e1 == null) {
                bestVariants.set(groupName1001, { rawName: rawName1, score: score });
            } else {
                if (e1.score < score) {
                    e1.rawName = rawName1;
                    e1.score = score;
                }
            }
        }
        var pageMap: haxe.ds.ObjectMap<Dynamic,Int> = new haxe.ds.ObjectMap<Dynamic,Int>();
        var pages: Array<h2d.Tile> = new Array();
        for (group11 in contents) {
            for (frame in group11) {
                tex = frame.t.innerTex;
                page = pageMap.get(tex);
                if (page == null) {
                    pageMap.set(tex, pages.length);
                    Atlas.ltick();
                    hl.Gc.enable(false);
                    pages.push(h2d.Tile.fromTexture(tex));
                    Atlas.ltick();
                    hl.Gc.enable(true);
                }
            }
        }
        var nrmPages: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (i1 in 0...pages.length) {
            name = pages[i1].innerTex.name;
            nameLength = name.length;
            nrmName = name.substr(0, name.length - 4) + "_n.png";
            Atlas.ltick();
            hl.Gc.enable(false);
            nrmPages[i1] = (hxd.res.Loader.currentInstance.exists(nrmName) ? h2d.Tile.fromTexture(AnyExtender.toNormalMap(hxd.Res.load(nrmName))) : null);
            Atlas.ltick();
            hl.Gc.enable(true);
        }
        var lib: SpriteLib = new SpriteLib(pages, nrmPages);
        var frameReg: EReg = new EReg("(.*?)(_?)([0-9]+)$", "gi");
        var numReg: EReg = new EReg("^[0-9]+$", "");
        var groupName: { function hasNext(): Bool; function next(): String; } = bestVariants.keys();
        while (groupName.hasNext()) {
            var groupName1: String = groupName.next();
            var rawName: String = (cast bestVariants.get(groupName1) : { var rawName: String; var score: Int; }).rawName;
            content = contents.get(rawName);
            if (content.length == 1) {
                e = content[0];
                page = pageMap.get(e.t.innerTex);
                k = groupName1;
                var f: Int = 0;
                var regBoth: Bool = false;
                var match2: Bool = frameReg.match(groupName1);
                if (match2) {
                    k = frameReg.matched(1);
                    f = cast(Std.parseInt(frameReg.matched(3)), Int);
                    if (notZeroBaseds.exists(k)) {
                        f--;
                    }
                    length = frameReg.matched(2).length;
                    if (length == 0) {
                        regBoth = true;
                    }
                }
                var fd: FrameData = lib.sliceCustom(k, cast(page, Int), f, e.t.x, e.t.y, e.t.width, e.t.height, -e.t.dx, -e.t.dy, e.width, e.height);
                if (regBoth) {
                    lib.resliceCustom(groupName1, 0, fd);
                }
            } else {
                k = groupName1;
                var indexOf: Int = groupName1.indexOf("/", null);
                if (indexOf >= 0) {
                    k = groupName1.substr(groupName1.lastIndexOf("/", null) + 1, null);
                }
                for (i1 in 0...content.length) {
                    e = content[i1];
                    page = pageMap.get(e.t.innerTex);
                    lib.sliceCustom(k, cast(page, Int), i1, e.t.x, e.t.y, e.t.width, e.t.height, -e.t.dx, -e.t.dy, e.width, e.height);
                }
            }
        }
        Atlas.ltick();
        var id: { function hasNext(): Bool; function next(): String; } = lib.groups.keys();
        while (id.hasNext()) {
            var id1: String = id.next();
            var zero: Int = 0;
            if (id1 == null || zero < 0 || !lib.groups.exists(id1) || (lib.groups.get(id1) : LibGroup).frames.length <= zero) {
                throw "Unknown group " + id1;
            }
            if (id1 == null) {
                currentGroup = lib.currentGroup;
            } else {
                currentGroup = lib.groups.get(id1);
            }
            var nframes: Int = currentGroup.frames.length;
            var a: Array<Int> = Atlas.CACHE_ANIMS[nframes];
            if (a == null) {
                var list: Array<Int> = ([] : Array<Int>);
                for (i in 0...nframes) {
                    list.push(i);
                }
                a = list;
                if (nframes < 256) {
                    cacheAnims = cast Atlas.CACHE_ANIMS;
                    cacheAnims[nframes] = list;
                }
            }
            lib.__defineAnim(id1, a);
            if (Atlas.isAMultiAtlas(atlasName)) {
                var p1: Array<String> = id1.split("/");
                if (p1.length > 2) {
                    id2 = p1[0] + "/" + p1[p1.length - 1];
                    if (id2 != null && id2.length > 0 && !numReg.match(id2)) {
                        if (lib.groups.exists(id2)) {
                            group1 = lib.groups.get(id2);
                            tool.log.LogUtils.logWarning('Warning, duplicate MULTI ATLAS short name "$id2" in atlas $atlasName, short name will point to ${group1.id}, and not $id1', cast { fileName: "libs/heaps/slib/assets/Atlas.hx", lineNumber: 191, className: "libs.heaps.slib.assets.Atlas", methodName: "convertToSlib" });
                        } else {
                            lib.groups.set(id2, lib.groups.get(id1));
                        }
                    }
                }
            } else {
                var p: Int = id1.lastIndexOf("/", null);
                if (p >= 0) {
                    id2 = id1.substr(p + 1, null);
                    if (id2 != null && id2.length > 0 && !numReg.match(id2)) {
                        if (lib.groups.exists(id2)) {
                            group1 = lib.groups.get(id2);
                            tool.log.LogUtils.logWarning('Warning, duplicate short name "$id2" in atlas $atlasName, short name will point to ${group1.id}, and not $id1', cast { fileName: "libs/heaps/slib/assets/Atlas.hx", lineNumber: 204, className: "libs.heaps.slib.assets.Atlas", methodName: "convertToSlib" });
                        } else {
                            lib.groups.set(id2, lib.groups.get(id1));
                        }
                    }
                }
            }
        }
        Atlas.ltick();
        return lib;
    }

    public static function isAMultiAtlas(atlasName: String): Bool {
        for (atlas in Atlas.MULTI_ATLAS) {
            if (StringTools.startsWith(atlasName, atlas)) {
                return true;
            }
        }
        return false;
    }
}
