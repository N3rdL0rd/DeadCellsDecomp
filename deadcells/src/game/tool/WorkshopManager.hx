// This file has been completely decompiled.
package tool;

import libs.GitVersion;
import libs.data.GetText;
import libs.data.GetText.MoReader;
import steam.Api;
import steam.UID.UID;
import steam.User as Pkg_steam_User;
import steam.ugc.Item;
import steam.ugc.ItemUpdate;
import steam.ugc.Query;
import steam.ugc.Query.Result as Pkg_steam_ugc_Query_Result;

enum __ClosureCtx_21820 {
    Ctx(arg0: Query, arg1: tool.WorkshopManager);
}

enum __ClosureCtx_21825 {
    Ctx(arg0: ((Item) -> Void), arg1: Item);
}

enum __ClosureCtx_21829 {
    Ctx(arg0: String, arg1: { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; }, arg2: tool.WorkshopManager);
}

enum __ClosureCtx_21832 {
    Ctx(arg0: Array<Dynamic>, arg1: haxe.ds.StringMap<Dynamic>);
}

enum __ClosureCtx_21836 {
    Ctx(arg0: Pkg_steam_ugc_Query_Result, arg1: String, arg2: { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; }, arg3: ((Item) -> Void), arg4: tool.WorkshopManager);
}

class WorkshopManager {
    public var user: Pkg_steam_User;
    public var appId: Int;
    public var options: Options;
    public var promptList: Array<{ var key: String; var str: String; var val: Dynamic; }>;
    public var promptIndex: Int;

    public function new() {
        this.user = Api.getUser();
        this.appId = cast(Std.parseInt("588650"), Int);
        this.options = Options.load();
        Sys.println("-----------------------------");
        Sys.println(" Dead Cells Workshop Manager ");
        Sys.println("-----------------------------");
        Sys.println("");
        this.goto(this.listItems);
    }

    public function goto(f: (Void -> Void)): Void {
        haxe.Timer.delay(f, 1);
    }

    public function listItems(): Void {
        Sys.print("Loading items...");
        var q: Query = Query.userList(this.user, 0, 0, 1, this.appId, this.appId, 1);
        q.set_returnKeyValueTags(true);
        q.send((success: Bool) -> {
            if (!success) {
                Sys.println("Error!");
                Sys.exit(1);
            }
            Sys.print("\r");
            var resultsReturned: Int = q.resultsReturned;
            if (resultsReturned > 0) {
                Sys.println("Your workshop items:");
                var resultsReturned2: Int = q.resultsReturned;
                for (i in 0...resultsReturned2) {
                    var r: steam.ugc.Query.Result = q.getResult(i);
                    this.listAdd(r.title, () -> this.itemMenu(r), null);
                }
                this.listSeparator();
            }
            q.close();
            this.listAdd("Create a new Workshop item", this.newItem, "n");
            this.listAdd("Exit", () -> Sys.exit(0), "q");
            this.listRun(null);
        });
    }

    public function getItemMenu(item: Item): Void {
        Sys.print("Loading... ");
        var q: Query = Query.details([item]);
        q.send((this_) -> {
        if (!this_) {
            Sys.println("Error!");
            Sys.exit(1);
        }
        var resultsReturned2: Int = q.resultsReturned;
        if (resultsReturned2 != 1) {
            Sys.println("Not found");
            this.listItems();
        } else {
            Sys.print("\r");
            var result: Pkg_steam_ugc_Query_Result = q.getResult(0);
            this.itemMenu(result);
        }
        q.close();
        return;
    });
    }

    public function itemURL(item: Item): String {
        return "http://steamcommunity.com/sharedfiles/filedetails/?id=" + (cast (haxe.Int64.toStr((item.id : UID).getInt64())) : String);
    }

    public function itemMenu(r: Pkg_steam_ugc_Query_Result): Void {
        Sys.println('Item: ${r.title} ( ${this.itemURL(new Item(r.id))} )');
        this.listAdd("Update", () -> this.updateProperties(new Item(r.id), r), null);
        this.listAdd("Main menu", this.listItems, null);
        this.listRun(null);
    }

    public function newItem(): Void {
        this.updateProperties(null, null);
    }

