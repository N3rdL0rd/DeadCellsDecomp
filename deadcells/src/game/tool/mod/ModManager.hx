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
        var bytes: haxe.io.Bytes;
        var data: { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; };
        while (this.modStates.pop() != null) {
        }
#if (deadcells_no_steam || deadcells_no_mods)
        return;
#end
        var mods: Array<Item> = Item.listSubscribed();
        var modItems: Array<Item> = new Array();
        if (mods != null) {
            for (mod in mods) {
                var inf = mod.getInstallInfo();
                if (inf == null) {
                    continue;
                }
                var hasScriptFolder: Bool = sys.FileSystem.exists(inf.path + "/Scripts");
                if (!sys.FileSystem.exists(inf.path + "/res.pak") && !hasScriptFolder) {
                    continue;
                }
                if (!sys.FileSystem.exists(inf.path + "/settings.json")) {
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
                if (data == null) {
                    continue;
                }
                if (data.name == null) {
                    continue;
                }
                this.modStates.push(new ModState(mod, data.name + " (" + haxe.Int64.toStr((mod.id : UID).getInt64()) + ")", inf.path + "/res.pak", hasScriptFolder));
                modItems.push(mod);
            }
            var query: Query = Query.details(modItems);
            query.set_returnKeyValueTags(true);
            query.send((bSuccess) -> {
                if (bSuccess && this.modStates != null) {
                    for (i in 0...query.resultsReturned) {
                        var result: Pkg_steam_ugc_Query_Result = query.getResult(i);
                        var bShouldWarn: Bool = true;
                        if (result != null && result.keyValueTags != null) {
                            var modIndex: Int = 0;
                            while (modIndex < result.keyValueTags.length && result.keyValueTags[modIndex].key != "warnMeta") {
                                modIndex++;
                            }
                            bShouldWarn = modIndex >= result.keyValueTags.length || result.keyValueTags[modIndex].value == "true";
                        }
                        if (result != null && result.id != null) {
                            var modIndex2: Int = 0;
                            while (modIndex2 < this.modStates.length && (this.modStates[modIndex2].item.id : UID).getInt64() != (result.id : UID).getInt64()) {
                                modIndex2++;
                            }
                            if (modIndex2 < this.modStates.length) {
                                this.modStates[modIndex2].shouldWarn = bShouldWarn;
                            }
                        }
                    }
                }
                query.close();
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
        for (modState in this.modStates) {
            var modStateId = (modState.item.id : UID).getInt64();
            for (modId in modIds) {
                if (modId != modStateId) {
                    continue;
                }
                if (!modState.activated) {
                    return true;
                }
                break;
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
        var modState: tool.mod.ModManager.ModState = null;
        var i: Int = 0;
        while (modState == null && i < this.modStates.length) {
            var int64 = (this.modStates[i].item.id : UID).getInt64();
            if (int64 == _modID) {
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
        for (modID in _modIDs) {
            if (modID == (this.item.id : UID).getInt64()) {
                return true;
            }
            if (!this.isCompatibleWithMod(tool.mod.ModManager.instance.findMod(modID))) {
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
        try {
            if (this.fileList.length == 0 && sys.FileSystem.exists(this.pakPath)) {
                var fileInput: sys.io.FileInput = sys.io.File.read(this.pakPath);
                var modPakInfo: hxd.fmt.pak.Data = (new hxd.fmt.pak.Reader(fileInput)).readHeader();
                var directories: Array<hxd.fmt.pak.Data.File> = new Array();
                var fullPaths: Array<String> = new Array();
                var i: Int = 0;
                directories.push(modPakInfo.root);
                fullPaths.push("");
                while (i < directories.length) {
                    var j: Int = 0;
                    var content: Array<hxd.fmt.pak.Data.File> = directories[i].content;
                    while (j < content.length) {
                        var f: hxd.fmt.pak.Data.File = content[j];
                        j++;
                        if (f.isDirectory) {
                            directories.push(f);
                            fullPaths.push(fullPaths[i] + "/" + f.name);
                        } else {
                            this.fileList.push(fullPaths[i] + "/" + f.name);
                        }
                    }
                    i++;
                }
            }
        } catch (var1:Dynamic) {
            throw Std.string(var1) + " trying to update file list for pak " + this.pakPath;
        }
    }
}
