// This file has been completely decompiled.
package tool;

import steam.Api;

class MusicManager {
    public static var defaultFolder: String;

    public static function get_defaultFolder(): String {
        return (cast Data.musicPack.byId.get("Default") : { var description: String; var dlc: String; var folderName: String; var id: String; var name: String; var tile: Rows.ItemRowIcon; }).folderName;
    }

    public static function isMusicFolderDlcUnlock(musicFolder: String): Bool {
        var packs = (cast (cast Data.musicPack.all) : Array<{ var description: String; var dlc: String; var folderName: String; var id: String; var name: String; var tile: Rows.ItemRowIcon; }>);
        var i = 0;
        while (i < packs.length) {
            var idx = i;
            i++;
            var pack = packs[idx];
            var flag: Bool;
            if (pack.folderName == musicFolder) {
                var packDlc: String;
                packDlc = pack.dlc;
                if (packDlc != null) {
                    var enumFromCdbId: tool.DLCId;
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(packDlc);
                    if (tool.DLC.installMaskCacheDirty) {
                        var installMask: Int;
                        installMask = 0;
                        var n: Int;
                        n = 1;
                        for (allEnum in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                                installMask = installMask | n;
                            }
                            n = n << 1;
                        }
                        tool.DLC.installMask = installMask;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            flag = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            flag = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            flag = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            flag = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            flag = tool.DLC.installMask & 16 != 0;
                        default:
                            flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            if (flag) {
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
        var result: Array<String> = ([] : Array<String>);
        for (item in (cast (cast (Data.musicPack.all)) : Array<{ var description: String; var dlc: String; var folderName: String; var id: String; var name: String; var tile: Rows.ItemRowIcon; }>)) {
            result.push(item.folderName);
        }
        return result;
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
