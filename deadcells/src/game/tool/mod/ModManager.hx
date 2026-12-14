// This file has been completely decompiled.
package tool.mod;

import steam.UID.UID;
import steam.ugc.Item;
import steam.ugc.Query;
import steam.ugc.Query.Result as Pkg_steam_ugc_Query_Result;

class ModManager {
    public static var instance: tool.mod.ModManager;

    public var originalPak: hxd.fmt.pak.FileSystem;
    public var modStates: Array<tool.mod.ModManager.ModState>;
    public var workshopTest: Bool;

    public function new(_originalPak: hxd.fmt.pak.FileSystem) {
        if (tool.mod.ModManager.instance != null) {
            throw "Only one instance of the pak file system should be created";
        }
        if (_originalPak == null) {
            throw "Cannot initialize the mod manager with a null pak";
        }
        this.originalPak = _originalPak;
        tool.mod.ModManager.instance = this;
        this.modStates = new Array();
        this.workshopTest = false;
        hxd.res.Resource.LIVE_UPDATE = true;
        new tool.mod.CDBManager(this.originalPak);
    }

    public function onSteamInit(): Void {
        Item.init(this.onItemDownloaded, this.onItemInstalled);
        this.refreshModsList();
    }

    public function refreshModsList(): Void {
        var pop2: Dynamic;
        var inf: { var path: String; var size: Dynamic; var timestamp: Dynamic; };
        var infPath: String;
        var hasScriptFolder: Bool;
        var infPath2: String;
        var bytes: haxe.io.Bytes = cast null;
        var data: { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<Dynamic>; } = null;
        var var1: tool.mod.ModManager = this;
        do {
            pop2 = this.modStates.pop();
        } while (pop2 != null);
        var mods: Array<Item> = Item.listSubscribed();
        var modItems: Array<Item> = new Array();
        if (mods != null) {
            for (mod in mods) {
                inf = mod.getInstallInfo();
                if (inf == null) {
                    continue;
                }
                infPath = inf.path;
                hasScriptFolder = sys.FileSystem.exists(inf.path + "/Scripts");
                infPath2 = inf.path;
                if (!sys.FileSystem.exists(inf.path + "/res.pak") && !hasScriptFolder || !sys.FileSystem.exists(inf.path + "/settings.json")) {
                    continue;
                }
                try {
                    bytes = sys.io.File.getBytes(inf.path + "/settings.json");
                } catch (pop2:Dynamic) {
                    bytes = null;
                }
                if (bytes == null) {
                    continue;
                }
                try {
                    data = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(bytes.toString())).doParse());
                } catch (var19:Dynamic) {
                    data = null;
                }
                if (data == null || data.name == null) {
                    continue;
                }
                this.modStates.push(new tool.mod.ModManager.ModState(mod, data.name + " (" + (cast (haxe.Int64.toStr((mod.id : UID).getInt64())) : String) + ")", inf.path + "/res.pak", hasScriptFolder));
                modItems.push(mod);
            }
            var query: Query = Query.details(modItems);
            query.set_returnKeyValueTags(true);
            query.send((this_) -> {
        var result: Pkg_steam_ugc_Query_Result;
        var bShouldWarn: Bool;
        var modIndex: Int;
        var modStates2: Array<Dynamic>;
        var int64: Dynamic;
        var int642: Dynamic;
        var var55: Bool;
        var modStates3: Array<Dynamic>;
        if (this_ && var1.modStates != null) {
            var resultsReturned2: Int = query.resultsReturned;
            for (i in 0...resultsReturned2) {
                result = query.getResult(i);
                bShouldWarn = true;
                if (result != null && result.keyValueTags != null) {
                    modIndex = 0;
                    while (modIndex < result.keyValueTags.length) {
                        if (result.keyValueTags[modIndex].key == "warnMeta") {
                            break;
                        }
                        modIndex++;
                    }
                    bShouldWarn = modIndex >= result.keyValueTags.length || result.keyValueTags[modIndex].value == "true";
                }
                if (result != null && result.id != null) {
                    modIndex = 0;
                    while (true) {
                        modStates2 = var1.modStates;
                        if (modIndex < modStates2.length) {
                            int64 = (var1.modStates[modIndex].item.id : UID).getInt64();
                            int642 = (result.id : UID).getInt64();
                            var55 = int64.high != int642.high || int64.low != int642.low;
                        } else {
                            var55 = false;
                        }
                        if (!var55) {
                            break;
                        }
                        modIndex++;
                    }
                    modStates3 = var1.modStates;
                    if (modIndex < modStates3.length) {
                        var1.modStates[modIndex].shouldWarn = bShouldWarn;
                    }
                }
            }
        }
        query.close();
        return;
    });
        }
    }

    public function deactivateAllMods(_workshopTest: Bool = false): Bool {
        var deactivated: Bool = false;
        for (modState in this.modStates) {
            if (modState.activated) {
                deactivated = this.unloadModPak(modState);
                modState.activated = false;
            }
        }
        tool.mod.script.ScriptManager.get_instance().reset();
        this.reloadAssets();
        this.workshopTest = _workshopTest;
        return deactivated;
    }

    public function retrieveActivatedModsIDs(_activatedMods: Array<haxe.Int64>): Void {
        if (this.workshopTest || _activatedMods == null) {
            return;
        }
        var modStates2: Array<tool.mod.ModManager.ModState> = cast this.modStates;
        for (modState in modStates2) {
            if (modState.activated) {
                _activatedMods.push((modState.item.id : UID).getInt64());
            }
        }
    }

    public function reloadAssets(): Void {
        if (Assets.lib != null) {
            Assets.lib.reloadCache(["atlas/titleScreen.atlas"]);
        }
        var jsonStr: String = tool.mod.CDBManager.instance.getAlteredCDB();
        Data.loadJson(jsonStr);
    }

    public function getMods(): Array<tool.mod.ModManager.ModState> {
        return this.modStates;
    }

    public function onSaveLoaded(_activatedMods: Array<haxe.Int64>): Void {
        if (!this.workshopTest && this.needReload(_activatedMods)) {
            tool.log.LogUtils.logInformation("Reload mods on save reload", cast { fileName: "src/tool/mod/ModManager.hx", lineNumber: 198, className: "tool.mod.ModManager", methodName: "onSaveLoaded" });
            this.deactivateAllMods();
            for (id in _activatedMods) {
                this.activateMod(id);
            }
            this.reloadAssets();
        }
    }

    public function needReload(modIds: Array<haxe.Int64>): Bool {
        var modStateId: Dynamic;
        for (modState in this.modStates) {
            modStateId = (modState.item.id : UID).getInt64();
            for (modId in modIds) {
                if (!(modId.high != modStateId.high)) {
                    if (modId.low != modStateId.low) {
                        continue;
                    }
                    if (!modState.activated) {
                        return true;
                    }
                    break;
                }
            }
        }
        return false;
    }

    public function activateMod(_modID: haxe.Int64): Void {
        var modState: tool.mod.ModManager.ModState = this.findMod(_modID);
        if (modState != null && !modState.activated) {
            var inf: { var path: String; var size: Dynamic; var timestamp: Dynamic; } = modState.item.getInstallInfo();
            if (inf == null) {
                modState.item.download(true);
                return;
            }
            if (modState.item.getState() & 8 != 0) {
                modState.item.download(true);
            }
            this.loadModPak(inf.path + "/res.pak");
            tool.mod.script.ScriptManager.get_instance().loadScripts(modState.pakPath.substr(0, modState.pakPath.lastIndexOf("/res.pak", null)) + "/Scripts/");
            modState.activated = true;
            return;
        }
    }

    public function findMod(_modID: haxe.Int64): tool.mod.ModManager.ModState {
        var int64: Dynamic;
        var modState: tool.mod.ModManager.ModState = null;
        var i: Int = 0;
        while (modState == null) {
            if (i >= this.modStates.length) {
                break;
            }
            int64 = (this.modStates[i].item.id : UID).getInt64();
            var high2: Int = int64.high;
            if (int64.high == _modID.high && int64.low == _modID.low) {
                modState = this.modStates[i];
            }
            i++;
        }
        return modState;
    }

    public function loadModPak(_path: String): Bool {
        if (this.originalPak != null && sys.FileSystem.exists(_path)) {
            this.originalPak.loadModPak(_path);
            return true;
        }
        return false;
    }

    public function unloadModPak(_mod: tool.mod.ModManager.ModState): Bool {
        if (this.originalPak != null && sys.FileSystem.exists(_mod.pakPath)) {
            this.originalPak.unloadModPak(_mod.pakPath);
            return true;
        }
        return false;
    }

    public function unloadModPakFromPath(pakPath: String): Bool {
        if (this.originalPak != null && sys.FileSystem.exists(pakPath)) {
            this.originalPak.unloadModPak(pakPath);
            return true;
        }
        return false;
    }

    public function onItemDownloaded(_item: Item): Void {
    }

    public function onItemInstalled(_item: Item): Void {
    }
}