    public function updateProperties(item: Item, r: Pkg_steam_ugc_Query_Result): Void {
        var field2: Dynamic;
        var def: String;
        if (item == null) {
            def = "";
        } else {
            field2 = Reflect.field(this.options.modsLocalPath, (item.id : UID).toString());
            if (field2 == null) {
                def = null;
            } else {
                def = Std.string(field2);
            }
        }
        Sys.println("By submitting this item, you agree to the workshop terms of service available at http://steamcommunity.com/sharedfiles/workshoplegalagreement.");
        var path: String = this.read("Local path", def, __anon_35928);
        path = sys.FileSystem.absolutePath(path);
        var dat: { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; } = null;
        while (true) {
            try {
                Sys.println("Reading data...");
                var parsePath2: { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; } = tool.WorkshopManager.Mod.parsePath(path);
                dat = parsePath2;
                if (dat.warnings == null || dat.warnings.length <= 0) {
                    break;
                }
                var var35: Int = 0;
                var warnings2: Array<String> = cast parsePath2.warnings;
                while (true) {
                    if (var35 >= warnings2.length) {
                        break;
                    }
                    var w: String = warnings2[var35];
                    var35++;
                    Sys.println("Warning: " + w);
                    continue;
                }
                if (!this.confirm("Ignore warning?", false)) {
                    continue;
                }
                break;
            } catch (field2:Dynamic) {
                Sys.println("Error: " + Std.string(field2));
                if (!this.confirm("Retry?", true)) {
                    this.goto(this.listItems);
                    return;
                }
                continue;
            }
        }
        if (dat == null) {
            Sys.println("Unexpected exception");
            this.goto(this.listItems);
            return;
        }
        if (r != null && dat.category == "language") {
            var lang: String = null;
            if (r.keyValueTags != null) {
                for (kv in r.keyValueTags) {
                    if (kv.key == "lang") {
                        lang = kv.value;
                        break;
                    }
                }
            }
            if (lang != null && dat.lang.code != lang) {
                Sys.println("Error: invalid lang.code! Required value: \"" + lang + "\".");
                this.goto(this.listItems);
                return;
            }
        }
        var updateItemContent: ((Item) -> Void) = function(rtLiftedArg0: Item): Void {
                try {
                    var optionsModsLocalPath: Dynamic = this.options.modsLocalPath;
                    Reflect.setField(optionsModsLocalPath, (rtLiftedArg0.id : UID).toString(), path);
                    this.options.save();
                } catch (optionsModsLocalPath:Dynamic) {
                }
                var h: ItemUpdate = ItemUpdate.start(this.appId, rtLiftedArg0.id);
                if (dat.visibility != null) {
                    if (dat.visibility.toLowerCase() == "private") {
                        h.setVisibility(2);
                    } else {
                        if (dat.visibility.toLowerCase() == "public") {
                            h.setVisibility(0);
                        } else {
                            if (dat.visibility.toLowerCase() == "friends") {
                                h.setVisibility(1);
                            }
                        }
                    }
                }
                h.setContent(path);
                Sys.print("Uploading content... ");
                h.submit("", (this_, success) -> {
                if (!this_) {
                    Sys.println("Error!");
                    Sys.exit(1);
                }
                Sys.println("ok.");
                var var9: (Void -> Void) = this.getItemMenu.bind(rtLiftedArg0);
                this.goto(var9);
                if (success) {
                    Sys.println("--------");
                    Sys.println("You need to accept the Workshop Legal Aggreement available at " + this.itemURL(rtLiftedArg0));
                    Sys.println("--------");
                }
                return;
            });
        };
        var rpManager = this;
        var updateItem: ((Item) -> Void) = function(rtLiftedArg0: Item): Void {
                var shouldUpdateProps: Bool = true;
                if (shouldUpdateProps) {
                    var h: ItemUpdate = ItemUpdate.start(rpManager.appId, rtLiftedArg0.id);
                    h.setMetadata(haxe.format.JsonPrinter.print(dat, null, null));
                    if (r == null) {
                        h.setTitle(dat.name);
                    }
                    var category2: String = dat.category;
                    if (category2 == "language") {
                        h.removeKeyValueTag("lang");
                        h.addKeyValueTag("lang", dat.lang.code);
                        h.setTags(["Language"]);
                    } else {
                        h.removeKeyValueTag("warnMeta");
                        var warn = false;
                        tool.mod.ModManager.instance.loadModPak(path + "/res.pak");
                        var jsonStr: String = ({ var loader = hxd.Res.get_loader(); loader.loadCache("data.cdb", hxd.res.Resource); }).entry.getBytes().toString();
                        var filesContent: haxe.ds.StringMap<Dynamic> = new haxe.ds.StringMap<Dynamic>();
                        var fileTree: haxe.ds.StringMap<Array<Dynamic>> = new haxe.ds.StringMap<Array<Dynamic>>();
                        tool.mod.CDBManager.instance.expand(jsonStr, filesContent, fileTree);
                        tool.mod.CDBManager.instance.parseOverloadedCDB(function(rpFolder: String, _subDirName: hxd.fmt.pak.FileSystem.PakEntry, _entry: String): Bool {
                            var var19: Dynamic;
                            var var42: Bool;
                            var toLowerCase2: String = rpFolder.toLowerCase();
                            var rpItem = toLowerCase2 == "item/";
                            warn = rpItem;
                            var var10: Bool = warn;
                            if (var10) {
                                var oldData: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser((cast filesContent.get(rpFolder + _subDirName.name) : { var additionalData: String; var content: String; }).content)).doParse());
                                var newData: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(_subDirName.getBytes().toString())).doParse());
                                try {
                                    var19 = (newData : Dynamic).cellCost;
                                    var42 = cast(var19, Float) == 0.0 && cast((oldData : Dynamic).cellCost, Float) > 0.0 || (newData : Dynamic).tags != null && cast((((newData : Dynamic).tags : Dynamic).filter((tag) -> tag.tag == "CinematicBlueprint") : Dynamic).length, Float) >= 1.0 && ((oldData : Dynamic).tags == null || cast((((oldData : Dynamic).tags : Dynamic).filter((tag) -> tag.tag == "CinmaticBlueprint") : Dynamic).length, Float) == 0.0);
                                    warn = var42;
                                } catch (var19:Dynamic) {
                                    warn = true;
                                }
                            }
                            return !warn;
                        }, null, filesContent);
                        if (tool.mod.CDBManager.instance.linesIgnored.length > 0) {
                            var text: String = "This mod temper the DLC value of some CDB entries: ";
                            for (line in tool.mod.CDBManager.instance.linesIgnored) {
                                text += line + ", ";
                            }
                            throw text.substring(0, text.length - 2);
                        }
                        tool.mod.ModManager.instance.unloadModPakFromPath(path + "/res.pak");
                        if (warn) {
                            h.addKeyValueTag("warnMeta", "true");
                        } else {
                            h.addKeyValueTag("warnMeta", "false");
                        }
                        h.setTags([dat.category]);
                    }
                    if (dat.previewImage != null) {
                        h.setPreviewImage(path + "/" + dat.previewImage.file);
                    }
                    Sys.print("Updating metadata... ");
                    h.submit("", (item, success) -> {
                if (!item) {
                    Sys.println("Error!");
                    Sys.exit(1);
                }
                Sys.println("ok.");
                updateItemContent(rtLiftedArg0);
                return;
            });
                } else {
                    updateItemContent(rtLiftedArg0);
                }
        };
        if (item == null) {
            if (dat.category == "language") {
                Sys.print("You are about to create a new language mod, with language code: " + dat.lang.code + "? Warning this code cannot be changed later!");
            } else {
                Sys.print("You are about to create a new mod with name: " + dat.name + "?");
            }
            if (!this.confirm("Are you sure?", null)) {
                this.goto(this.listItems);
            }
            Sys.print("Creating item... ");
            Item.create(this.appId, function(item: Item, needsAgreement: Bool) {
        if (item == null) {
            Sys.println("Error!");
            Sys.exit(1);
        }
        Sys.println("done.");
        updateItem(item);
    });
        } else {
            updateItem(item);
        }
    }

    public function read(prompt: String, defValue: String, valid: ((String) -> Bool)): String {
        if (defValue == null) {
            defValue = "";
        }
        while (true) {
            if (prompt != null) {
                Sys.print(prompt);
                if (defValue != "") {
                    Sys.print(" (default: " + defValue + ")");
                }
                Sys.print(": ");
            } else {
                Sys.print("> ");
            }
            var r = try StringTools.trim(Sys.stdin().readLine()) catch (_: Dynamic) null;
            if (r == "") {
                r = defValue;
            }
            if (r == null || (valid != null && !valid(r))) {
                Sys.println("Invalid input.");
            } else {
                return r;
            }
        }
        return null;
    }

    public function listAdd(str: String, val: Dynamic, key: String): Void {
        if (this.promptList == null) {
            this.promptList = ([] : Array<{ var key: String; var str: String; var val: Dynamic; }>);
            this.promptIndex = 0;
        }
        if (key == null) {
            key = Std.string(++this.promptIndex);
        }
        this.promptList.push({ str: str, val: val, key: key });
    }

    public function listSeparator(): Void {
        this.promptList.push(null);
    }

    public function listPrint(prompt: String, defKey: String): Dynamic {
        var kl: Int = 0;
        var e: { var key: String; var str: String; var val: Dynamic; };
        var e: { var key: String; var str: String; var val: Dynamic; } = null;
        for (e_it in this.promptList) {
            e = e_it;
            if (e != null && kl < e.key.length) {
                kl = e.key.length;
            }
        }
        var promptListLength: Int = this.promptList.length;
        for (i in 0...promptListLength) {
            e = this.promptList[i];
            if (e == null) {
                Sys.println("--");
            } else {
                Sys.println('  ${StringTools.lpad(e.key, " ", kl)}. ${e.str}');
            }
        }
        var k: String = this.read(prompt, null, function(v: String): Bool {
        var var6: ((Dynamic) -> Bool);
        var arg0PromptList: { function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; } = this.promptList;
        var var5: (({ var key: String; var str: String; var val: Dynamic; }) -> Bool) = (o) -> o != null && o.key == v;
        var6 = var5;
        return Lambda.exists(arg0PromptList, var6);
    });
        var promptList2: { function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; } = this.promptList;
        var var19: (({ var key: String; var str: String; var val: Dynamic; }) -> Bool) = (o) -> o != null && o.key == k;
        var var20: ((Dynamic) -> Bool);
        var20 = var19;
        e = Lambda.find(promptList2, var20);
        this.promptList = null;
        return e.val;
    }

    public function listRun(prompt: String): Void {
        var f: (Void -> Void) = this.listPrint(prompt, null);
        this.goto(f);
    }

    public function confirm(prompt: String, def: Null<Bool>): Bool {
        var s: String = this.read(prompt + " (yes/no): ", (def == null ? "" : (cast(def, Bool) ? "yes" : "no")), (s) -> s.toLowerCase() == "yes" || s.toLowerCase() == "no");
        return s.toLowerCase() == "yes";
    }

    public static function __anon_35923(q: __ClosureCtx_21820, this_: Bool): Void {
        if (!this_) {
            Sys.println("Error!");
            Sys.exit(1);
        }
        var r: Pkg_steam_ugc_Query_Result;
        Sys.print("\r");
        var resultsReturned2: Int = (switch (q) { case __ClosureCtx_21820.Ctx(__param, _): __param; }).resultsReturned;
        if (resultsReturned2 > 0) {
            Sys.println("Your workshop items:");
            var resultsReturned3: Int = (switch (q) { case __ClosureCtx_21820.Ctx(__param, _): __param; }).resultsReturned;
            for (i in 0...resultsReturned3) {
                r = (switch (q) { case __ClosureCtx_21820.Ctx(__param, _): __param; }).getResult(i);
                (switch (q) { case __ClosureCtx_21820.Ctx(_, __param): __param; }).listAdd(r.title, () -> (switch (q) { case __ClosureCtx_21820.Ctx(_, __param): __param; }).itemMenu(r), null);
            }
            (switch (q) { case __ClosureCtx_21820.Ctx(_, __param): __param; }).listSeparator();
        }
        (switch (q) { case __ClosureCtx_21820.Ctx(__param, _): __param; }).close();
        (switch (q) { case __ClosureCtx_21820.Ctx(_, __param): __param; }).listAdd("Create a new Workshop item", (switch (q) { case __ClosureCtx_21820.Ctx(_, __param): __param; }).newItem, "n");
        (switch (q) { case __ClosureCtx_21820.Ctx(_, __param): __param; }).listAdd("Exit", () -> Sys.exit(0), "q");
        (switch (q) { case __ClosureCtx_21820.Ctx(_, __param): __param; }).listRun(null);
    }

    public static function __anon_35928(p: String): Bool {
        if (p != null) {
            return sys.FileSystem.exists(p);
        }
        return false;
    }

    public static function __anon_35929(path: __ClosureCtx_21829, dat: Item): Void {
        try {
            var optionsModsLocalPath: Dynamic = (switch (path) { case __ClosureCtx_21829.Ctx(_, _, __param): __param; }).options.modsLocalPath;
            Reflect.setField(optionsModsLocalPath, (dat.id : UID).toString(), (switch (path) { case __ClosureCtx_21829.Ctx(__param, _, _): __param; }));
            (switch (path) { case __ClosureCtx_21829.Ctx(_, _, __param): __param; }).options.save();
        } catch (optionsModsLocalPath:Dynamic) {
        }
        var h: ItemUpdate = ItemUpdate.start((switch (path) { case __ClosureCtx_21829.Ctx(_, _, __param): __param; }).appId, dat.id);
        if ((switch (path) { case __ClosureCtx_21829.Ctx(_, __param, _): __param; }).visibility != null) {
            if ((switch (path) { case __ClosureCtx_21829.Ctx(_, __param, _): __param; }).visibility.toLowerCase() == "private") {
                h.setVisibility(2);
            } else {
                if ((switch (path) { case __ClosureCtx_21829.Ctx(_, __param, _): __param; }).visibility.toLowerCase() == "public") {
                    h.setVisibility(0);
                } else {
                    if ((switch (path) { case __ClosureCtx_21829.Ctx(_, __param, _): __param; }).visibility.toLowerCase() == "friends") {
                        h.setVisibility(1);
                    }
                }
            }
        }
        h.setContent((switch (path) { case __ClosureCtx_21829.Ctx(__param, _, _): __param; }));
        Sys.print("Uploading content... ");
        h.submit("", (this_, success) -> {
        if (!this_) {
            Sys.println("Error!");
            Sys.exit(1);
        }
        Sys.println("ok.");
        var var9: (Void -> Void) = () -> __anon_35931(__ClosureCtx_21825.Ctx((switch (path) { case __ClosureCtx_21829.Ctx(_, _, __param): __param; }).getItemMenu, dat));
        (switch (path) { case __ClosureCtx_21829.Ctx(_, _, __param): __param; }).goto(var9);
        if (success) {
            Sys.println("--------");
            Sys.println("You need to accept the Workshop Legal Aggreement available at " + (switch (path) { case __ClosureCtx_21829.Ctx(_, _, __param): __param; }).itemURL(dat));
            Sys.println("--------");
        }
        return;
    });
    }

    public static function __anon_35931(f: __ClosureCtx_21825): Void {
        (switch (f) { case __ClosureCtx_21825.Ctx(__param, _): __param; })((switch (f) { case __ClosureCtx_21825.Ctx(_, __param): __param; }));
    }

    public static function __anon_35932(r: __ClosureCtx_21836, path: Item): Void {
        var shouldUpdateProps: Bool = true;
        if (shouldUpdateProps) {
            var h: ItemUpdate = ItemUpdate.start((switch (r) { case __ClosureCtx_21836.Ctx(_, _, _, _, __param): __param; }).appId, path.id);
            h.setMetadata(haxe.format.JsonPrinter.print((switch (r) { case __ClosureCtx_21836.Ctx(_, _, __param, _, _): __param; }), null, null));
            if ((switch (r) { case __ClosureCtx_21836.Ctx(__param, _, _, _, _): __param; }) == null) {
                h.setTitle((switch (r) { case __ClosureCtx_21836.Ctx(_, _, __param, _, _): __param; }).name);
            }
            var category2: String = (switch (r) { case __ClosureCtx_21836.Ctx(_, _, __param, _, _): __param; }).category;
            if (category2 == "language") {
                h.removeKeyValueTag("lang");
                h.addKeyValueTag("lang", (switch (r) { case __ClosureCtx_21836.Ctx(_, _, __param, _, _): __param; }).lang.code);
                h.setTags(["Language"]);
            } else {
                h.removeKeyValueTag("warnMeta");
                var warn: Array<Dynamic>;
                warn = [false];
                tool.mod.ModManager.instance.loadModPak((switch (r) { case __ClosureCtx_21836.Ctx(_, __param, _, _, _): __param; }) + "/res.pak");
                var jsonStr: String;
                jsonStr = ({ var loader = hxd.Res.get_loader(); loader.loadCache("data.cdb", hxd.res.Resource); }).entry.getBytes().toString();
                var filesContent: haxe.ds.StringMap<Dynamic>;
                filesContent = new haxe.ds.StringMap<Dynamic>();
                var fileTree: haxe.ds.StringMap<Array<Dynamic>>;
                fileTree = new haxe.ds.StringMap<Array<Dynamic>>();
                tool.mod.CDBManager.instance.expand(jsonStr, filesContent, fileTree);
                tool.mod.CDBManager.instance.parseOverloadedCDB((__lam0: String, __lam1: hxd.fmt.pak.FileSystem.PakEntry, __lam2: String) -> __anon_35933(__ClosureCtx_21832.Ctx(warn, filesContent), __lam0, __lam1, __lam2), null, filesContent);
                if (tool.mod.CDBManager.instance.linesIgnored.length > 0) {
                    var text: String;
                    text = "This mod temper the DLC value of some CDB entries: ";
                    for (line in tool.mod.CDBManager.instance.linesIgnored) {
                        text = text + line + ", ";
                    }
                    throw text.substring(0, text.length - 2);
                }
                tool.mod.ModManager.instance.unloadModPakFromPath((switch (r) { case __ClosureCtx_21836.Ctx(_, __param, _, _, _): __param; }) + "/res.pak");
                if (warn[0]) {
                    h.addKeyValueTag("warnMeta", "true");
                } else {
                    h.addKeyValueTag("warnMeta", "false");
                }
                var var108: hl.NativeArray<String>;
                var108 = new hl.NativeArray<String>(1);
                var var109: { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; };
                var109 = (switch (r) { case __ClosureCtx_21836.Ctx(_, _, __param, _, _): __param; });
                var108[0] = var109.category;
                h.setTags(cast hl.types.ArrayObj.alloc(var108));
            }
            if ((switch (r) { case __ClosureCtx_21836.Ctx(_, _, __param, _, _): __param; }).previewImage != null) {
                h.setPreviewImage((switch (r) { case __ClosureCtx_21836.Ctx(_, __param, _, _, _): __param; }) + "/" + (switch (r) { case __ClosureCtx_21836.Ctx(_, _, __param, _, _): __param; }).previewImage.file);
            }
            Sys.print("Updating metadata... ");
            h.submit("", (item, success) -> {
        if (!item) {
            Sys.println("Error!");
            Sys.exit(1);
        }
        Sys.println("ok.");
        (switch (r) { case __ClosureCtx_21836.Ctx(_, _, _, __param, _): __param; })(path);
        return;
    });
        } else {
            (switch (r) { case __ClosureCtx_21836.Ctx(_, _, _, __param, _): __param; })(path);
        }
    }

    public static function __anon_35933(warn: __ClosureCtx_21832, filesContent: String, _subDirName: hxd.fmt.pak.FileSystem.PakEntry, _entry: String): Bool {
        var var19: Dynamic;
        var var42: Bool;
        var var43: Array<Dynamic>;
        var var47: Array<Dynamic>;
        var toLowerCase2: String = filesContent.toLowerCase();
        var var8: Array<Dynamic> = (switch (warn) { case __ClosureCtx_21832.Ctx(__param, _): __param; });
        var8[0] = toLowerCase2 == "item/";
        var var10: Bool = (switch (warn) { case __ClosureCtx_21832.Ctx(__param, _): __param; })[0];
        if (var10) {
            var oldData: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser((cast (switch (warn) { case __ClosureCtx_21832.Ctx(_, __param): __param; }).get(filesContent + _subDirName.name) : { var additionalData: String; var content: String; }).content)).doParse());
            var newData: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(_subDirName.getBytes().toString())).doParse());
            try {
                var19 = (newData : Dynamic).cellCost;
                var42 = cast(var19, Float) == 0.0 && cast((oldData : Dynamic).cellCost, Float) > 0.0 || (newData : Dynamic).tags != null && cast((((newData : Dynamic).tags : Dynamic).filter((tag) -> tag.tag == "CinematicBlueprint") : Dynamic).length, Float) >= 1.0 && ((oldData : Dynamic).tags == null || cast((((oldData : Dynamic).tags : Dynamic).filter((tag) -> tag.tag == "CinmaticBlueprint") : Dynamic).length, Float) == 0.0);
                var43 = (switch (warn) { case __ClosureCtx_21832.Ctx(__param, _): __param; });
                var19 = var42;
                var43[0] = var19;
            } catch (var19:Dynamic) {
                var47 = (switch (warn) { case __ClosureCtx_21832.Ctx(__param, _): __param; });
                var47[0] = true;
            }
        }
        return !(switch (warn) { case __ClosureCtx_21832.Ctx(__param, _): __param; })[0];
    }
}

