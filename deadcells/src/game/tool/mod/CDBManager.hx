// This file has been completely decompiled.
package tool.mod;

class CDBManager {
    public static var instance: tool.mod.CDBManager;

    public var originalPak: hxd.fmt.pak.FileSystem;
    public var linesIgnored: Array<String>;

    public function new(_originalPak: hxd.fmt.pak.FileSystem) {
        this.linesIgnored = ([] : Array<String>);
        if (tool.mod.CDBManager.instance != null) {
            throw "Nope : Singleton";
        }
        tool.mod.CDBManager.instance = this;
        this.originalPak = _originalPak;
    }

    public function getAlteredCDB(): String {
        var jsonStr = hxd.Res.get_loader().loadCache("data.cdb", hxd.res.Resource).entry.getBytes().toString();
        this.linesIgnored = [];
        if (this.originalPak.exists("data.cdb_")) {
            try {
                var filesContent = new haxe.ds.StringMap<Dynamic>();
                var fileTree = new haxe.ds.StringMap<Array<Dynamic>>();
                this.expand(jsonStr, filesContent, fileTree);
                this.parseOverloadedCDB(function(_subDirName: String, _entry: hxd.fmt.pak.FileSystem.PakEntry, _additionalData: String): Bool {
        filesContent.set(_subDirName + _entry.name, { content: _entry.getBytes().toString(), additionalData: _additionalData });
        return true;
    }, function(str: String, __lam1: hxd.fmt.pak.FileSystem.PakEntry): Bool {
        var key: String = (str == "" ? "" : str.substring(0, str.length - 1));
        if (!fileTree.exists(key)) {
            fileTree.set(key, ([] : Array<String>));
        }
        (cast fileTree : haxe.ds.StringMap<Array<String>>).get(key).push(__lam1.name);
        filesContent.set((str + __lam1.name), { content: __lam1.getBytes().toString(), additionalData: "" });
        return true;
    }, filesContent);
                jsonStr = this.collapse(filesContent, fileTree);
            } catch (var15:Dynamic) {
                tool.ErrorHandler.reportError(var15);
            }
        }
        return jsonStr;
    }

    public function parseOverloadedCDB(_onOverwrite: ((String, hxd.fmt.pak.FileSystem.PakEntry, String) -> Bool), _onAdd: ((String, hxd.fmt.pak.FileSystem.PakEntry) -> Bool), _filesContent: haxe.ds.StringMap<Dynamic>): Void {
        if (!this.originalPak.exists("data.cdb_")) {
            return;
        }
        var root: hxd.fmt.pak.FileSystem.PakEntry = (cast this.originalPak.get("data.cdb_") : hxd.fmt.pak.FileSystem.PakEntry);
        if (root == null) {
            return;
        }
        var dirUnfolder: Array<hxd.fmt.pak.FileSystem.PakEntry> = new Array();
        var dirFullName: Array<String> = new Array();
        dirUnfolder.push(root);
        dirFullName.push("");
        var i: Int = 0;
        while (i < dirUnfolder.length) {
            var dirUnfolder2: hxd.fmt.pak.FileSystem.PakEntry = dirUnfolder[i];
            for (entry in dirUnfolder2.subs) {
                var subDirName: String;
                subDirName = dirFullName[i];
                if (subDirName != "") {
                    subDirName = subDirName + "/";
                }
                if (entry.get_isDirectory()) {
                    dirUnfolder.push(entry);
                    var subDirName1: String;
                    subDirName1 = subDirName + entry.name;
                    dirFullName.push(subDirName1);
                } else {
                    if (_filesContent.exists(subDirName + entry.name)) {
                        if (!tool.mod.DLCSecurityTools.canOverride(subDirName, entry, _filesContent)) {
                            if (this.linesIgnored == null) {
                                this.linesIgnored = ([] : Array<String>);
                            }
                            this.linesIgnored.push(subDirName + entry.name);
                        } else {
                            if (entry.name.indexOf("__.json", null) == -1) {
                                var additionalData: String;
                                additionalData = (cast _filesContent.get(subDirName + entry.name) : { var additionalData: String; var content: String; }).additionalData;
                                if (_onOverwrite != null && !_onOverwrite(subDirName, entry, additionalData)) {
                                    return;
                                }
                            }
                        }
                    } else {
                        if (entry.name.indexOf("__.json", null) == -1 && _onAdd != null && !_onAdd(subDirName, entry)) {
                            return;
                        }
                    }
                }
            }
            i++;
        }
    }