class ModState {
    public var item: Item;
    public var shouldWarn: Bool;
    public var hasScripts: Bool;
    public var activated: Bool;
    public var name: String;
    public var pakPath: String;
    public var fileList: Array<String>;

    public function new(_item: Item, _name: String, _pakPath: String, _hasScripts: Bool) {
        this.item = _item;
        this.name = _name;
        this.pakPath = _pakPath;
        this.activated = false;
        this.shouldWarn = true;
        this.hasScripts = _hasScripts;
        this.fileList = ([] : Array<String>);
    }

    public function isCompatibleWith(_modIDs: Array<haxe.Int64>): Bool {
        var int64: Dynamic;
        var otherModState: tool.mod.ModManager.ModState;
        for (modID in _modIDs) {
            int64 = (this.item.id : UID).getInt64();
            if (modID.high == int64.high && modID.low == int64.low) {
                return true;
            }
            otherModState = tool.mod.ModManager.instance.findMod(modID);
            if (!this.isCompatibleWithMod(otherModState)) {
                return false;
            }
        }
        return true;
    }

    public function isCompatibleWithMod(_otherModState: tool.mod.ModManager.ModState): Bool {
        this.updateFileList();
        _otherModState.updateFileList();
        for (fileName in _otherModState.fileList) {
            if (this.fileList.indexOf(fileName, null) != -1) {
                return false;
            }
        }
        if (this.hasScripts == _otherModState.hasScripts) {
            return !this.hasScripts;
        }
        return true;
    }

