// This file has been completely decompiled.
package tool;

import libs.GitVersion;
import steam.Api;

class Save {

    public static var HSIGN: Int = 298757598;

    public static var MIN_BUILD_DATE_COMPAT: String = "2017-04-02";

    public static var GAMEDATA_MIN_BUILD_DATE_COMPAT: String = "2017-10-15";

    public static var DEBUG_MAGIC_BUILD_DATE: String = "2017-99-00";

    public static var NUM_SLOTS: Int = 7;

    public static var CURRENT_FORMAT: Int = 1;

    public static var HAS_SLOT_WITH_HOMUNCULUS: Null<Bool> = null;

    public static function isDataChunk(flag: tool.SaveContent): Bool {
        switch (flag) {
            case S_User, S_Game, S_UserAndGameData, S_Date, S_VersionNumber, S_DLCMask:
                return true;
            case S_Experimental, S_UsesMods, S_HaveLore:
                return false;
            default:
                return false;
        }
    }

    public static function fileName(slot: Null<Int>): String {
        if (slot == null) {
            var var1: Null<Int>;
            if (Main.ME.options == null) {
                var1 = 0;
            } else {
                var1 = Main.ME.options.curSlot;
            }
            slot = var1;
        }
        if (slot == null) {
            slot = 0;
        }
        var var7: String;
        if (slot == null) {
            var7 = null;
        } else {
            var7 = Std.string(slot);
        }
        return "user_" + var7 + ".dat";
    }

    public static function copy(slotFrom: Int, slotTo: Int): Void {
        var bytes: haxe.io.Bytes = tool.File.getBytes(tool.Save.fileName(slotFrom));
        if (bytes != null) {
            tool.File.saveBytes(tool.Save.fileName(slotTo), bytes);
        }
    }

    public static function save(u: User, onlyGameData: Bool): Void {
        tool.File.saveBytes(tool.Save.fileName(null), tool.Save.genSave(u, onlyGameData));
    }