class Mod {
    public static function parsePath(path: String): { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; } {
        var b: haxe.io.Bytes = cast null;
        var var14: { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; } = null;
        var dat: { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; } = null;
        var content: haxe.io.Bytes;
        if (!sys.FileSystem.exists(path)) {
            throw "Invalid path: " + path;
        }
        if (!sys.FileSystem.exists(path + "/settings.json")) {
            throw "Missing file: settings.json";
        }
        try {
            b = sys.io.File.getBytes(path + "/settings.json");
        } catch (var5:Dynamic) {
            b = null;
        }
        if (b == null) {
            throw "Failed to read settings.json";
        }
        if (b.length > 3 && b.get(0) == 239 && b.get(1) == 187 && b.get(2) == 191) {
            var var40: Int = b.length - 3;
            b = b.sub(3, var40);
        }
        try {
            var doParse2: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(b.toString())).doParse());
            var14 = doParse2;
            dat = var14;
        } catch (doParse2:Dynamic) {
            var14 = null;
            dat = null;
        }
        if (var14 == null) {
            throw "Invalid JSON in settings.json";
        }
        if (var14.category == "language") {
            return tool.WorkshopManager.LangMod.parsePath(path);
        }
        if (var14.name == null) {
            throw "[settings] Missing field: name";
        }
        var14.previewImage = null;
        var f_src = ["preview.jpg", "preview.png"];
        for (f in f_src) {
            if (!sys.FileSystem.exists(path + "/" + f)) {
                continue;
            }
            content = sys.io.File.getBytes(path + "/" + f);
            if (content.length == 0) {
                dat.warnings.push(f + " is empty.");
            } else {
                if (content.length > 1048576) {
                    dat.warnings.push(f + " is too large. Max size: 1MB.");
                } else {
                    dat.previewImage = { file: f, size: content.length, sha1: haxe.crypto.Sha1.make(content).toHex() };
                }
            }
            break;
        }
        if (dat.previewImage == null) {
            dat.warnings.push("No valid preview image found (preview.jpg).");
        }
        return dat;
    }
}