    public function updateFileList(): Void {
        var fileInput: sys.io.FileInput = cast null;
        var modPakInfo: hxd.fmt.pak.Data = cast null;
        var directories: Array<hxd.fmt.pak.Data.File> = null;
        var fullPaths: Array<String> = null;
        var i: Int = 0;
        var var24: Int = 0;
        var content2: Array<hxd.fmt.pak.Data.File> = null;
        var f: hxd.fmt.pak.Data.File = cast null;
        var fileList2: Array<String> = null;
        var var44: String = null;
        try {
            if (this.fileList.length == 0 && sys.FileSystem.exists(this.pakPath)) {
                fileInput = sys.io.File.read(this.pakPath);
                modPakInfo = (new hxd.fmt.pak.Reader(fileInput)).readHeader();
                directories = new Array();
                fullPaths = new Array();
                i = 0;
                directories.push(modPakInfo.root);
                fullPaths.push("");
                while (true) {
                    if (i >= directories.length) {
                        break;
                    }
                    var24 = 0;
                    content2 = cast directories[i].content;
                    while (true) {
                        if (var24 >= content2.length) {
                            break;
                        }
                        f = content2[var24];
                        var24++;
                        if (f.isDirectory) {
                            directories.push(f);
                            fullPaths.push(fullPaths[i] + "/" + f.name);
                            continue;
                        }
                        fileList2 = cast this.fileList;
                        var44 = fullPaths[i] + "/" + f.name;
                        fileList2.push(var44);
                        continue;
                    }
                    i++;
                    continue;
                }
            }
        } catch (var1:Dynamic) {
            throw Std.string(var1) + " trying to update file list for pak " + this.pakPath;
        }
    }
}
