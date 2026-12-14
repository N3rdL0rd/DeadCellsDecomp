// This file has been completely decompiled.
package tool;

import steam.Api;
import steam.Cloud;

class File {
    public static var PATH: String = "save";
    public static var NUMBER_OF_BACKUP_ZIPS_TO_KEEP: Int = 10;
    public static var steamCloudStatus: Null<Bool> = null;

    public static function makeBackupZip(useCloud: Bool, reason: String): Void {
        var b: haxe.io.Bytes = cast null;
        var var11: Dynamic;
        var exists3: Bool = false;
        var pathToBackupZip2: String = null;
        var now: Date = Date.now();
        var zipEntry: ((String, haxe.io.Bytes) -> { var compressed: Bool; @:optional var crc32: Null<Int>; @:optional var data: haxe.io.Bytes; var dataSize: Int; @:optional var extraFields: haxe.ds.List<Dynamic>; @:optional var fileName: String; var fileSize: Int; @:optional var fileTime: Date; }) = (f, b) -> cast { fileName: f, fileSize: b.length, fileTime: now, compressed: false, dataSize: 0, data: b, crc32: haxe.crypto.Crc32.make(b) };
        var entries: haxe.ds.List<Dynamic> = new haxe.ds.List<Dynamic>();
        for (f in tool.File.listFiles()) {
            if (f != Options.FILE && f != Options.LEGACY_FILE) {
                b = null;
                try {
                    if (useCloud && Cloud.exists(f)) {
                        b = Cloud.read(f);
                    }
                    if (b == null && hxd.File.exists(tool.File.PATH + "/" + f)) {
                        b = hxd.File.getBytes(tool.File.PATH + "/" + f);
                    }
                } catch (var11:Dynamic) {
                }
                if (b != null && b.length != 0) {
                    entries.push(zipEntry(f, b));
                }
            }
        }
        if (entries.length == 0) {
            return;
        }
        var var60: String = 'DEAD CELLS SAVE BACKUP\r\nTo restore this backup, disable Steam Cloud, then extract the contents of the zip file to the "save" folder.\r\n\r\nGame update...: ${Main.GAME_VERSION}\r\nMade on........: ${DateTools.format(now, "%Y-%m-%d %H:%M:%S")}\r\nReason.........: $reason';
        var11 = useCloud;
        var var64: String = var60 + "\r\nSteam Cloud....: " + Std.string(var11);
        var message: String = var64 + "\r\n";
        entries.push(zipEntry("README.TXT", haxe.io.Bytes.ofString(message, null)));
        try {
            var exists2: Bool = sys.FileSystem.exists(tool.File.PATH);
            if (!exists2) {
                sys.FileSystem.createDirectory(tool.File.PATH);
            }
            var i: Int = 1;
            var outPath: String = tool.File.pathToBackupZip(now, i);
            while (true) {
                exists3 = hxd.File.exists(outPath);
                if (!exists3) {
                    break;
                }
                i++;
                pathToBackupZip2 = tool.File.pathToBackupZip(now, i);
                outPath = pathToBackupZip2;
                if (i > 1000) {
                    return;
                }
            }
            var output: sys.io.FileOutput = sys.io.File.write(outPath);
            var writer: haxe.zip.Writer = new haxe.zip.Writer(output);
            writer.write(cast entries);
            output.close();
        } catch (var11:Dynamic) {
        }
    }

    public static function dailyBackup(): Void {
        var todaysFirstBackup: String = tool.File.pathToBackupZip(Date.now(), 1);
        if (hxd.File.exists(todaysFirstBackup)) {
            return;
        }
        tool.File.makeBackupZip(Cloud.isEnabledForApp(), "Daily backup");
    }

    public static function purgeOldBackups(): Void {
        var var19: ((Dynamic, Dynamic) -> Int);
        var var8: String = null;
        if (!sys.FileSystem.exists(tool.File.PATH)) {
            return;
        }
        var today: String = DateTools.format(Date.now(), "%Y-%m-%d");
        var regex: EReg = new EReg("backup-([0-9]+-[0-9]+-[0-9]+)-[0-9]+.zip", "");
        var backupFiles: Array<String> = ([] : Array<String>);
        for (var26 in sys.FileSystem.readDirectory(tool.File.PATH)) {
            if (regex.match(var26) && regex.matched(1) < today) {
                backupFiles.push(var26);
            }
        }
        if (((a, b) -> (a < b ? -1 : 1)) == null) {
            var19 = null;
        } else {
            var19 = (__anon_6724).bind((a, b) -> (a < b ? -1 : 1), _, _);
        }
        backupFiles.sort(var19);
        if (tool.File.NUMBER_OF_BACKUP_ZIPS_TO_KEEP >= backupFiles.length) {
            return;
        }
        var nukeFiles: Array<String> = backupFiles.slice(0, backupFiles.length - tool.File.NUMBER_OF_BACKUP_ZIPS_TO_KEEP);
        for (f in nukeFiles) {
            try {
                var8 = tool.File.PATH;
                var8 = tool.File.PATH + "/";
                var8 = var8 + f;
                hxd.File.delete(var8);
                continue;
            } catch (var4:Dynamic) {
            }
        }
    }

    public static function pathToBackupZip(date: Date, id: Int): String {
        var timestamp: String = DateTools.format(Date.now(), "%Y-%m-%d");
        return '${tool.File.PATH}/backup-$timestamp-$id.zip';
    }