enum __ClosureCtx_21853 {
    Ctx(arg0: Array<Dynamic>, arg1: Bool, arg2: String, arg3: Array<Dynamic>);
}

class LangMod {
    public static var __dummy0: Int;
    public static var __dummy1: Int;
    public static var __dummy2: Int;
    public static var REG_TAG: EReg = new EReg("\\{(.*?)@([A-Z]{2}|img)\\}", "g");

    public static function listBitmapFontGlyphs(font: hxd.res.BitmapFont): haxe.ds.IntMap<h2d.Font.FontChar> {
        var t: h2d.Tile = new h2d.Tile(null, 0, 0, 1, 1);
        var fnt: h2d.Font = (new hxd.fmt.bfnt.Reader(new haxe.io.BytesInput(font.entry.getBytes(), null, null))).read((_arg) -> t);
        fnt.glyphs.set(32, null);
        fnt.glyphs.set(160, null);
        fnt.glyphs.set(12288, null);
        for (i in 0...94) {
            if (fnt.glyphs.exists(33 + i)) {
                fnt.glyphs.set(65281 + i, null);
            }
        }
        return fnt.glyphs;
    }

    public static function checkTags(texts: haxe.ds.StringMap<String>, warnings: Array<String>, isCJK: Bool): Void {
        var src: { function hasNext(): Bool; function next(): String; } = texts.keys();
        while (src.hasNext()) {
            var src1: String = src.next();
            var str: String = texts.get(src1);
            var srcTags: Array<String> = ([] : Array<String>);
            tool.WorkshopManager.LangMod.REG_TAG.map(src1, function(e: EReg): String {
        var t: String = e.matched(2);
        if (t == "img") {
            t = t + ":" + e.matched(1);
        }
        srcTags.push(t);
        return "";
    });
            tool.WorkshopManager.LangMod.REG_TAG.map(str, function(__lam0: EReg): String {
                var t: String = __lam0.matched(2);
                if (t == "img") {
                    t = t + ":" + __lam0.matched(1);
                }
                if (!srcTags.remove(t)) {
                    if (t.substr(0, 3) == "img") {
                        var var33: String;
                        var33 = 'Unknown image "${t.substr(4, null)}" in "${str}".';
                        warnings.push(var33);
                    } else {
                        warnings.push('Invalid TAG "$t" in "${str}".');
                    }
                } else {
                    var inLeft: Bool = (new EReg("^\\s", "")).match(__lam0.matched(1));
                    var inRight: Bool = (new EReg("\\s$", "")).match(__lam0.matched(1));
                    if (inLeft || inRight) {
                        var var58: String;
                        var58 = "Space in tag content: " + __lam0.matched(0);
                        warnings.push(var58);
                    }
                    if (!isCJK) {
                        var outLeft: Bool;
                        outLeft = __lam0.matchedLeft().length == 0 || (new EReg("(\\s|\"|\\(| |')$", "")).match(__lam0.matchedLeft()) || t == "img";
                        var outRight: Bool;
                        outRight = __lam0.matchedRight().length == 0 || (new EReg("^(\\s|\\.|,|\"|\\)| |:|!|\\?)", "")).match(__lam0.matchedRight()) || (new EReg("^\\{.*?@img\\}", "")).match(__lam0.matchedRight());
                        if (!outLeft && !outRight) {
                            var var85: String;
                            var85 = "Missing space around tag: " + __lam0.matched(0);
                            warnings.push(var85 + " in \"" + str + "\".");
                        } else {
                            if (!outLeft) {
                                var var96: String;
                                var96 = "Missing space before tag: " + __lam0.matched(0);
                                warnings.push(var96 + " in \"" + str + "\".");
                            } else {
                                if (!outRight) {
                                    var var108: String;
                                    var108 = "Missing space after tag: " + __lam0.matched(0);
                                    warnings.push(var108 + " in \"" + str + "\".");
                                }
                            }
                        }
                    }
                }
                return "";
            });
            for (t in srcTags) {
                if (t.substr(0, 3) == "img") {
                    warnings.push('Missing image "${t.substr(4, null)}" in $str.');
                } else {
                    warnings.push('Missing tag "$t" in $str.');
                }
            }
        }
    }

