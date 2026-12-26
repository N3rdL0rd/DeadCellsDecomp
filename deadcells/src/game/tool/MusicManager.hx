// This file has been completely decompiled.
package tool;

import steam.Api;

class MusicManager {

    public static var defaultFolder: String;

    public static function get_defaultFolder(): String {
        return (cast Data.musicPack.byId.get("Default") : { var description: String; var dlc: String; var folderName: String; var id: String; var name: String; var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; }).folderName;
    }

    public static function isMusicFolderDlcUnlock(musicFolder: String): Bool {
        var packs = (cast (cast Data.musicPack.all) : Array<{ var description: String; var dlc: String; var folderName: String; var id: String; var name: String; var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; }>);
        var i = 0;
        while (i < packs.length) {
            var idx = i;
            i++;
            var pack = packs[idx];
            var var14: Bool;
            if (pack.folderName == musicFolder) {
                var packDlc: String;
                packDlc = pack.dlc;
                if (packDlc != null) {
                    var enumFromCdbId: tool.DLCId;
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(packDlc);
                    if (tool.DLC.installMaskCacheDirty) {
                        var var24: Int;
                        var24 = 0;
                        var var25: Int;
                        var25 = 1;
                        for (var20 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(var20))) {
                                var24 = var24 | var25;
                            }
                            var25 = var25 << 1;
                        }
                        tool.DLC.installMask = var24;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            var14 = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            var14 = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            var14 = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            var14 = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            var14 = tool.DLC.installMask & 16 != 0;
                        default:
                            var14 = false;
                    }
                } else {
                    var14 = true;
                }
            } else {
                var14 = false;
            }
            if (var14) {
                return true;
            }
        }
        return false;
    }

    public static function getMusicFolder(): String {
        if (Main.ME != null && Main.ME.options.musicFolder != null && tool.MusicManager.isMusicFolderDlcUnlock(Main.ME.options.musicFolder)) {
            return Main.ME.options.musicFolder;
        }
        return tool.MusicManager.get_defaultFolder();
    }

    public static function getAllMusicFolders(): Array<String> {
        var var0: Array<String> = ([] : Array<String>);
        for (var10 in (cast (cast (Data.musicPack.all)) : Array<{ var description: String; var dlc: String; var folderName: String; var id: String; var name: String; var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; }>)) {
            var0.push(var10.folderName);
        }
        return var0;
    }

    public static function getMusicFilePath(musicName: String, folder: String): String {
        if (folder == null) {
            folder = tool.MusicManager.getMusicFolder();
        }
        return 'music/$folder/$musicName.ogg';
    }

    public static function extractMusicName(musicFilePath: String): String {
        var split: Array<String> = musicFilePath.split("/");
        var name: String = split[split.length - 1];
        var i: Int = name.indexOf(".ogg", null);
        if (i != -1) {
            name = name.substring(0, i);
        }
        return name;
    }

    public static function refreshMusic(): Void {
        if (Audio.ME.currentMusicName == null) {
            return;
        }
        var curPos: Float = Audio.ME.music.position;
        Audio.ME.playMusic(tool.MusicManager.get(Audio.ME.currentMusicName, null), null);
        Audio.ME.music.set_position(curPos);
    }

    public static function isCurrentMusic(musicName: String): Bool {
        return musicName != null && Audio.ME != null && Audio.ME.currentMusicName != null && tool.MusicManager.extractMusicName(Audio.ME.currentMusicName) == tool.MusicManager.extractMusicName(musicName);
    }

    public static function get(musicName: String, folder: String): hxd.res.Sound {
        if (musicName == null) {
            return null;
        }
        musicName = tool.MusicManager.extractMusicName(musicName);
        var filePath: String = tool.MusicManager.getMusicFilePath(musicName, folder);
        if (hxd.Res.get_loader().exists(filePath)) {
            return hxd.Res.load(filePath).toSound();
        }
        return hxd.Res.load(tool.MusicManager.getMusicFilePath(musicName, tool.MusicManager.get_defaultFolder())).toSound();
    }

    public static function preload(musicName: String): Void {
        if (musicName == null) {
            return;
        }
        musicName = tool.MusicManager.extractMusicName(musicName);
        for (folder in tool.MusicManager.getAllMusicFolders()) {
            tool.MusicManager.get(musicName, folder).getData();
        }
    }

}