    public static function tryLoad(): User {
        hxbit.Serializer.resetCounters();
        var bytes: haxe.io.Bytes = tool.File.getBytes(tool.Save.fileName(null));
        if (bytes == null) {
            return null;
        }
        var s: User = tool.Save.readSave(bytes);
        if (s == null) {
            return null;
        }
        if (s.mainGameData != null) {
            var lvlKind: String = s.mainGameData.mainLevel;
            var dlc: { var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var lockByDefault: Bool; var pressHidden: Bool; };
            var lvl: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.byId.get(lvlKind);
            if (lvl == null) {
                s.endMainGame();
                s.onReload();
            } else {
                dlc = (lvl : Data.Level).dlc;
                var var68: Bool;
                if (dlc != null) {
                    var enumFromCdbId: tool.DLCId;
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(dlc.id);
                    var var15: Bool;
                    var15 = tool.DLC.installMaskCacheDirty;
                    if (var15) {
                        var var17: Int;
                        var17 = 0;
                        var var18: Int;
                        var18 = 1;
                        for (var25 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(var25))) {
                                var17 = var17 | var18;
                            }
                            var18 = var18 << 1;
                        }
                        tool.DLC.installMask = var17;
                        var15 = false;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            var15 = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            var15 = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            var15 = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            var15 = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            var15 = tool.DLC.installMask & 16 != 0;
                    }
                    var68 = !var15;
                } else {
                    var68 = false;
                }
                if (var68) {
                    s.endMainGame();
                    s.onReload();
                }
            }
        }
        return s;
    }

    public static function canUseSave(bytes: haxe.io.Bytes, header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }): Bool {
        if (bytes == null) {
            return true;
        }
        if (header == null) {
            return false;
        }
        if (header.buildDate > GitVersion.BUILD_DATE) {
            return false;
        }
        if (header.flags & 16 != 0) {
            return false;
        } else {
            return true;
        }
    }

    public static function canUseCurrent(): Bool {
        if (!tool.File.exists(tool.Save.fileName(null))) {
            return true;
        }
        var bytes: haxe.io.Bytes = tool.File.getBytes(tool.Save.fileName(null));
        var h: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; };
        if (bytes == null) {
            h = null;
        } else {
            h = tool.Save.readHeader(bytes);
        }
        return tool.Save.canUseSave(bytes, h);
    }

    public static function gameExists(): Bool {
        if (!tool.File.exists(tool.Save.fileName(null))) {
            return false;
        }
        var bytes: haxe.io.Bytes = tool.File.getBytes(tool.Save.fileName(null));
        if (bytes != null) {
            var h: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; } = tool.Save.readHeader(bytes);
            if (h != null) {
                if (h.flags & 2 != 0 && tool.Save.shouldLoadGame(h)) {
                    return true;
                }
                return h.flags & 4 != 0 && tool.Save.shouldLoadGameData(h);
            }
            return false;
        }
        return false;
    }

    public static function getSavedBuildDate(): String {
        if (!tool.File.exists(tool.Save.fileName(null))) {
            return null;
        }
        var bytes: haxe.io.Bytes = tool.File.getBytes(tool.Save.fileName(null));
        if (bytes != null) {
            var h: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; } = tool.Save.readHeader(bytes);
            if (h != null) {
                return h.buildDate;
            }
            return null;
        }
        return null;
    }

    public static function hasHomunculus(): Null<Bool> {
        if (tool.Save.HAS_SLOT_WITH_HOMUNCULUS == null) {
            tool.Save.HAS_SLOT_WITH_HOMUNCULUS = false;
            var slots: Array<{ @:optional var dlcMask: Null<Int>; var exists: Bool; @:optional var header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }; var index: Int; @:optional var lastChange: Date; var loadError: Bool; var usable: Bool; @:optional var user: User; @:optional var versionNumber: Null<Float>; }> = tool.Save.listSlots(true);
            for (s in slots) {
                if (s != null && s.user != null && s.user.itemMeta != null && s.user.itemMeta.hasPermanentItem("HomKey")) {
                    tool.Save.HAS_SLOT_WITH_HOMUNCULUS = true;
                    break;
                }
            }
        }
        return tool.Save.HAS_SLOT_WITH_HOMUNCULUS;
    }

    public static function listSlots(includeUser: Bool = false): Array<{ @:optional var dlcMask: Null<Int>; var exists: Bool; @:optional var header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }; var index: Int; @:optional var lastChange: Date; var loadError: Bool; var usable: Bool; @:optional var user: User; @:optional var versionNumber: Null<Float>; }> {
        var chunkPos: Int = 0;
        var timestamp: Float = 0.0;
        var s: hxbit.Serializer = cast null;
        var var34: Dynamic = null;
        var var25: Dynamic = null;
        var var71: Int = 0;
        var slots: Array<{ @:optional var dlcMask: Null<Int>; var exists: Bool; @:optional var header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }; var index: Int; @:optional var lastChange: Date; var loadError: Bool; var usable: Bool; @:optional var user: User; @:optional var versionNumber: Null<Float>; }> = ([] : Array<{ @:optional var dlcMask: Null<Int>; var exists: Bool; @:optional var header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }; var index: Int; @:optional var lastChange: Date; var loadError: Bool; var usable: Bool; @:optional var user: User; @:optional var versionNumber: Null<Float>; }>);
        var startIndex: Int = 0;
        var var7: Int = startIndex;
        while (var7 < tool.Save.NUM_SLOTS) {
            var i: Int = var7;
            var7++;
            var var13: Null<Int>;
            if (i < 0) {
                var13 = null;
            } else {
                var13 = i;
            }
            var f: String = tool.Save.fileName(var13);
            var exists2: Bool = tool.File.exists(f);
            var bytes: haxe.io.Bytes;
            if (exists2) {
                bytes = tool.File.getBytes(f);
            } else {
                bytes = null;
            }
            var h: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; };
            if (bytes == null) {
                h = null;
            } else {
                h = tool.Save.readHeader(bytes);
            }
            var var19: { @:optional var dlcMask: Null<Int>; var exists: Bool; @:optional var header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }; var index: Int; @:optional var lastChange: Date; var loadError: Bool; var usable: Bool; @:optional var user: User; @:optional var versionNumber: Null<Float>; } = { index: i, exists: bytes != null, usable: tool.Save.canUseSave(bytes, h), header: h, lastChange: null, versionNumber: null, dlcMask: null, user: null, loadError: false };
            slots.push(var19);
            try {
                if (h == null) {
                    continue;
                }
                var data: haxe.io.Bytes = haxe.zip.Uncompress.run(bytes.sub(h.hsize, bytes.length - h.hsize), null);
                if (h.flags & 8 != 0) {
                    chunkPos = tool.Save.getPosition(data, h, tool.SaveContent.S_Date);
                    timestamp = data.getDouble(chunkPos);
                    var19.lastChange = Date.fromTime(timestamp * 1000.0);
                }
                if (h.flags & 128 != 0) {
                    chunkPos = tool.Save.getPosition(data, h, tool.SaveContent.S_VersionNumber);
                    var19.versionNumber = data.getFloat(chunkPos);
                }
                if (var19.versionNumber == null) {
                    var19.versionNumber = tool.Save.guessVersionNumber(h);
                }
                if (h.flags & 256 != 0) {
                    chunkPos = tool.Save.getPosition(data, h, tool.SaveContent.S_DLCMask);
                    var19.dlcMask = data.getInt32(chunkPos);
                }
                if (includeUser && h.flags & 1 != 0 && tool.Save.shouldLoadUser(h)) {
                    s = new hxbit.Serializer();
                    s.refs = new haxe.ds.IntMap<Dynamic>();
                    s.beginLoad(data, tool.Save.getPosition(data, h, tool.SaveContent.S_User));
                    var34 = User;
                    var25 = (User : Dynamic).__clid;
                    var71 = cast(var25, Int);
                    var25 = s.getRef(User, var71);
                    var19.user = var25;
                    if (var19.user != null) {
                        var19.user.onReload();
                    }
                    s.endLoad();
                }
                continue;
            } catch (var25:Dynamic) {
                slots[i].loadError = true;
                continue;
            }
        }
        return slots;
    }

    public static function delete(slot: Null<Int>): Void {
        tool.File.delete(tool.Save.fileName(slot));
    }

    public static function syncGameData(user: User, data: tool.GameData, game: pr.Game): Void {
        var s: hxbit.Serializer = new hxbit.Serializer();
        s.beginSave();
        s.addKnownRef(user);
        s.addKnownRef(data);
        var b: haxe.io.Bytes = s.endSave();
        s = new hxbit.Serializer();
        s.beginLoad(b, 0);
        var u2: User = (cast s.getRef(User, cast((User : Dynamic).__clid, Int)) : User);
        user.mainGameData = (cast s.getRef(tool.GameData, cast((tool.GameData : Dynamic).__clid, Int)) : tool.GameData);
        user.mainGameData.sUser = u2;
        hxbit.Serializer.resetCounters();
        s = new hxbit.Serializer();
        s.set_remapIds(true);
        s.beginSave();
        s.addKnownRef(user);
        s.addKnownRef(game);
        s.addKnownRef(user.mainGameData);
        s.addKnownRef(user.mainGameData.sUser);
        user.prepareSave();
        tool.Save.save(user, true);
    }

    public static function genSave(user: User, onlyGameData: Bool): haxe.io.Bytes {
        if (user != null && user.itemMeta != null && user.itemMeta.hasPermanentItem("HomKey")) {
            tool.Save.HAS_SLOT_WITH_HOMUNCULUS = true;
        }
        var chunks: haxe.ds.EnumValueMap<Dynamic,haxe.io.Bytes> = new haxe.ds.EnumValueMap<Dynamic,haxe.io.Bytes>();
        var s: hxbit.Serializer = new hxbit.Serializer();
        s.beginSave();
        s.addKnownRef(user);
        var endSave2: haxe.io.Bytes = s.endSave();
        chunks.set(tool.SaveContent.S_User, endSave2);
        var s1: hxbit.Serializer;
        if (user.mainGame != null && !onlyGameData) {
            s1 = new hxbit.Serializer();
            s1.beginSave();
            s1.addKnownRef(user.mainGame);
            var endSave3: haxe.io.Bytes = s1.endSave();
            chunks.set(tool.SaveContent.S_Game, endSave3);
        }
        if (user.mainGameData != null) {
            s1 = new hxbit.Serializer();
            s1.beginSave();
            if (user.mainGameData.sUser != null) {
                s1.addKnownRef(user.mainGameData.sUser);
            } else {
                s1.addKnownRef(user);
            }
            s1.addKnownRef(user.mainGameData);
            var endSave4: haxe.io.Bytes = s1.endSave();
            chunks.set(tool.SaveContent.S_UserAndGameData, endSave4);
        }
        var bdate: haxe.io.BytesBuffer = new haxe.io.BytesBuffer();
        var var60: Float = Date.now().getTime() / 1000.0;
        if ((@:privateAccess bdate.size) < (@:privateAccess bdate.pos) + 8) {
            (@:privateAccess bdate.__expand(0));
        }
        if ((@:privateAccess bdate.pos) & 7 == 0) {
            (@:privateAccess bdate.b).setF64((@:privateAccess bdate.pos), var60);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF64(0, var60);
            ((@:privateAccess bdate.b)).blit((@:privateAccess bdate.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 8);
        }
        @:privateAccess bdate.pos += 8;
        var bytes: haxe.io.Bytes = bdate.getBytes();
        chunks.set(tool.SaveContent.S_Date, bytes);
        var bVN: haxe.io.BytesBuffer = new haxe.io.BytesBuffer();
        var var81: Float = Main.GAME_VERSION;
        if ((@:privateAccess bVN.size) < (@:privateAccess bVN.pos) + 4) {
            (@:privateAccess bVN.__expand(0));
        }
        if ((@:privateAccess bVN.pos) & 3 == 0) {
            (@:privateAccess bVN.b).setF32((@:privateAccess bVN.pos), var81);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, var81);
            ((@:privateAccess bVN.b)).blit((@:privateAccess bVN.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess bVN.pos += 4;
        var bytes2: haxe.io.Bytes = bVN.getBytes();
        chunks.set(tool.SaveContent.S_VersionNumber, bytes2);
        var bDLCMask: haxe.io.BytesBuffer = new haxe.io.BytesBuffer();
        if (tool.DLC.installMaskCacheDirty) {
            var var109: Int = 0;
            var var110: Int = 1;
            for (var35 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var35))) {
                    var109 = var109 | var110;
                }
                var110 = var110 << 1;
            }
            tool.DLC.installMask = var109;
            tool.DLC.installMaskCacheDirty = false;
        }
        var dLCInstallMask: Int = tool.DLC.installMask;
        if ((@:privateAccess bDLCMask.size) < (@:privateAccess bDLCMask.pos) + 4) {
            (@:privateAccess bDLCMask.__expand(0));
        }
        (@:privateAccess bDLCMask.b).setI32((@:privateAccess bDLCMask.pos), dLCInstallMask);
        @:privateAccess bDLCMask.pos += 4;
        var bytes3: haxe.io.Bytes = bDLCMask.getBytes();
        chunks.set(tool.SaveContent.S_DLCMask, bytes3);
        var flags: Int = 0 | 64;
        if (user != null && user.activeMods != null && user.activeMods.length > 0) {
            flags = flags | 32;
        }
        var payload: haxe.io.BytesBuffer = new haxe.io.BytesBuffer();
        for (chunkID in Type.allEnums(tool.SaveContent)) {
            if (!chunks.exists(chunkID)) {
                continue;
            }
            var var152: Int;
            var152 = flags | 1 << Type.enumIndex(chunkID);
            flags = var152;
            if (!tool.Save.isDataChunk(chunkID)) {
                throw "not a data chunk: " + Std.string(chunkID);
            }
            var length2: Int;
            length2 = (chunks.get(chunkID) : haxe.io.Bytes).length;
            if ((@:privateAccess payload.size) < (@:privateAccess payload.pos) + 4) {
                (@:privateAccess payload.__expand(0));
            }
            (@:privateAccess payload.b).setI32((@:privateAccess payload.pos), length2);
            @:privateAccess payload.pos += 4;
            var get2: haxe.io.Bytes;
            get2 = chunks.get(chunkID);
            (@:privateAccess payload.__add((@:privateAccess get2.b), 0, get2.length));
        }
        var header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; } = { version: GitVersion.HASH, buildDate: GitVersion.BUILD_DATE, flags: flags, hsize: 0 };
        return tool.Save.packData(payload.getBytes(), header);
    }

    public static function packData(data: haxe.io.Bytes, header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }): haxe.io.Bytes {
        var var3: Int = 9;
        var dataz: haxe.io.Bytes = haxe.zip.Compress.run(data, var3);
        var b: haxe.io.BytesBuffer = new haxe.io.BytesBuffer();
        var3 = tool.Save.HSIGN;
        if ((@:privateAccess b.size) < (@:privateAccess b.pos) + 4) {
            (@:privateAccess b.__expand(0));
        }
        (@:privateAccess b.b).setI32((@:privateAccess b.pos), var3);
        @:privateAccess b.pos += 4;
        var3 = tool.Save.CURRENT_FORMAT;
        if ((@:privateAccess b.pos) == (@:privateAccess b.size)) {
            (@:privateAccess b.__expand(0));
        }
        var bB: hl.Bytes = (@:privateAccess b.b);
        var bPos: Int = (@:privateAccess b.pos);
        @:privateAccess b.pos = bPos + 1;
        bB[bPos] = var3;
        var3 = 20;
        var alloc2: haxe.io.Bytes = haxe.io.Bytes.alloc(var3);
        var b2: hl.Bytes = (@:privateAccess alloc2.b);
        var3 = 0;
        (@:privateAccess b.__add(b2, var3, alloc2.length));
        var bc: haxe.crypto.BaseCode = new haxe.crypto.BaseCode(haxe.io.Bytes.ofString("0123456789abcdef", null));
        var version: haxe.io.Bytes = bc.decodeBytes(haxe.io.Bytes.ofString(header.version, null));
        var versionB: hl.Bytes = (@:privateAccess version.b);
        var3 = 0;
        (@:privateAccess b.__add(versionB, var3, version.length));
        var headerBuildDate: String = header.buildDate;
        var3 = 0;
        if (haxe.io.Encoding.RawNative == null) {
            (@:privateAccess b.__add((@:privateAccess headerBuildDate.bytes), 0, headerBuildDate.length << 1));
        } else {
            var bytes2: hl.Bytes = (@:privateAccess headerBuildDate.bytes);
            var var17: hl.Ref<Int> = new hl.Ref(var3);
            (@:privateAccess b.__add(bytes2.utf16ToUtf8(0, var17), 0, var3));
        }
        var headerFlags: Int = header.flags;
        if ((@:privateAccess b.size) < (@:privateAccess b.pos) + 4) {
            (@:privateAccess b.__expand(0));
        }
        (@:privateAccess b.b).setI32((@:privateAccess b.pos), headerFlags);
        @:privateAccess b.pos += 4;
        (@:privateAccess b.__add((@:privateAccess dataz.b), 0, dataz.length));
        var bytes: haxe.io.Bytes = b.getBytes();
        bytes.blit(5, haxe.crypto.Sha1.make(bytes), 0, 20);
        return bytes;
    }

    public static function shouldLoadUser(header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }): Bool {
        return header.buildDate >= tool.Save.MIN_BUILD_DATE_COMPAT && header.buildDate <= GitVersion.BUILD_DATE;
    }

    public static function shouldLoadGame(header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }): Bool {
        if (tool.Save.dbgNeverLoad()) {
            return false;
        }
        return header.version == GitVersion.HASH || tool.Save.dbgForceLoad();
    }

    public static function shouldLoadGameData(header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }): Bool {
        if (header.buildDate >= tool.Save.GAMEDATA_MIN_BUILD_DATE_COMPAT && GitVersion.BUILD_DATE >= header.buildDate) {
            return header.flags & 32 == 0 || header.version == GitVersion.HASH;
        }
        return false;
    }

    public static function dbgNeverLoad(): Bool {
        if (Main.ME != null && Main.ME.options != null && Main.ME.options.debug != null) {
            return cast(Main.ME.options.debug.neverLoadGame, Bool);
        }
        return false;
    }

    public static function dbgForceLoad(): Bool {
        if (Main.ME != null && Main.ME.options != null && Main.ME.options.debug != null) {
            return cast(Main.ME.options.debug.forceLoad, Bool);
        }
        return false;
    }

    public static function readHeader(bytes: haxe.io.Bytes): { var buildDate: String; var flags: Int; var hsize: Int; var version: String; } {
        var p: Int = 0;
        if (bytes.getInt32(p) != tool.Save.HSIGN) {
            return null;
        }
        p += 4;
        var format_: Int = bytes.get(p);
        p++;
        if (format_ != tool.Save.CURRENT_FORMAT) {
            return null;
        }
        var sha1: haxe.io.Bytes = bytes.sub(p, 20);
        p += 20;
        bytes.blit(5, haxe.io.Bytes.alloc(20), 0, 20);
        if (haxe.crypto.Sha1.make(bytes).compare(sha1) != 0) {
            return null;
        }
        bytes.blit(5, sha1, 0, 20);
        var bhash: haxe.io.Bytes = bytes.sub(p, 20);
        p += 20;
        var bc: haxe.crypto.BaseCode = new haxe.crypto.BaseCode(haxe.io.Bytes.ofString("0123456789abcdef", null));
        var version: String = bc.encodeBytes(bhash).toString();
        var buildDate: String = bytes.sub(p, 10).toString();
        p += 10;
        var flags: Int = bytes.getInt32(p);
        p += 4;
        return { flags: flags, version: version, buildDate: buildDate, hsize: p };
    }

    public static function getPosition(bytes: haxe.io.Bytes, header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }, part: tool.SaveContent): Int {
        var pos: Int = 0;
        var var5: Int = Type.enumIndex(part);
        for (i in 0...var5) {
            var p: tool.SaveContent;
            p = Type.createEnumIndex(tool.SaveContent, i, null);
            if (!tool.Save.isDataChunk(p) || header.flags & 1 << Type.enumIndex(p) == 0) {
                continue;
            }
            var int32: Int;
            int32 = bytes.getInt32(pos);
            pos += 4 + int32;
        }
        return pos + 4;
    }

    public static function readSave(bytes: haxe.io.Bytes): User {
        var s: hxbit.Serializer = cast null;
        var u2: User;
        var ref3: tool.GameData;
        var var102: Dynamic = null;
        var var5: Dynamic = null;
        var var103: Int = 0;
        var var108: Dynamic = null;
        var var109: Int = 0;
        var header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; } = tool.Save.readHeader(bytes);
        if (header == null) {
            return null;
        }
        if (!tool.Save.canUseSave(bytes, header)) {
            return null;
        }
        var data: haxe.io.Bytes = haxe.zip.Uncompress.run(bytes.sub(header.hsize, bytes.length - header.hsize), null);
        if (!tool.Save.shouldLoadUser(header)) {
            return null;
        }
        var user: Array<User> = [null];
        var readUser: (Void -> Void) = () -> {
        var s: hxbit.Serializer = new hxbit.Serializer();
        s.refs = new haxe.ds.IntMap<Dynamic>();
        var position: Int = tool.Save.getPosition(data, header, tool.SaveContent.S_User);
        s.beginLoad(data, position);
        var ref: User = (cast s.getRef(User, cast((User : Dynamic).__clid, Int)) : User);
        var var14: Array<User> = user;
        var14[0] = ref;
        s.endLoad();
        return;
    };
        if (header.flags & 2 != 0 && tool.Save.shouldLoadGame(header)) {
            readUser();
            s = new hxbit.Serializer();
            s.refs = new haxe.ds.IntMap<Dynamic>();
            s.beginLoad(data, tool.Save.getPosition(data, header, tool.SaveContent.S_Game));
            var ref2: pr.Game = (cast s.getRef(pr.Game, cast((pr.Game : Dynamic).__clid, Int)) : pr.Game);
            user[0].mainGame = ref2;
            s.endLoad();
            if (user[0].mainGame != null) {
                user[0].mainGame.user = user[0];
            }
            if (header.flags & 4 != 0 && tool.Save.shouldLoadGameData(header)) {
                s = new hxbit.Serializer();
                s.refs = new haxe.ds.IntMap<Dynamic>();
                s.beginLoad(data, tool.Save.getPosition(data, header, tool.SaveContent.S_UserAndGameData));
                u2 = (cast s.getRef(User, cast((User : Dynamic).__clid, Int)) : User);
                ref3 = (cast s.getRef(tool.GameData, cast((tool.GameData : Dynamic).__clid, Int)) : tool.GameData);
                user[0].mainGameData = ref3;
                user[0].mainGameData.sUser = u2;
                s.endLoad();
            }
            user[0].onReload();
            return user[0];
        }
        if (header.flags & 4 != 0 && tool.Save.shouldLoadGameData(header)) {
            try {
                s = new hxbit.Serializer();
                s.refs = new haxe.ds.IntMap<Dynamic>();
                s.beginLoad(data, tool.Save.getPosition(data, header, tool.SaveContent.S_UserAndGameData));
                var102 = User;
                var5 = (User : Dynamic).__clid;
                var103 = cast(var5, Int);
                var5 = s.getRef(User, var103);
                user[0] = var5;
                var108 = tool.GameData;
                var5 = (tool.GameData : Dynamic).__clid;
                var109 = cast(var5, Int);
                var5 = s.getRef(tool.GameData, var109);
                user[0].mainGameData = var5;
                s.endLoad();
                user[0].onReload();
                return user[0];
            } catch (var5:Dynamic) {
                tool.ErrorHandler.reportError(var5, true);
            }
        }
        readUser();
        if (user[0] != null) {
            if (header.flags & 32 != 0 && header.version != GitVersion.HASH) {
                do {
                } while (user[0].activeMods.pop() != null);
            }
            user[0].onReload();
        }
        return user[0];
    }

    public static var oldVersionTable: Array<Dynamic> = [[-804378740], [-200674474, 606874602], [659563741, 943738301, 221859528, 1817343120, 816883607, 1299404749, -817511705, -174641022, 1579848188], [-540118463, 886188674, -1804773681, 1791922983, 1769186562, 2015355976, 1955298591, -1548467510, 714153292, 2048647256, -1644073503, -1245671096, -321005227, 1654941818, 1549505855, -1504497369, -1778402314, -753430590, -1223957637], [-2080015363, -977649783, 193719374, -1580744304, 85977932, 561051413, -103896663, -129592741, -1641170647], [-819855667, 1250694148, -1283285139, -466672156, 1720158337, -1811022510, -1056641778, 808095981, -1056904947, -1687963410, -1580375919, 1685618166, -623528121, -1207501144, -1091502505, 217236679], [-1862985338, -1549268631, -569893381, 1128941461, 380898530, -46884170, 1839409482, 797675510, -1314463340], [-1912340577, 1615297587, -1306369632, -41924547, -954845278, -578144324, -943125133, 2031123332, -1650711403, 1189584308], [-719679339, -1001899699, -795008774], [-348983682, -638257782, 2070753928, -1979621703, -696284817, 1219745886, -1621749485, 1033978982, 472161394, -971125705, 486269048, 1385146306], [-815447838, -447443362, -860947098, 402090422, 1262608280, -523362984, -1881540413, 476258955, 77154963, 244340360], [-1784451857, -1524894741, 2091635847, -1026245028, 1751933482, 688788595, -1549690154, 665806350, -456545310, -363588980, -571053214, -529248448, 1654010590, -648598109], [1290789430, 765721960, 257038332, -383162259, -1616836812, 376261806, -1241179100, 821723293, 1568589782, 7359863, -141264648, 442085853], [-1573430659, 1714043199, 1988034384, -912084539, 1403244911, 164085880, -125144253, 1779865361, 1771991548, -1910422948, -2079069712], [1701974958, -1295798458, 54362124, 658128203, -456433540, 369133780, 1233766131, -819904730, 36685331, -359052554, 802364857, -1311189618], [-27569502, 320607995, -1303142071, -1049381123, -579597478, -997147736, -1735647196, 985634349], [24361474, 333753785, -366447444]];

    public static function guessVersionNumber(header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }): Null<Float> {
        var bc: haxe.crypto.BaseCode = new haxe.crypto.BaseCode(haxe.io.Bytes.ofString("0123456789abcdef", null));
        var bhash: haxe.io.Bytes = bc.decodeBytes(haxe.io.Bytes.ofString(header.version, null));
        var shortBHash: Int = 0 | bhash.get(0) << 24;
        shortBHash = shortBHash | bhash.get(1) << 16;
        shortBHash = shortBHash | bhash.get(2) << 8;
        shortBHash = shortBHash | bhash.get(3);
        var oldVersionTableLength: Int = tool.Save.oldVersionTable.length;
        for (i in 0...oldVersionTableLength) {
            for (oldVersionHash in (cast tool.Save.oldVersionTable[i] : Array<Int>)) {
                if (oldVersionHash == shortBHash) {
                    return (i : Float);
                }
            }
        }
        return null;
    }

}