    @:analyzer(no_optimize)
    public function expand(_cdbJson: String, _filesContent: haxe.ds.StringMap<Dynamic>, _fileTree: haxe.ds.StringMap<Array<Dynamic>>): Void {
        var lineids: Array<String> = ["id", "item", "name", "room", "animId"];
        var json: { var compress: Bool; var customTypes: Array<DynElem>; var format: String; var sheets: Array<{ var columns:Array<String>; var lines:Array<Dynamic>; var name:String; var props:{ var displayColumn:String; var displayIcon:String; var hasGroup:Null<Bool>; var hasIndex:Null<Bool>; var hide:Null<Bool>; var isProps:Null<Bool>; var level:{ var tileSets:Dynamic; }; var separatorTitles:Array<String>; }; var separators:Array<Int>; }>; } = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(_cdbJson)).doParse());
        var sheetIndex: Int = 0;
        for (sheet in json.sheets) {
            var columnNames: Array<String> = new Array();
            var subDir: String = sheet.name;
            var fileList: Array<String> = new Array();
            _fileTree.set(subDir, fileList);
            var sheetStruct: Dynamic = {};
            Reflect.setField(sheetStruct, "__table_index", sheetIndex);
            Reflect.setField(sheetStruct, "__columns", sheet.columns);
            _filesContent.set(subDir + "/" + "__STRUCTURE__.json", { content: haxe.format.JsonPrinter.print(sheetStruct, null, null), additionalData: "" });
            fileList.push("__STRUCTURE__.json");
            var separators: Array<tool.mod.CDBManager.CDBSeparator> = new Array();
            var i: Int;
            if (sheet.separators != null && sheet.props != null && sheet.props.separatorTitles != null) {
                for (i in 0...sheet.separators.length) {
                    separators.push(new tool.mod.CDBManager.CDBSeparator(i, sheet.props.separatorTitles[i], sheet.separators[i]));
                }
            }
            var separatorsCount: Int = separators.length;
            var lineIndex: Int;
            if (separatorsCount > 0) {
                var compare: ((Dynamic, Dynamic) -> Int) = (a:tool.mod.CDBManager.CDBSeparator, b:tool.mod.CDBManager.CDBSeparator) -> Reflect.compare(a.lineIndex, b.lineIndex);
                separators.sort(compare);
            }
            sheet.props.separatorTitles = null;
            var value: String = haxe.format.JsonPrinter.print(sheet.props, null, null);
            value = this.stringReplace(this.stringReplace(value, "\"separatorTitles\":null,", ""), "\"separatorTitles\":null", "");
            _filesContent.set(subDir + "/" + "__PROPS__.json", { content: value, additionalData: "" });
            fileList.push("__PROPS__.json");
            lineIndex = 0;
            var columnID: String = "";
            var count: Int = sheet.lines.length;
            var maxDigitCount: Int = this.digitCount(count);
            var currentGroup: Int = -1;
            for (line in (cast sheet.lines : Array<Dynamic>)) {
                while (separatorsCount > 0 && currentGroup + 1 < separatorsCount && lineIndex >= separators[currentGroup + 1].lineIndex) {
                    currentGroup++;
                }
                Reflect.setField(line, "__separator_group_ID", currentGroup);
                var groupName: String = "";
                if (currentGroup >= 0 && currentGroup < separatorsCount) {
                    groupName = separators[currentGroup].name;
                }
                Reflect.setField(line, "__separator_group_Name", groupName);
                Reflect.setField(line, "__original_Index", lineIndex);
                var fileName: String = null;
                var property: Dynamic;
                if (columnID == "") {
                    var i = 0;
                    while (i < lineids.length && fileName == null) {
                        try {
                            property = Reflect.getProperty(line, lineids[i]);
                            var property2: String;
                            if (property == null) {
                                property2 = null;
                            } else {
                                property2 = Std.string(property);
                            }
                            fileName = property2;
                        } catch (property:Dynamic) {
                        }
                        i++;
                    }
                } else {
                    try {
                        property = Reflect.getProperty(line, columnID);
                        var property3: String;
                        if (property == null) {
                            property3 = null;
                        } else {
                            property3 = Std.string(property);
                        }
                        fileName = property3;
                    } catch (property:Dynamic) {
                    }
                }
                var indexString: String = Std.string(lineIndex);
                if (fileName == null || fileName == "") {
                    fileName = indexString + "-UnnamedLine";
                }
                var content = haxe.format.JsonPrinter.print(line, null, null);
                _filesContent.set(subDir + "/" + fileName + ".json", { content: content, additionalData: groupName + ";" + Std.string(currentGroup) });
                fileList.push(fileName + ".json");
                lineIndex++;
            }
            sheetIndex++;
        }
    }

    public function collapse(_filesContent: haxe.ds.StringMap<Dynamic>, _fileTree: haxe.ds.StringMap<Array<Dynamic>>): String {
        var root: Dynamic = {};
        var sheets: Array<Dynamic> = [];
        Reflect.setField(root, "sheets", sheets);
        var sortedSheets: Array<{ var index: Int; var object: Dynamic; }> = new Array();
        var dir: { function hasNext(): Bool; function next(): String; } = _fileTree.keys();
        while (dir.hasNext()) {
            var dir1: String = dir.next();
            var sheet: Dynamic = {};
            var lines: Array<Dynamic> = [];
            var props: Dynamic = null;
            var separators: Array<Dynamic> = [];
            Reflect.setField(sheet, "name", dir1);
            var separatorList: Array<tool.mod.CDBManager.CDBSeparator> = new Array();
            var invalidatedGroupID: Int = -2;
            var oldSeparatorList: Array<tool.mod.CDBManager.CDBSeparator> = new Array();
            var originalSeparatorList: Array<String> = new Array();
            for (file in (cast _fileTree : haxe.ds.StringMap<Array<String>>).get(dir1)) {
                if (file.substr(file.length - 5, 5).toLowerCase() == ".json" && file != "__STRUCTURE__.json" && file != "__PROPS__.json") {
                    var fullFileName:String;
                    if (dir1 == "") {
                        fullFileName = "";
                    } else {
                        fullFileName = dir1 + "/";
                    }
                    var fullFileName1 = fullFileName + file;
                    var fileContent = (cast _filesContent : haxe.ds.StringMap<{ var additionalData:String; var content:String; }>).get(fullFileName1);
                    var oldSeparatorInfo = fileContent.additionalData;
                    if (oldSeparatorInfo != "") {
                        var whereIs = oldSeparatorInfo.indexOf(";", null);
                        var sepName = oldSeparatorInfo.substr(0, whereIs);
                        var sep = new tool.mod.CDBManager.CDBSeparator(cast(Std.parseInt(oldSeparatorInfo.substr(whereIs + 1, oldSeparatorInfo.length - (whereIs + 1))), Int), sepName, 0);
                        oldSeparatorList.push(sep);
                        originalSeparatorList.push(sepName);
                    }
                }
            }
            for (file in (cast _fileTree : haxe.ds.StringMap<Array<String>>).get(dir1)) {
                if (file.substr(file.length - 5, 5).toLowerCase() == ".json" && file != "__STRUCTURE__.json" && file != "__PROPS__.json") {
                    var fullFileName:String;
                    if (dir1 == "") {
                        fullFileName = "";
                    } else {
                        fullFileName = dir1 + "/";
                    }
                    var fullFileName1 = fullFileName + file;
                    var fileContent = (cast _filesContent : haxe.ds.StringMap<{ var additionalData:String; var content:String; }>).get(fullFileName1);
                    var content = fileContent.content;
                    var line = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(content)).doParse());
                    var groupID = cast(Reflect.field(line, "__separator_group_ID"), Int);
                    var name = cast(Reflect.field(line, "__separator_group_Name"), String);
                    var sep1: tool.mod.CDBManager.CDBSeparator = new tool.mod.CDBManager.CDBSeparator(groupID, name, 0);
                    var findOccurence = function(_name: String): Bool {
                        for (separator in separatorList) {
                            if (separator.name == _name) {
                                return true;
                            }
                        }
                        return false;
                    };
                    if (groupID != -1 && !findOccurence(name)) {
                        var bFound: Bool = false;
                        var bExistedInMaster: Bool = originalSeparatorList.indexOf(sep1.name, null) != -1;
                        var removeDuplicates = function(rtLiftedArg: tool.mod.CDBManager.CDBSeparator): Void {
                            while (true) {
                                var length: Int = separatorList.length;
                                if (length != 0) {
                                    var i: Int = 0;
                                    while (i < separatorList.length && separatorList[i].id != rtLiftedArg.id) {
                                        i++;
                                    }
                                    bFound = i < separatorList.length;
                                    if (bFound) {
                                        var n: Int = 0;
                                        while (n < separatorList.length) {
                                            var separator: tool.mod.CDBManager.CDBSeparator = separatorList[n];
                                            n++;
                                            if (separator.id > rtLiftedArg.id) {
                                                separator.id += 1;
                                            }
                                        }
                                        rtLiftedArg.id += 1;
                                    }
                                }
                                if (bFound != true) {
                                    break;
                                }
                            }
                        };
                        if (bExistedInMaster) {
                            removeDuplicates(sep1);
                            separatorList.push(sep1);
                        } else {
                            var oldSeparatorInfo = fileContent.additionalData;
                            if (oldSeparatorInfo != "") {
                                var whereIs = oldSeparatorInfo.indexOf(";", null);
                                var sepName = oldSeparatorInfo.substr(0, whereIs);
                                var sepID: Null<Int> = Std.parseInt(oldSeparatorInfo.substr(whereIs + 1, oldSeparatorInfo.length - (whereIs + 1)));
                                if (sepID != -1 && !findOccurence(sepName)) {
                                    var bExistedInMaster1: Bool = originalSeparatorList.indexOf(sepName, null) != -1;
                                    if (bExistedInMaster1) {
                                        var sep = new tool.mod.CDBManager.CDBSeparator(cast(sepID, Int), sepName, 0);
                                        removeDuplicates(sep);
                                        separatorList.push(sep);
                                    }
                                }
                            }
                        }
                    }
                }
            }
            separatorList.sort((a,b) -> Reflect.compare(a.id, b.id));
            var i = 0;
            while (i < separatorList.length) {
                var separatorList2: tool.mod.CDBManager.CDBSeparator = separatorList[i];
                separatorList2.id = i;
                i++;
            }
            var sortedLines: Array<{ var index: Int; var sorter: haxe.Int64; }> = new Array();
            var lineObjs: Array<Dynamic> = new Array<Dynamic>();
            for (file in (cast _fileTree : haxe.ds.StringMap<Array<String>>).get(dir1)) {
                if (file.substr(file.length - 5, 5).toLowerCase() != ".json") {
                    continue;
                }
                var fullFileName:String;
                if (dir1 == "") {
                    fullFileName = "";
                } else {
                    fullFileName = dir1 + "/";
                }
                var fullFileName1 = fullFileName + file;
                var get2: { var additionalData: String; var content: String; };
                get2 = (cast _filesContent : haxe.ds.StringMap<{ var additionalData:String; var content:String; }>).get(fullFileName1);
                var content = get2.content;
                var jsonObj: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(content)).doParse());
                if (file == "__STRUCTURE__.json") {
                    Reflect.setField(sheet, "columns", (Reflect.field(jsonObj, "__columns") : Array<Dynamic>).copy());
                    var indexS: Int = cast(Reflect.field(jsonObj, "__table_index"), Int);
                    sortedSheets.push({ index: indexS, object: sheet });
                } else {
                    if (file == "__PROPS__.json") {
                        props = jsonObj;
                    } else {
                        var line = jsonObj;
                        var getGroupIDForName = function(rtLiftedArg: String): Int {
                            var length: Int = separatorList.length;
                            if (length == 0 || rtLiftedArg == "") {
                                return -1;
                            }
                            var i: Int = 0;
                            while (i < separatorList.length && separatorList[i].name != rtLiftedArg) {
                                i++;
                            }
                            if (i < separatorList.length) {
                                return separatorList[i].id;
                            } else {
                                return invalidatedGroupID;
                            }
                        };
                        var groupID = getGroupIDForName((cast Reflect.field(jsonObj, "__separator_group_Name") : String));
                        if (groupID != invalidatedGroupID) {
                            jsonObj.group = groupID;
                            for (i1 in 0...separatorList.length) {
                                if (groupID < separatorList[i1].id) {
                                    separatorList[i1].pushLine();
                                } else {
                                    if (separatorList[i1].id == groupID) {
                                        var name:String = Reflect.field(line, "__separator_group_Name");
                                        if (separatorList[i1].name != name) {
                                            separatorList[i1].pushLine();
                                        }
                                    }
                                }
                            }
                            var originalIndex: Int = cast(Reflect.field(line, "__original_Index"), Int);
                            var n2: haxe.Int64 = haxe.Int64.make(groupID + 1, originalIndex);
                            sortedLines.push({ sorter: n2, index: lineObjs.length });
                            lineObjs.push(line);
                            Reflect.deleteField(line, "__separator_group_ID");
                            Reflect.deleteField(line, "__separator_group_Name");
                            Reflect.deleteField(line, "__original_Index");
                        }
                    }
                }
            }
            sortedLines.sort(function(a: { var index: Int; var sorter: haxe.Int64; }, b: { var index: Int; var sorter: haxe.Int64; }): Int {
                if (a.sorter.high == b.sorter.high) {
                    return Reflect.compare(a.sorter.low, b.sorter.low);
                }
                return Reflect.compare(a.sorter.high, b.sorter.high);
            });
            for (i1 in 0...sortedLines.length) {
                lines.push(lineObjs[sortedLines[i1].index]);
            }
            if (separatorList.length > 0) {
                if (props == null) {
                    props = {};
                }
                separatorList.sort((a,b) -> Reflect.compare(a.lineIndex, b.lineIndex));
                var separatorTitles: Array<String> = new Array();
                Reflect.setField(props, "separatorTitles", separatorTitles);
                for (sep in separatorList) {
                    if (sep.lineIndex > -1) {
                        separators.push(sep.lineIndex);
                        separatorTitles.push(sep.name);
                    }
                }
            }
            Reflect.setField(sheet, "lines", lines);
            Reflect.setField(sheet, "separators", separators);
            Reflect.setField(sheet, "props", props);
        }
        sortedSheets.sort((a,b) -> Reflect.compare(a.index, b.index));
        for (i in 0...sortedSheets.length) {
            sheets.push(sortedSheets[i].object);
        }
        Reflect.setField(root, "compress", false);
        Reflect.setField(root, "customTypes", []);
        var res: String = haxe.format.JsonPrinter.print(root, null, null);
        return res;
    }

    public function stringReplace(_reference: String, _oldString: String, _newString: String): String {
        if (_reference != "" && _oldString != "") {
            var whereIs: Int = _reference.indexOf(_oldString, null);
            if (whereIs == -1) {
                return _reference;
            }
            var oldStringLength: Int = _oldString.length;
            var start: Int = 0;
            var res: String = "";
            while (whereIs != -1) {
                var substring: String;
                substring = _reference.substring(start, whereIs);
                res = res + substring;
                var str: String;
                str = res + _newString;
                res = str;
                start = whereIs;
                var n: Null<Int>;
                n = whereIs + oldStringLength;
                whereIs = _reference.indexOf(_oldString, n);
            }
            if (start + oldStringLength < _reference.length) {
                res = res + _reference.substring(start + oldStringLength, null);
            }
            return res;
        }
        return _reference;
    }

    public function digitCount(_value: Int): Int {
        var res: Int = 0;
        while (true) {
            var n: Int = cast(_value / 10.0, Int);
            _value = n;
            if (_value <= 0) {
                break;
            }
            res++;
        }
        return res + 1;
    }
}

class CDBSeparator {
    public var id: Int;
    public var name: String;
    public var lineIndex: Int;

    public function new(_id: Int, _name: String, _lineIndex: Int) {
        this.id = _id;
        this.name = _name;
        this.lineIndex = _lineIndex;
    }

    public function pushLine(): Void {
        this.lineIndex++;
    }
}
