// This file has been completely decompiled.
package tool.mod;

enum __ClosureCtx_17362 {
    Ctx(arg0: Array<Dynamic>, arg1: Array<Dynamic>);
}

enum __ClosureCtx_22254 {
    Ctx(arg0: haxe.ds.StringMap<Dynamic>, arg1: haxe.ds.StringMap<Dynamic>);
}

enum __ClosureCtx_7272 {
    Ctx(arg0: Array<Dynamic>, arg1: Int);
}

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
        var filesContent: haxe.ds.StringMap<Dynamic> = null;
        var fileTree: haxe.ds.StringMap<Array<Dynamic>> = null;
        var jsonStr: String = hxd.Res.get_loader().loadCache("data.cdb", hxd.res.Resource).entry.getBytes().toString();
        this.linesIgnored = ([] : Array<String>);
        if (this.originalPak.exists("data.cdb_")) {
            try {
                filesContent = new haxe.ds.StringMap<Dynamic>();
                fileTree = new haxe.ds.StringMap<Array<Dynamic>>();
                this.expand(jsonStr, filesContent, fileTree);
                this.parseOverloadedCDB(function(_subDirName: String, _entry: hxd.fmt.pak.FileSystem.PakEntry, _additionalData: String): Bool {
        filesContent.set(_subDirName + _entry.name, { content: _entry.getBytes().toString(), additionalData: _additionalData });
        return true;
    }, (__lam0: String, __lam1: hxd.fmt.pak.FileSystem.PakEntry) -> __anon_35997(__ClosureCtx_22254.Ctx(filesContent, fileTree), __lam0, __lam1), filesContent);
                jsonStr = this.collapse(filesContent, fileTree);
            } catch (var15:Dynamic) {
                tool.ErrorHandler.reportError(var15);
            }
        }
        return jsonStr;
    }

    public function parseOverloadedCDB(_onOverwrite: ((String, hxd.fmt.pak.FileSystem.PakEntry, String) -> Bool), _onAdd: ((String, hxd.fmt.pak.FileSystem.PakEntry) -> Bool), _filesContent: haxe.ds.StringMap<Dynamic>): Void {
        var subDirName: String;
        var subDirName1: String;
        var additionalData: String;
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
            var var11: hxd.fmt.pak.FileSystem.PakEntry = dirUnfolder[i];
            for (entry in var11.subs) {
                subDirName = dirFullName[i];
                if (subDirName != "") {
                    subDirName = subDirName + "/";
                }
                if (entry.get_isDirectory()) {
                    dirUnfolder.push(entry);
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

    public function expand(_cdbJson: String, _filesContent: haxe.ds.StringMap<Dynamic>, _fileTree: haxe.ds.StringMap<Array<Dynamic>>): Void {
        var columnNames: Array<Dynamic>;
        var subDir: String;
        var fileList: Array<String>;
        var sheetStruct: Dynamic;
        var var63: String;
        var var65: String;
        var print2: String;
        var separators: Array<tool.mod.CDBManager.CDBSeparator>;
        var separatorsLength: Int;
        var i: Int;
        var separatorsCount: Int;
        var var39: ((Dynamic, Dynamic) -> Int);
        var value: String;
        var stringReplace2: String;
        var var89: String;
        var var90: String;
        var var91: { var additionalData: String; var content: String; };
        var lineIndex: Int;
        var columnID: String;
        var count: Int;
        var maxDigitCount: Int;
        var currentGroup: Int;
        var groupName: String;
        var fileName: String = null;
        var var23: Dynamic = null;
        var var115: String = null;
        var var116: String = null;
        var indexString: String;
        var content: String;
        var var123: String;
        var var125: String;
        var var132: String;
        var lineids: Array<String> = ["id", "item", "name", "room", "animId"];
        var json: { var compress: Bool; var customTypes: Array<Dynamic>; var format: String; var sheets: Array<Dynamic>; } = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(_cdbJson)).doParse());
        var sheetIndex: Int = 0;
        for (sheet in json.sheets) {
            columnNames = new Array();
            subDir = sheet.name;
            fileList = new Array();
            _fileTree.set(subDir, fileList);
            sheetStruct = {};
            Reflect.setField(sheetStruct, "__table_index", sheetIndex);
            Reflect.setField(sheetStruct, "__columns", sheet.columns);
            var63 = subDir + "/";
            var65 = var63 + "__STRUCTURE__.json";
            print2 = haxe.format.JsonPrinter.print(sheetStruct, null, null);
            _filesContent.set(var65, { content: print2, additionalData: "" });
            fileList.push("__STRUCTURE__.json");
            separators = new Array();
            if (sheet.separators != null && sheet.props != null && sheet.props.separatorTitles != null) {
                separatorsLength = sheet.separators.length;
                for (i in 0...separatorsLength) {
                    separators.push(new tool.mod.CDBManager.CDBSeparator(i, sheet.props.separatorTitles[i], sheet.separators[i]));
                }
            }
            separatorsCount = separators.length;
            if (separatorsCount > 0) {
                if (((a, b) -> Reflect.compare(a.lineIndex, b.lineIndex)) == null) {
                    var39 = null;
                } else {
                    var39 = (a, b) -> Reflect.compare(a.lineIndex, b.lineIndex);
                }
                separators.sort(var39);
            }
            sheet.props.separatorTitles = null;
            value = haxe.format.JsonPrinter.print(sheet.props, null, null);
            value = this.stringReplace(value, "\"separatorTitles\":null,", "");
            stringReplace2 = this.stringReplace(value, "\"separatorTitles\":null", "");
            value = stringReplace2;
            var89 = subDir + "/";
            var90 = var89 + "__PROPS__.json";
            var91 = cast {};
            var91.content = value;
            var91.additionalData = "";
            _filesContent.set(var90, var91);
            fileList.push("__PROPS__.json");
            lineIndex = 0;
            columnID = "";
            count = sheet.lines.length;
            maxDigitCount = this.digitCount(count);
            currentGroup = -1;
            for (line in (cast sheet.lines : Array<Dynamic>)) {
                while (separatorsCount > 0) {
                    if (currentGroup + 1 >= separatorsCount) {
                        break;
                    }
                    if (lineIndex >= separators[currentGroup + 1].lineIndex) {
                        currentGroup++;
                    } else {
                        break;
                    }
                }
                Reflect.setField(line, "__separator_group_ID", currentGroup);
                groupName = "";
                if (currentGroup >= 0 && currentGroup < separatorsCount) {
                    groupName = separators[currentGroup].name;
                }
                Reflect.setField(line, "__separator_group_Name", groupName);
                Reflect.setField(line, "__original_Index", lineIndex);
                fileName = null;
                if (columnID == "") {
                    i = 0;
                    while (i < lineids.length) {
                        if (fileName != null) {
                            break;
                        }
                        try {
                            var23 = Reflect.getProperty(line, lineids[i]);
                            if (var23 == null) {
                                var115 = null;
                            } else {
                                var115 = Std.string(var23);
                            }
                            fileName = var115;
                        } catch (var23:Dynamic) {
                        }
                        i++;
                    }
                } else {
                    try {
                        var23 = Reflect.getProperty(line, columnID);
                        if (var23 == null) {
                            var116 = null;
                        } else {
                            var116 = Std.string(var23);
                        }
                        fileName = var116;
                    } catch (var23:Dynamic) {
                    }
                }
                indexString = Std.string(lineIndex);
                if (fileName == null || fileName == "") {
                    fileName = indexString + "-UnnamedLine";
                }
                content = haxe.format.JsonPrinter.print(line, null, null);
                var123 = subDir + "/" + fileName;
                var125 = var123 + ".json";
                _filesContent.set(var125, { content: content, additionalData: groupName + ";" + Std.string(currentGroup) });
                var132 = fileName + ".json";
                fileList.push(var132);
                lineIndex++;
            }
            sheetIndex++;
        }
    }

    public function collapse(_filesContent: haxe.ds.StringMap<Dynamic>, _fileTree: haxe.ds.StringMap<Array<Dynamic>>): String {
        var fullFileName: String;
        var fullFileName1: String;
        var fileContent: { var additionalData: String; var content: String; };
        var oldSeparatorInfo: String;
        var whereIs: Int;
        var sepName: String;
        var sep: tool.mod.CDBManager.CDBSeparator;
        var content: String;
        var line: Dynamic;
        var groupID: Int;
        var name: String;
        var sep1: tool.mod.CDBManager.CDBSeparator;
        var findOccurence: ((String) -> Bool);
        var bFound: Array<Dynamic>;
        var bExistedInMaster: Bool;
        var removeDuplicates: ((tool.mod.CDBManager.CDBSeparator) -> Void);
        var sepID: Null<Int>;
        var bExistedInMaster1: Bool;
        var var52: ((Dynamic, Dynamic) -> Int);
        var i: Int;
        var get2: { var additionalData: String; var content: String; };
        var jsonObj: Dynamic;
        var indexS: Int;
        var getGroupIDForName: ((String) -> Int);
        var field2: Dynamic;
        var var189: String;
        var separatorListLength: Int;
        var field3: Dynamic;
        var originalIndex: Int;
        var var60: Dynamic;
        var var229: ((Dynamic, Dynamic) -> Int);
        var var243: ((Dynamic, Dynamic) -> Int);
        var var260: ((Dynamic, Dynamic) -> Int);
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
            var file: String = null;
            for (file_it in (cast _fileTree.get(dir1) : Array<String>)) {
                file = file_it;
                if (file.substr(file.length - 5, 5).toLowerCase() == ".json" && file != "__STRUCTURE__.json" && file != "__PROPS__.json") {
                    if (dir1 == "") {
                        fullFileName = "";
                    } else {
                        fullFileName = dir1 + "/";
                    }
                    fullFileName1 = fullFileName + file;
                    fileContent = _filesContent.get(fullFileName1);
                    oldSeparatorInfo = fileContent.additionalData;
                    if (oldSeparatorInfo != "") {
                        whereIs = oldSeparatorInfo.indexOf(";", null);
                        sepName = oldSeparatorInfo.substr(0, whereIs);
                        sep = new tool.mod.CDBManager.CDBSeparator(cast(Std.parseInt(oldSeparatorInfo.substr(whereIs + 1, oldSeparatorInfo.length - (whereIs + 1))), Int), sepName, 0);
                        oldSeparatorList.push(sep);
                        originalSeparatorList.push(sepName);
                    }
                }
            }
            var file: String = null;
            for (file_it in (cast _fileTree.get(dir1) : Array<String>)) {
                file = file_it;
                if (file.substr(file.length - 5, 5).toLowerCase() == ".json" && file != "__STRUCTURE__.json" && file != "__PROPS__.json") {
                    if (dir1 == "") {
                        fullFileName = "";
                    } else {
                        fullFileName = dir1 + "/";
                    }
                    fullFileName1 = fullFileName + file;
                    fileContent = _filesContent.get(fullFileName1);
                    content = fileContent.content;
                    line = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(content)).doParse());
                    groupID = cast(Reflect.field(line, "__separator_group_ID"), Int);
                    name = (cast Reflect.field(line, "__separator_group_Name") : String);
                    sep1 = new tool.mod.CDBManager.CDBSeparator(groupID, name, 0);
                    findOccurence = function(_name: String): Bool {
        for (separator in (cast separatorList : Array<tool.mod.CDBManager.CDBSeparator>)) {
            if (separator.name == _name) {
                return true;
            }
        }
        return false;
    };
                    if (groupID != -1 && !findOccurence(name)) {
                        bFound = [false];
                        bExistedInMaster = originalSeparatorList.indexOf(sep1.name, null) != -1;
                        removeDuplicates = (__lam0: tool.mod.CDBManager.CDBSeparator) -> __anon_36002(__ClosureCtx_17362.Ctx(separatorList, bFound), __lam0);
                        if (bExistedInMaster) {
                            removeDuplicates(sep1);
                            separatorList.push(sep1);
                        } else {
                            oldSeparatorInfo = fileContent.additionalData;
                            if (oldSeparatorInfo != "") {
                                whereIs = oldSeparatorInfo.indexOf(";", null);
                                sepName = oldSeparatorInfo.substr(0, whereIs);
                                sepID = Std.parseInt(oldSeparatorInfo.substr(whereIs + 1, oldSeparatorInfo.length - (whereIs + 1)));
                                if (sepID != -1 && !findOccurence(sepName)) {
                                    bExistedInMaster1 = originalSeparatorList.indexOf(sepName, null) != -1;
                                    if (bExistedInMaster1) {
                                        sep = new tool.mod.CDBManager.CDBSeparator(cast(sepID, Int), sepName, 0);
                                        removeDuplicates(sep);
                                        separatorList.push(sep);
                                    }
                                }
                            }
                        }
                    }
                }
            }
            if (((a, b) -> Reflect.compare(a.id, b.id)) == null) {
                var52 = null;
            } else {
                var52 = (a, b) -> Reflect.compare(a.id, b.id);
            }
            separatorList.sort(var52);
            i = 0;
            while (i < separatorList.length) {
                var var36: tool.mod.CDBManager.CDBSeparator = separatorList[i];
                var36.id = i;
                i++;
            }
            var sortedLines: Array<{ var index: Int; var sorter: haxe.Int64; }> = new Array();
            var lineObjs: Array<Dynamic> = new Array<Dynamic>();
            for (file in (cast _fileTree.get(dir1) : Array<String>)) {
                if (file.substr(file.length - 5, 5).toLowerCase() != ".json") {
                    continue;
                }
                if (dir1 == "") {
                    fullFileName = "";
                } else {
                    fullFileName = dir1 + "/";
                }
                fullFileName1 = fullFileName + file;
                get2 = _filesContent.get(fullFileName1);
                content = get2.content;
                jsonObj = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(content)).doParse());
                if (file == "__STRUCTURE__.json") {
                    Reflect.setField(sheet, "columns", (Reflect.field(jsonObj, "__columns") : Array<Dynamic>).copy());
                    indexS = cast(Reflect.field(jsonObj, "__table_index"), Int);
                    sortedSheets.push({ index: indexS, object: sheet });
                } else {
                    if (file == "__PROPS__.json") {
                        props = jsonObj;
                    } else {
                        line = jsonObj;
                        getGroupIDForName = (__lam0: String) -> __anon_36004(__ClosureCtx_7272.Ctx(separatorList, invalidatedGroupID), __lam0);
                        field2 = Reflect.field(jsonObj, "__separator_group_Name");
                        if (field2 == null) {
                            var189 = null;
                        } else {
                            var189 = Std.string(field2);
                        }
                        groupID = getGroupIDForName(var189);
                        if (groupID != invalidatedGroupID) {
                            jsonObj.group = groupID;
                            separatorListLength = separatorList.length;
                            for (i1 in 0...separatorListLength) {
                                if (groupID < separatorList[i1].id) {
                                    separatorList[i1].pushLine();
                                } else {
                                    if (separatorList[i1].id == groupID) {
                                        field3 = Reflect.field(line, "__separator_group_Name");
                                        if (field3 == null) {
                                            name = null;
                                        } else {
                                            name = Std.string(field3);
                                        }
                                        if (separatorList[i1].name != name) {
                                            separatorList[i1].pushLine();
                                        }
                                    }
                                }
                            }
                            originalIndex = cast(Reflect.field(line, "__original_Index"), Int);
                            var60 = haxe.Int64.make(groupID + 1, originalIndex);
                            sortedLines.push({ sorter: var60, index: lineObjs.length });
                            lineObjs.push(line);
                            Reflect.deleteField(line, "__separator_group_ID");
                            Reflect.deleteField(line, "__separator_group_Name");
                            Reflect.deleteField(line, "__original_Index");
                        }
                    }
                }
            }
            if (__anon_36005 == null) {
                var229 = null;
            } else {
                var229 = __anon_36005;
            }
            sortedLines.sort(var229);
            var sortedLinesLength: Int = sortedLines.length;
            for (i1 in 0...sortedLinesLength) {
                lines.push(lineObjs[sortedLines[i1].index]);
            }
            if (separatorList.length > 0) {
                if (props == null) {
                    props = {};
                }
                if (((a, b) -> Reflect.compare(a.lineIndex, b.lineIndex)) == null) {
                    var243 = null;
                } else {
                    var243 = (a, b) -> Reflect.compare(a.lineIndex, b.lineIndex);
                }
                separatorList.sort(var243);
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
        if (((a, b) -> Reflect.compare(a.index, b.index)) == null) {
            var260 = null;
        } else {
            var260 = (a, b) -> Reflect.compare(a.index, b.index);
        }
        sortedSheets.sort(var260);
        var sortedSheetsLength: Int = sortedSheets.length;
        for (i in 0...sortedSheetsLength) {
            sheets.push(sortedSheets[i].object);
        }
        Reflect.setField(root, "compress", false);
        Reflect.setField(root, "customTypes", []);
        var res: String = haxe.format.JsonPrinter.print(root, null, null);
        return res;
    }

    public function stringReplace(_reference: String, _oldString: String, _newString: String): String {
        var substring2: String;
        var var15: String;
        var var16: Null<Int>;
        if (_reference != "" && _oldString != "") {
            var whereIs: Int = _reference.indexOf(_oldString, null);
            if (whereIs == -1) {
                return _reference;
            }
            var oldStringLength: Int = _oldString.length;
            var start: Int = 0;
            var res: String = "";
            while (whereIs != -1) {
                substring2 = _reference.substring(start, whereIs);
                res = res + substring2;
                var15 = res + _newString;
                res = var15;
                start = whereIs;
                var16 = whereIs + oldStringLength;
                whereIs = _reference.indexOf(_oldString, var16);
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
            var var5: Int = cast(_value / 10.0, Int);
            _value = var5;
            if (_value <= 0) {
                break;
            }
            res++;
        }
        return res + 1;
    }

    public static function __anon_35997(filesContent: __ClosureCtx_22254, fileTree: String, _subDirName: hxd.fmt.pak.FileSystem.PakEntry): Bool {
        var key: String;
        if (fileTree == "") {
            key = "";
        } else {
            key = fileTree.substring(0, fileTree.length - 1);
        }
        if (!(switch (filesContent) { case __ClosureCtx_22254.Ctx(_, __param): __param; }).exists(key)) {
            (switch (filesContent) { case __ClosureCtx_22254.Ctx(_, __param): __param; }).set(key, ([] : Array<String>));
        }
        ((switch (filesContent) { case __ClosureCtx_22254.Ctx(_, __param): __param; }).get(key) : Array<Dynamic>).push(_subDirName.name);
        var var26: String = fileTree + _subDirName.name;
        (switch (filesContent) { case __ClosureCtx_22254.Ctx(__param, _): __param; }).set(var26, { content: _subDirName.getBytes().toString(), additionalData: "" });
        return true;
    }

    public static function __anon_36002(separatorList: __ClosureCtx_17362, bFound: tool.mod.CDBManager.CDBSeparator): Void {
        var length3: Int;
        var id2: Int;
        var var31: Int;
        var length4: Int;
        var separator: tool.mod.CDBManager.CDBSeparator;
        var var49: Bool;
        while (true) {
            var length2: Int = (switch (separatorList) { case __ClosureCtx_17362.Ctx(__param, _): __param; }).length;
            if (length2 != 0) {
                var i: Int = 0;
                while (true) {
                    length3 = (switch (separatorList) { case __ClosureCtx_17362.Ctx(__param, _): __param; }).length;
                    if (i >= length3) {
                        break;
                    }
                    id2 = (switch (separatorList) { case __ClosureCtx_17362.Ctx(__param, _): __param; })[i].id;
                    if (id2 == bFound.id) {
                        break;
                    }
                    i++;
                }
                var var19: Array<Dynamic> = (switch (separatorList) { case __ClosureCtx_17362.Ctx(_, __param): __param; });
                var var21: Bool = i < (switch (separatorList) { case __ClosureCtx_17362.Ctx(__param, _): __param; }).length;
                var19[0] = var21;
                var var28: Bool = (switch (separatorList) { case __ClosureCtx_17362.Ctx(_, __param): __param; })[0];
                if (var28) {
                    var31 = 0;
                    while (true) {
                        length4 = (switch (separatorList) { case __ClosureCtx_17362.Ctx(__param, _): __param; }).length;
                        if (var31 >= length4) {
                            break;
                        }
                        separator = (switch (separatorList) { case __ClosureCtx_17362.Ctx(__param, _): __param; })[var31];
                        var31++;
                        if (bFound.id < separator.id) {
                            separator.id += 1;
                        }
                    }
                    bFound.id += 1;
                }
            }
            var49 = (switch (separatorList) { case __ClosureCtx_17362.Ctx(_, __param): __param; })[0];
            if (var49 != true) {
                break;
            }
        }
    }

    public static function __anon_36004(separatorList: __ClosureCtx_7272, invalidatedGroupID: String): Int {
        var var9: tool.mod.CDBManager.CDBSeparator;
        var var19: tool.mod.CDBManager.CDBSeparator;
        var length2: Int = (switch (separatorList) { case __ClosureCtx_7272.Ctx(__param, _): __param; }).length;
        if (length2 == 0 || invalidatedGroupID == "") {
            return -1;
        }
        var i: Int = 0;
        while (true) {
            var length3: Int = (switch (separatorList) { case __ClosureCtx_7272.Ctx(__param, _): __param; }).length;
            if (i >= length3) {
                break;
            }
            var9 = (switch (separatorList) { case __ClosureCtx_7272.Ctx(__param, _): __param; })[i];
            if (var9.name == invalidatedGroupID) {
                break;
            }
            i++;
        }
        if (i < (switch (separatorList) { case __ClosureCtx_7272.Ctx(__param, _): __param; }).length) {
            var19 = (switch (separatorList) { case __ClosureCtx_7272.Ctx(__param, _): __param; })[i];
        } else {
            return (switch (separatorList) { case __ClosureCtx_7272.Ctx(_, __param): __param; });
        }
        return var19.id;
    }

    public static function __anon_36005(a: { var index: Int; var sorter: haxe.Int64; }, b: { var index: Int; var sorter: haxe.Int64; }): Int {
        if (a.sorter.high == b.sorter.high) {
            return Reflect.compare(a.sorter.low, b.sorter.low);
        }
        return Reflect.compare(a.sorter.high, b.sorter.high);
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
