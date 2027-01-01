// This file has been completely decompiled.
package tool.mod;

import tool.mod.CDBManager.CdbFileContent;

class DLCSecurityTools {
    public static function canOverride(_subDirName: String, _entry: hxd.fmt.pak.FileSystem.PakEntry, filesContent: haxe.ds.StringMap<Dynamic>): Bool {
        if (StringTools.startsWith(_subDirName.toLowerCase(), "dlc")) {
            return false;
        }
        var oldData: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser((cast filesContent.get(_subDirName + _entry.name) : CdbFileContent).content)).doParse());
        var newData: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(_entry.getBytes().toString())).doParse());
        if ((newData : Dynamic).dlc != (oldData : Dynamic).dlc) {
            return false;
        } else {
            return true;
        }
    }
}