    public static function parsePath(path: String): { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; } {
        var content: haxe.io.Bytes;
        var dat: { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; } = tool.WorkshopManager.LangMod.checkLangModValidity(path);
        var src: haxe.io.Bytes = hxd.Res.load("lang/main." + dat.lang.src + ".mo").entry.getBytes();
        var srcTexts: haxe.ds.StringMap<String> = cast (new MoReader(src)).parse();
        var datTexts: haxe.ds.StringMap<String> = try (new MoReader(sys.io.File.getBytes(path + "/main.mo"))).parse() catch (e:Dynamic) null;
        if (datTexts == null) {
            throw "Invalid file main.mo";
        }
        dat.warnings = (cast GetText.checkSyntax(datTexts, srcTexts));
        tool.WorkshopManager.LangMod.checkTags(datTexts, cast dat.warnings, dat.lang.chars == "schinese" || dat.lang.chars == "tchinese" || dat.lang.chars == "korean" || dat.lang.chars == "japanese");
        var var67: Array<String> = ([] : Array<String>);
        var v: { function hasNext(): Bool; function next(): String; } = srcTexts.iterator();
        while (v.hasNext()) {
            var v1: String = v.next();
            var67.push(v1);
        }
        var arr: Array<String> = var67;
        var k: { function hasNext(): Bool; function next(): String; } = datTexts.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            while (arr.remove(k1)) {
            }
        }
        if (arr.length > 0) {
            dat.warnings.push(arr.length + " string(s) not translated.");
        }
        try {
            var glyphs: haxe.ds.IntMap<h2d.Font.FontChar> = cast tool.WorkshopManager.LangMod.listBitmapFontGlyphs(Assets.getFont(dat.lang.chars, Main.ME.options.font).font12);
            var missingChars: Array<Null<Int>> = ([] : Array<Null<Int>>);
            var str: { function hasNext(): Bool; function next(): String; } = datTexts.iterator();
            while (str.hasNext()) {
                var str1: String = str.next();
                for (i in 0...str1.length) {
                    var c: Null<Int> = str1.charCodeAt(i);
                    if (c == 10 || c == 9 || c == 32 || c == 13) {
                        continue;
                    }
                    if (!glyphs.exists(cast(c, Int)) && missingChars.indexOf(c, null) < 0) {
                        dat.warnings.push('Glyph ${String.fromCharCode(cast(c, Int))} (0x${StringTools.hex(cast(c, Int), null)}) is not available in Dead-Cells font "${dat.lang.chars}" (used in "$str1").');
                        missingChars.push(c);
                    }
                }
            }
        } catch (var15:Dynamic) {
            dat.warnings.push("Unable to check if all glyphs are available in font.");
        }
        dat.previewImage = null;
        for (f in ["preview.jpg", "preview.png"]) {
            if (!sys.FileSystem.exists(path + "/" + f)) {
                continue;
            }
            content = sys.io.File.getBytes(path + "/" + f);
            if (content.length == 0) {
                dat.warnings.push(f + " is empty.");
            } else {
                if (content.length > 1048576) {
                    dat.warnings.push(f + " is too large. Max size: 1MB.");
                } else {
                    dat.previewImage = { file: f, size: content.length, sha1: haxe.crypto.Sha1.make(content).toHex() };
                }
            }
            break;
        }
        if (dat.previewImage == null) {
            dat.warnings.push("No valid preview image found (preview.jpg).");
        }
        dat.buildInfos = { id: GitVersion.SHORT_HASH, date: GitVersion.BUILD_DATE };
        return dat;
    }

    public static function checkLangModValidity(path: String): { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; } {
        var b: haxe.io.Bytes = cast null;
        var dat: { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; } = null;
        if (!sys.FileSystem.exists(path)) {
            throw "Invalid path: " + path;
        }
        var f: String = "settings.json";
        if (!sys.FileSystem.exists(path + "/" + f)) {
            throw "Missing file: " + f;
        }
        f = "main.po";
        if (!sys.FileSystem.exists(path + "/" + f)) {
            throw "Missing file: " + f;
        }
        f = "main.mo";
        if (!sys.FileSystem.exists(path + "/" + f)) {
            throw "Missing file: " + f;
        }
        try {
            b = sys.io.File.getBytes(path + "/settings.json");
        } catch (var5:Dynamic) {
            b = null;
        }
        if (b == null) {
            throw "Failed to read settings.json";
        }
        if (b.length > 3 && b.get(0) == 239 && b.get(1) == 187 && b.get(2) == 191) {
            var var50: Int = b.length - 3;
            b = b.sub(3, var50);
        }
        try {
            var doParse2: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(b.toString())).doParse());
            dat = doParse2;
        } catch (doParse2:Dynamic) {
            dat = null;
        }
        if (dat == null) {
            throw "Invalid JSON in settings.json";
        }
        if (dat.category != "language") {
            throw "[settings] Invalid category: " + dat.category;
        }
        if (dat.name == null) {
            throw "[settings] Missing field: name";
        }
        if (dat.name.length < 1 || dat.name.length > 20) {
            throw "[settings] Invalid name";
        }
        if (dat.lang == null) {
            throw "[settings] Missing field: lang";
        }
        if (dat.lang.src == null) {
            throw "[settings] Missing field: lang.src";
        }
        if (dat.lang.src != "fr" && dat.lang.src != "en") {
            throw "[settings] Invalid lang.src";
        }
        if (dat.lang.code == null) {
            throw "[settings] Missing field: lang.code";
        }
        if (!(new EReg("^[a-z]{2}(-[A-Za-z]{2})?$", "")).match(dat.lang.code)) {
            throw "[settings] Invalid lang.code";
        }
        if (dat.lang.code == "en" || dat.lang.code == "fr") {
            throw "[settings] Invalid lang.code (reserved)";
        }
        if (dat.lang.chars == null) {
            throw "[settings] Missing field: lang.chars";
        }
        if (Assets.AVAILABLE_FONTS.indexOf(dat.lang.chars, null) < 0) {
            throw "[settings] Invalid lang.chars (availables: " + Assets.AVAILABLE_FONTS.join(", ") + ")";
        }
        return dat;
    }

    public static function isLangModValid(path: String): Bool {
        try {
            tool.WorkshopManager.LangMod.checkLangModValidity(path);
            return true;
        } catch (var1:Dynamic) {
            return false;
        }
    }

    public static function __anon_35948(warnings: __ClosureCtx_21853, isCJK: EReg): String {
        var t: String = isCJK.matched(2);
        if (t == "img") {
            t = t + ":" + isCJK.matched(1);
        }
        if (!(switch (warnings) { case __ClosureCtx_21853.Ctx(_, _, _, __param): __param; }).remove(t)) {
            if (t.substr(0, 3) == "img") {
                var var33: String;
                var33 = 'Unknown image "${t.substr(4, null)}" in "${(switch (warnings) { case __ClosureCtx_21853.Ctx(_, _, __param, _): __param; })}".';
                (switch (warnings) { case __ClosureCtx_21853.Ctx(__param, _, _, _): __param; }).push(var33);
            } else {
                (switch (warnings) { case __ClosureCtx_21853.Ctx(__param, _, _, _): __param; }).push('Invalid TAG "$t" in "${(switch (warnings) { case __ClosureCtx_21853.Ctx(_, _, __param, _): __param; })}".');
            }
        } else {
            var inLeft: Bool = (new EReg("^\\s", "")).match(isCJK.matched(1));
            var inRight: Bool = (new EReg("\\s$", "")).match(isCJK.matched(1));
            if (inLeft || inRight) {
                var var58: String;
                var58 = "Space in tag content: " + isCJK.matched(0);
                (switch (warnings) { case __ClosureCtx_21853.Ctx(__param, _, _, _): __param; }).push(var58);
            }
            if (!(switch (warnings) { case __ClosureCtx_21853.Ctx(_, __param, _, _): __param; })) {
                var outLeft: Bool;
                outLeft = isCJK.matchedLeft().length == 0 || (new EReg("(\\s|\"|\\(| |')$", "")).match(isCJK.matchedLeft()) || t == "img";
                var outRight: Bool;
                outRight = isCJK.matchedRight().length == 0 || (new EReg("^(\\s|\\.|,|\"|\\)| |:|!|\\?)", "")).match(isCJK.matchedRight()) || (new EReg("^\\{.*?@img\\}", "")).match(isCJK.matchedRight());
                if (!outLeft && !outRight) {
                    var var85: String;
                    var85 = "Missing space around tag: " + isCJK.matched(0);
                    (switch (warnings) { case __ClosureCtx_21853.Ctx(__param, _, _, _): __param; }).push(var85 + " in \"" + (switch (warnings) { case __ClosureCtx_21853.Ctx(_, _, __param, _): __param; }) + "\".");
                } else {
                    if (!outLeft) {
                        var var96: String;
                        var96 = "Missing space before tag: " + isCJK.matched(0);
                        (switch (warnings) { case __ClosureCtx_21853.Ctx(__param, _, _, _): __param; }).push(var96 + " in \"" + (switch (warnings) { case __ClosureCtx_21853.Ctx(_, _, __param, _): __param; }) + "\".");
                    } else {
                        if (!outRight) {
                            var var108: String;
                            var108 = "Missing space after tag: " + isCJK.matched(0);
                            (switch (warnings) { case __ClosureCtx_21853.Ctx(__param, _, _, _): __param; }).push(var108 + " in \"" + (switch (warnings) { case __ClosureCtx_21853.Ctx(_, _, __param, _): __param; }) + "\".");
                        }
                    }
                }
            }
        }
        return "";
    }
}