    public static function transferCloudToLocal(): Bool {
        var f: String = null;
        var p: String = null;
        tool.File.makeBackupZip(false, "Backup of local saves before downloading cloud saves");
        try {
            var exists2: Bool = sys.FileSystem.exists(tool.File.PATH);
            if (!exists2) {
                sys.FileSystem.createDirectory(tool.File.PATH);
            }
            var var5: Int = 0;
            var listFiles2: Array<String> = tool.File.listFiles();
            while (true) {
                if (var5 >= listFiles2.length) {
                    break;
                }
                f = listFiles2[var5];
                var5++;
                p = tool.File.PATH + "/" + f;
                if (Cloud.exists(f)) {
                    hxd.File.saveBytes(p, Cloud.read(f));
                    continue;
                }
            }
            return true;
        } catch (var3:Dynamic) {
            return false;
        }
    }

    public static function transferLocalToCloud(): Bool {
        var f: String = null;
        var p: String = null;
        tool.File.makeBackupZip(true, "Backup of cloud saves before uploading local saves to cloud");
        try {
            var var4: Int = 0;
            var listFiles2: Array<String> = tool.File.listFiles();
            while (true) {
                if (var4 >= listFiles2.length) {
                    break;
                }
                f = listFiles2[var4];
                var4++;
                p = tool.File.PATH + "/" + f;
                if (hxd.File.exists(p)) {
                    Cloud.write(f, hxd.File.getBytes(p));
                    continue;
                }
            }
            return true;
        } catch (var3:Dynamic) {
            return false;
        }
    }

    public static function listFiles(): Array<String> {
        var a: Array<String> = [Options.FILE, Options.LEGACY_FILE];
        var var15: Int = 0;
        while (var15 < tool.Save.NUM_SLOTS) {
            var i: Int = var15;
            var15++;
            a.push(tool.Save.fileName(i));
        }
        return a;
    }

    public static function canTransfer(): Bool {
        if (Cloud.isEnabledForApp()) {
            return hxd.File.exists('${tool.File.PATH}/${Options.FILE}');
        }
        return Cloud.exists(Options.FILE);
    }

    public static function getSteamCloudStatus(): Null<Bool> {
        if (tool.File.steamCloudStatus == null) {
            var f: String = tool.File.PATH + "/steam_cloud.dat";
            if (hxd.File.exists(f)) {
                tool.File.steamCloudStatus = sys.io.File.getContent(f) == "1";
            }
        }
        return tool.File.steamCloudStatus;
    }

    public static function saveSteamCloudStatus(): Void {
        if (!Api.isUserLoggedIn()) {
            return;
        }
        var v: Bool = Cloud.isEnabledForApp();
        if (tool.File.steamCloudStatus == v) {
            return;
        }
        tool.File.steamCloudStatus = v;
        if (!sys.FileSystem.exists(tool.File.PATH)) {
            sys.FileSystem.createDirectory(tool.File.PATH);
        }
        sys.io.File.saveContent(tool.File.PATH + "/steam_cloud.dat", (cast(tool.File.steamCloudStatus, Bool) ? "1" : "0"));
    }

    public static function delete(file: String): Void {
        if (Cloud.isEnabled()) {
            Cloud.delete(file);
        }
        try {
            hxd.File.delete(tool.File.PATH + "/" + file);
        } catch (var4:Dynamic) {
        }
    }

    public static function getBytes(file: String): haxe.io.Bytes {
        if (Api.isUserLoggedIn() && Cloud.isEnabled() || cast(tool.File.getSteamCloudStatus(), Bool)) {
            var b: haxe.io.Bytes = Cloud.read(file);
            if (b != null) {
                return b;
            }
        }
        try {
            return hxd.File.getBytes(tool.File.PATH + "/" + file);
        } catch (var6:Dynamic) {
            tool.TraceUtils.logWithException(var6, "Could not read save file.", cast { fileName: "src/tool/File.hx", lineNumber: 91, className: "tool.File", methodName: "getBytes" });
            return null;
        }
    }

    public static function saveBytes(file: String, b: haxe.io.Bytes): Void {
        if (file != Options.FILE && file != Options.LEGACY_FILE) {
            tool.File.saveSteamCloudStatus();
        }
        if ((Api.isUserLoggedIn() && Cloud.isEnabled() || cast(tool.File.getSteamCloudStatus(), Bool)) && Cloud.write(file, b)) {
            return;
        }
        if (!sys.FileSystem.exists(tool.File.PATH)) {
            sys.FileSystem.createDirectory(tool.File.PATH);
        }
        hxd.File.saveBytes(tool.File.PATH + "/" + file, b);
    }

    public static function exists(file: String): Bool {
        if (Cloud.isEnabled() && Cloud.exists(file)) {
            return true;
        }
        return hxd.File.exists(tool.File.PATH + "/" + file);
    }

    public static function __anon_6724(var0: ((String, String) -> Int), var1: Dynamic, var2: Dynamic): Int {
        var var3: String;
        var var4: String;
        if (var1 == null) {
            var3 = null;
        } else {
            var3 = Std.string(var1);
        }
        if (var2 == null) {
            var4 = null;
        } else {
            var4 = Std.string(var2);
        }
        return var0(var3, var4);
    }
}
