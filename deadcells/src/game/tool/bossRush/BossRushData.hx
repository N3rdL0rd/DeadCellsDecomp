// This file has been completely decompiled.
package tool.bossRush;

import steam.Api;

class BossRushData implements hxbit.Serializable {
    public static var CUSTOM_BR_IDX: Int = 4;
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.bossRush.BossRushData);

    public var unlockedGameMode: Array<{ var idx: Int; var unlock: Bool; }>;
    public var newGameMode: Null<Int>;
    public var unlockCustomMode: Bool;
    @range(4) public var basement: Int;
    @range(4) public var cap: Int;
    @range(3) public var pant: Int;
    @range(4) public var skirt: Int;
    @range(4) public var skull: Int;
    @range(4) public var top: Int;
    @range(4) public var weapon: Int;
    @range(4) public var material: Int;
    public var basementUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    public var capUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    public var pantUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    public var skirtUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    public var skullUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    public var topUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    public var weaponUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    public var materialUnlock: Array<{ var idx: Int; var unlock: Bool; }>;
    public var __uid: Int;

    public function new() {
        var var17: Int = hxbit.Serializer.SEQ << 24;
        var var20: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var20;
        this.__uid = var17 | var20;
        this.unlockedGameMode = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.unlockedGameMode.push(cast { idx: 0, unlock: true });
        this.unlockedGameMode.push(cast { idx: 1, unlock: false });
        this.unlockedGameMode.push(cast { idx: 2, unlock: false });
        this.unlockedGameMode.push(cast { idx: 3, unlock: false });
        this.unlockedGameMode.push(cast { idx: 4, unlock: false });
        this.unlockCustomMode = false;
        this.basement = 0;
        this.cap = 0;
        this.pant = 0;
        this.skirt = 0;
        this.skull = 0;
        this.top = 0;
        this.weapon = 0;
        this.material = 0;
        this.basementUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.capUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.pantUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.skirtUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.skullUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.topUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.weaponUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        this.materialUnlock = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
        var dyn: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).basement : Dynamic).range[0], Float));
        for (i in 0...dyn) {
            this.basementUnlock.push(cast { idx: i, unlock: i == 0 });
        }
        var dyn2: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).cap : Dynamic).range[0], Float));
        for (i in 0...dyn2) {
            this.capUnlock.push(cast { idx: i, unlock: i == 0 });
        }
        var dyn3: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).pant : Dynamic).range[0], Float));
        for (i in 0...dyn3) {
            this.pantUnlock.push(cast { idx: i, unlock: i == 0 });
        }
        var dyn4: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).skirt : Dynamic).range[0], Float));
        for (i in 0...dyn4) {
            this.skirtUnlock.push(cast { idx: i, unlock: i == 0 });
        }
        var dyn5: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).skull : Dynamic).range[0], Float));
        for (i in 0...dyn5) {
            this.skullUnlock.push(cast { idx: i, unlock: i == 0 });
        }
        var dyn6: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).top : Dynamic).range[0], Float));
        for (i in 0...dyn6) {
            this.topUnlock.push(cast { idx: i, unlock: i == 0 });
        }
        var dyn7: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).weapon : Dynamic).range[0], Float));
        for (i in 0...dyn7) {
            this.weaponUnlock.push(cast { idx: i, unlock: i == 0 });
        }
        var dyn8: Int = Std.int(cast(((haxe.rtti.Meta.getFields(tool.bossRush.BossRushData) : Dynamic).material : Dynamic).range[0], Float));
        for (i in 0...dyn8) {
            this.materialUnlock.push(cast { idx: i, unlock: i == 0 });
        }
    }

    public function unlockGameMode(idx: Int = 0): Void {
        if (idx >= this.unlockedGameMode.length) {
            this.unlockedGameMode.push(cast { idx: idx, unlock: true });
            return;
        }
        if (!this.unlockedGameMode[idx].unlock) {
            if (idx == tool.bossRush.BossRushData.CUSTOM_BR_IDX) {
                this.unlockCustomMode = true;
            } else {
                this.newGameMode = idx;
            }
            this.unlockedGameMode[idx].unlock = true;
        }
    }

    public function isAvailable(idx: Int): Bool {
        var var16: Bool;
        if (idx >= this.unlockedGameMode.length) {
            this.unlockedGameMode.push(cast { idx: idx, unlock: false });
            return false;
        }
        if (this.unlockedGameMode[idx].unlock) {
            var16 = idx < 2;
        } else {
            return false;
        }
        return this.hasSeenEnoughBoss(var16);
    }

    public function hasUnlockPart(kind: String, step: Int): Bool {
        switch (kind) {
            case "BRS_Basement":
                return this.basementUnlock[step].unlock;
            case "BRS_Cap":
                return this.capUnlock[step].unlock;
            case "BRS_Material":
                return this.materialUnlock[step].unlock;
            case "BRS_Pant":
                return this.pantUnlock[step].unlock;
            case "BRS_Skirt":
                return this.skirtUnlock[step].unlock;
            case "BRS_Skull":
                return this.skullUnlock[step].unlock;
            case "BRS_Top":
                return this.topUnlock[step].unlock;
            case "BRS_Weapon":
                return this.weaponUnlock[step].unlock;
            default:
                return false;
        }
    }

    public function getMaterial(): String {
        var material2: Int = this.material;
        switch (material2) {
            case 0:
                return "Stone";
            case 1:
                return "Copper";
            case 2:
                return "Gold";
            case 3:
                return "Shiny";
            default:
                return "Stone";
        }
    }

    public function getPantSpriteName(): String {
        return 'statueBRPant${this.getMaterial()}${this.pant}';
    }

    public function getTopSpriteName(): String {
        return 'statueBRTop${this.getMaterial()}${this.top}';
    }

    public function hasSeenEnoughBoss(isShort: Bool): Bool {
        var count: Int;
        var length: Int;
        var dlc2: String;
        var enumFromCdbId: tool.DLCId;
        var var13: Bool;
        var var40: Int;
        var var41: Int;
        var dlc3: String;
        var enumFromCdbId2: tool.DLCId;
        var var85: Bool;
        var var86: Int;
        var var87: Int;
        for (brData in (cast (cast (Data.bossRush.all)) : Array<{ var baseLootLevel: Int; var bosses: Array<Dynamic>; var id: String; var longModeLength: Int; var name: String; }>)) {
            count = 0;
            if (isShort) {
                length = 1;
            } else {
                length = brData.longModeLength;
            }
            for (stage in (cast brData.bosses : Array<{ var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }>)) {
                dlc2 = (stage : Data.BossRush_bosses).boss.dlc;
                if (dlc2 != null) {
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(dlc2);
                    var13 = tool.DLC.installMaskCacheDirty;
                    if (var13) {
                        var40 = 0;
                        var41 = 1;
                        for (var28 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(var28))) {
                                var40 = var40 | var41;
                            }
                            var41 = var41 << 1;
                        }
                        tool.DLC.installMask = var40;
                        var13 = false;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            var13 = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            var13 = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            var13 = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            var13 = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            var13 = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    var13 = true;
                }
                if (var13) {
                    dlc3 = (stage : Data.BossRush_bosses).level.dlc;
                    if (dlc3 != null) {
                        enumFromCdbId2 = tool.DLC.getEnumFromCdbId(dlc3);
                        var85 = tool.DLC.installMaskCacheDirty;
                        if (var85) {
                            var86 = 0;
                            var87 = 1;
                            for (var94 in Type.allEnums(tool.DLCId)) {
                                if (Api.isDlcInstalled(tool.DLC.getSteamId(var94))) {
                                    var86 = var86 | var87;
                                }
                                var87 = var87 << 1;
                            }
                            tool.DLC.installMask = var86;
                            var85 = false;
                            tool.DLC.installMaskCacheDirty = false;
                        }
                        switch (enumFromCdbId2) {
                            case RiseOfTheGiant:
                                var85 = tool.DLC.installMask & 1 != 0;
                            case BadSeed:
                                var85 = tool.DLC.installMask & 2 != 0;
                            case FatalFalls:
                                var85 = tool.DLC.installMask & 4 != 0;
                            case TheQueenAndTheSea:
                                var85 = tool.DLC.installMask & 8 != 0;
                            case Purple:
                                var85 = tool.DLC.installMask & 16 != 0;
                        }
                    } else {
                        var85 = true;
                    }
                } else {
                    var85 = false;
                }
                if (!var85 || pr.Game.ME.user.userStats.getReachedBiomeCount(stage.level) <= 0) {
                    continue;
                }
                count++;
                if (count >= length) {
                    break;
                }
            }
            if (count < length) {
                return false;
            }
        }
        return true;
    }

    public function giveMissingBlueprints(hero: en.Hero, itemMeta: tool.ItemMetaManager): Void {
        if (this.skullUnlock[3].unlock && !itemMeta.hasRevealedItemOrInCollector("Mentor3")) {
            hero.pickBlueprint("Mentor3");
        }
        if (this.topUnlock[2].unlock && !itemMeta.hasRevealedItemOrInCollector("Mentor2")) {
            hero.pickBlueprint("Mentor2");
        }
        if (this.topUnlock[3].unlock && !itemMeta.hasRevealedItemOrInCollector("Mentor")) {
            hero.pickBlueprint("Mentor");
        }
        if (this.skirtUnlock[2].unlock && !itemMeta.hasRevealedItemOrInCollector("Mentor1")) {
            hero.pickBlueprint("Mentor1");
        }
        if (this.materialUnlock[3].unlock && !itemMeta.hasRevealedItemOrInCollector("VictoriusBeheaded2")) {
            hero.pickBlueprint("VictoriusBeheaded2");
        }
        if (this.capUnlock[3].unlock && !itemMeta.hasRevealedItemOrInCollector("VictoriusBeheaded3")) {
            hero.pickBlueprint("VictoriusBeheaded3");
        }
        if (this.weaponUnlock[2].unlock && !itemMeta.hasRevealedItemOrInCollector("VictoriusBeheaded1")) {
            hero.pickBlueprint("VictoriusBeheaded1");
        }
        if (this.weaponUnlock[1].unlock && !itemMeta.hasRevealedItemOrInCollector("VictoriusBeheaded")) {
            hero.pickBlueprint("VictoriusBeheaded");
        }
    }

    public function getCLID(): Int {
        return tool.bossRush.BossRushData.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var var67: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var pos8: Int;
        var b8: hl.Bytes;
        var pos9: Int;
        var pos10: Int;
        var idx2: Int;
        var out10: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos11: Int;
        var out11: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos12: Int;
        var out12: haxe.io.BytesBuffer;
        var pos13: Int;
        var b11: hl.Bytes;
        var pos14: Int;
        var pos15: Int;
        var var127: Int;
        var out13: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos16: Int;
        var out16: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos19: Int;
        var out17: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos20: Int;
        var out18: haxe.io.BytesBuffer;
        var out45: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos39: Int;
        var out46: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos40: Int;
        var out47: haxe.io.BytesBuffer;
        var out48: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos41: Int;
        var var504: Int;
        var out49: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos42: Int;
        var out50: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos43: Int;
        var out51: haxe.io.BytesBuffer;
        var pos44: Int;
        var b40: hl.Bytes;
        var pos45: Int;
        var pos46: Int;
        var idx3: Int;
        var out52: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos47: Int;
        var out53: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos48: Int;
        var out54: haxe.io.BytesBuffer;
        var pos49: Int;
        var b43: hl.Bytes;
        var pos50: Int;
        var pos51: Int;
        var var567: Int;
        var out55: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos52: Int;
        var out57: haxe.io.BytesBuffer;
        var b46: hl.Bytes;
        var pos54: Int;
        var out58: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos55: Int;
        var out59: haxe.io.BytesBuffer;
        var out60: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos56: Int;
        var var636: Int;
        var out61: haxe.io.BytesBuffer;
        var b49: hl.Bytes;
        var pos57: Int;
        var out62: haxe.io.BytesBuffer;
        var b50: hl.Bytes;
        var pos58: Int;
        var out63: haxe.io.BytesBuffer;
        var pos59: Int;
        var b51: hl.Bytes;
        var pos60: Int;
        var pos61: Int;
        var idx4: Int;
        var out64: haxe.io.BytesBuffer;
        var b52: hl.Bytes;
        var pos62: Int;
        var out65: haxe.io.BytesBuffer;
        var b53: hl.Bytes;
        var pos63: Int;
        var out66: haxe.io.BytesBuffer;
        var pos64: Int;
        var b54: hl.Bytes;
        var pos65: Int;
        var pos66: Int;
        var var699: Int;
        var out67: haxe.io.BytesBuffer;
        var b55: hl.Bytes;
        var pos67: Int;
        var out69: haxe.io.BytesBuffer;
        var b57: hl.Bytes;
        var pos69: Int;
        var out70: haxe.io.BytesBuffer;
        var b58: hl.Bytes;
        var pos70: Int;
        var out71: haxe.io.BytesBuffer;
        var out72: haxe.io.BytesBuffer;
        var b59: hl.Bytes;
        var pos71: Int;
        var var768: Int;
        var out73: haxe.io.BytesBuffer;
        var b60: hl.Bytes;
        var pos72: Int;
        var out74: haxe.io.BytesBuffer;
        var b61: hl.Bytes;
        var pos73: Int;
        var out75: haxe.io.BytesBuffer;
        var pos74: Int;
        var b62: hl.Bytes;
        var pos75: Int;
        var pos76: Int;
        var idx5: Int;
        var out76: haxe.io.BytesBuffer;
        var b63: hl.Bytes;
        var pos77: Int;
        var out77: haxe.io.BytesBuffer;
        var b64: hl.Bytes;
        var pos78: Int;
        var out78: haxe.io.BytesBuffer;
        var pos79: Int;
        var b65: hl.Bytes;
        var pos80: Int;
        var pos81: Int;
        var var831: Int;
        var out79: haxe.io.BytesBuffer;
        var b66: hl.Bytes;
        var pos82: Int;
        var out81: haxe.io.BytesBuffer;
        var b68: hl.Bytes;
        var pos84: Int;
        var out82: haxe.io.BytesBuffer;
        var b69: hl.Bytes;
        var pos85: Int;
        var out83: haxe.io.BytesBuffer;
        var out84: haxe.io.BytesBuffer;
        var b70: hl.Bytes;
        var pos86: Int;
        var var900: Int;
        var out85: haxe.io.BytesBuffer;
        var b71: hl.Bytes;
        var pos87: Int;
        var out86: haxe.io.BytesBuffer;
        var b72: hl.Bytes;
        var pos88: Int;
        var out87: haxe.io.BytesBuffer;
        var pos89: Int;
        var b73: hl.Bytes;
        var pos90: Int;
        var pos91: Int;
        var idx6: Int;
        var out88: haxe.io.BytesBuffer;
        var b74: hl.Bytes;
        var pos92: Int;
        var out89: haxe.io.BytesBuffer;
        var b75: hl.Bytes;
        var pos93: Int;
        var out90: haxe.io.BytesBuffer;
        var pos94: Int;
        var b76: hl.Bytes;
        var pos95: Int;
        var pos96: Int;
        var var963: Int;
        var out91: haxe.io.BytesBuffer;
        var b77: hl.Bytes;
        var pos97: Int;
        var out93: haxe.io.BytesBuffer;
        var b79: hl.Bytes;
        var pos99: Int;
        var out94: haxe.io.BytesBuffer;
        var b80: hl.Bytes;
        var pos100: Int;
        var out95: haxe.io.BytesBuffer;
        var out96: haxe.io.BytesBuffer;
        var b81: hl.Bytes;
        var pos101: Int;
        var var1032: Int;
        var out97: haxe.io.BytesBuffer;
        var b82: hl.Bytes;
        var pos102: Int;
        var out98: haxe.io.BytesBuffer;
        var b83: hl.Bytes;
        var pos103: Int;
        var out99: haxe.io.BytesBuffer;
        var pos104: Int;
        var b84: hl.Bytes;
        var pos105: Int;
        var pos106: Int;
        var idx7: Int;
        var out100: haxe.io.BytesBuffer;
        var b85: hl.Bytes;
        var pos107: Int;
        var out101: haxe.io.BytesBuffer;
        var b86: hl.Bytes;
        var pos108: Int;
        var out102: haxe.io.BytesBuffer;
        var pos109: Int;
        var b87: hl.Bytes;
        var pos110: Int;
        var pos111: Int;
        var var1095: Int;
        var out103: haxe.io.BytesBuffer;
        var b88: hl.Bytes;
        var pos112: Int;
        var out105: haxe.io.BytesBuffer;
        var b90: hl.Bytes;
        var pos114: Int;
        var out106: haxe.io.BytesBuffer;
        var b91: hl.Bytes;
        var pos115: Int;
        var out107: haxe.io.BytesBuffer;
        var out108: haxe.io.BytesBuffer;
        var b92: hl.Bytes;
        var pos116: Int;
        var var1164: Int;
        var out109: haxe.io.BytesBuffer;
        var b93: hl.Bytes;
        var pos117: Int;
        var out110: haxe.io.BytesBuffer;
        var b94: hl.Bytes;
        var pos118: Int;
        var out111: haxe.io.BytesBuffer;
        var pos119: Int;
        var b95: hl.Bytes;
        var pos120: Int;
        var pos121: Int;
        var idx8: Int;
        var out112: haxe.io.BytesBuffer;
        var b96: hl.Bytes;
        var pos122: Int;
        var out113: haxe.io.BytesBuffer;
        var b97: hl.Bytes;
        var pos123: Int;
        var out114: haxe.io.BytesBuffer;
        var pos124: Int;
        var b98: hl.Bytes;
        var pos125: Int;
        var pos126: Int;
        var var1227: Int;
        var out115: haxe.io.BytesBuffer;
        var b99: hl.Bytes;
        var pos127: Int;
        var out117: haxe.io.BytesBuffer;
        var b101: hl.Bytes;
        var pos129: Int;
        var out118: haxe.io.BytesBuffer;
        var b102: hl.Bytes;
        var pos130: Int;
        var out119: haxe.io.BytesBuffer;
        var out120: haxe.io.BytesBuffer;
        var b103: hl.Bytes;
        var pos131: Int;
        var var1296: Int;
        var out121: haxe.io.BytesBuffer;
        var b104: hl.Bytes;
        var pos132: Int;
        var out122: haxe.io.BytesBuffer;
        var b105: hl.Bytes;
        var pos133: Int;
        var out123: haxe.io.BytesBuffer;
        var pos134: Int;
        var b106: hl.Bytes;
        var pos135: Int;
        var pos136: Int;
        var idx9: Int;
        var out124: haxe.io.BytesBuffer;
        var b107: hl.Bytes;
        var pos137: Int;
        var out125: haxe.io.BytesBuffer;
        var b108: hl.Bytes;
        var pos138: Int;
        var out126: haxe.io.BytesBuffer;
        var pos139: Int;
        var b109: hl.Bytes;
        var pos140: Int;
        var pos141: Int;
        var var1359: Int;
        var out127: haxe.io.BytesBuffer;
        var b110: hl.Bytes;
        var pos142: Int;
        var out129: haxe.io.BytesBuffer;
        var b112: hl.Bytes;
        var pos144: Int;
        var out130: haxe.io.BytesBuffer;
        var b113: hl.Bytes;
        var pos145: Int;
        var out131: haxe.io.BytesBuffer;
        var out132: haxe.io.BytesBuffer;
        var b114: hl.Bytes;
        var pos146: Int;
        var var1428: Int;
        var out133: haxe.io.BytesBuffer;
        var b115: hl.Bytes;
        var pos147: Int;
        var out134: haxe.io.BytesBuffer;
        var b116: hl.Bytes;
        var pos148: Int;
        var out135: haxe.io.BytesBuffer;
        var pos149: Int;
        var b117: hl.Bytes;
        var pos150: Int;
        var pos151: Int;
        var idx10: Int;
        var out136: haxe.io.BytesBuffer;
        var b118: hl.Bytes;
        var pos152: Int;
        var out137: haxe.io.BytesBuffer;
        var b119: hl.Bytes;
        var pos153: Int;
        var out138: haxe.io.BytesBuffer;
        var pos154: Int;
        var b120: hl.Bytes;
        var pos155: Int;
        var pos156: Int;
        var var1491: Int;
        var out139: haxe.io.BytesBuffer;
        var b121: hl.Bytes;
        var pos157: Int;
        var unlockedGameMode2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.unlockedGameMode;
        if (unlockedGameMode2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var23: Int = unlockedGameMode2.length + 1;
            if (var23 >= 0 && var23 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var23;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var23);
                @:privateAccess out5.pos += 4;
            }
            for (var10 in unlockedGameMode2) {
                if (var10 == null) {
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    b5 = (@:privateAccess out6.b);
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    var67 = 0 + 1;
                    if (0 + 1 >= 0 && 0 + 1 < 128) {
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        b6 = (@:privateAccess out7.b);
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var67;
                    } else {
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        b7 = (@:privateAccess out8.b);
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = 128;
                        out9 = __ctx.out;
                        pos8 = (@:privateAccess out9.pos);
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        b8 = (@:privateAccess out9.b);
                        pos9 = (@:privateAccess out9.pos);
                        b8.setI32((@:privateAccess out9.pos), var67);
                        pos10 = (@:privateAccess out9.pos);
                        @:privateAccess out9.pos += 4;
                    }
                    idx2 = var10.idx;
                    if (idx2 >= 0 && idx2 < 128) {
                        out10 = __ctx.out;
                        if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                            (@:privateAccess out10.__expand(0));
                        }
                        b9 = (@:privateAccess out10.b);
                        pos11 = (@:privateAccess out10.pos);
                        @:privateAccess out10.pos = pos11 + 1;
                        b9[pos11] = idx2;
                    } else {
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        b10 = (@:privateAccess out11.b);
                        pos12 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos12 + 1;
                        b10[pos12] = 128;
                        out12 = __ctx.out;
                        pos13 = (@:privateAccess out12.pos);
                        if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                            (@:privateAccess out12.__expand(0));
                        }
                        b11 = (@:privateAccess out12.b);
                        pos14 = (@:privateAccess out12.pos);
                        b11.setI32((@:privateAccess out12.pos), idx2);
                        pos15 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos += 4;
                    }
                    var127 = (var10.unlock ? 1 : 0);
                    out13 = __ctx.out;
                    if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                        (@:privateAccess out13.__expand(0));
                    }
                    b12 = (@:privateAccess out13.b);
                    pos16 = (@:privateAccess out13.pos);
                    @:privateAccess out13.pos = pos16 + 1;
                    b12[pos16] = var127;
                }
            }
        }
        if (this.newGameMode == null) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out14.b);
            var pos17: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos17 + 1;
            b13[pos17] = 0;
        } else {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out15.b);
            var pos18: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos18 + 1;
            b14[pos18] = 1;
            var newGameMode2: Int = cast(this.newGameMode, Int);
            if (newGameMode2 >= 0 && newGameMode2 < 128) {
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                b15 = (@:privateAccess out16.b);
                pos19 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos19 + 1;
                b15[pos19] = newGameMode2;
            } else {
                out17 = __ctx.out;
                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                    (@:privateAccess out17.__expand(0));
                }
                b16 = (@:privateAccess out17.b);
                pos20 = (@:privateAccess out17.pos);
                @:privateAccess out17.pos = pos20 + 1;
                b16[pos20] = 128;
                out18 = __ctx.out;
                if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                    (@:privateAccess out18.__expand(0));
                }
                (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), newGameMode2);
                @:privateAccess out18.pos += 4;
            }
        }
        var var187: Int = (this.unlockCustomMode ? 1 : 0);
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
            (@:privateAccess out19.__expand(0));
        }
        var b17: hl.Bytes = (@:privateAccess out19.b);
        var pos21: Int = (@:privateAccess out19.pos);
        @:privateAccess out19.pos = pos21 + 1;
        b17[pos21] = var187;
        var basement2: Int = this.basement;
        if (basement2 >= 0 && basement2 < 128) {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out20.b);
            var pos22: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos22 + 1;
            b18[pos22] = basement2;
        } else {
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b19: hl.Bytes = (@:privateAccess out21.b);
            var pos23: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos23 + 1;
            b19[pos23] = 128;
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                (@:privateAccess out22.__expand(0));
            }
            (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), basement2);
            @:privateAccess out22.pos += 4;
        }
        var cap2: Int = this.cap;
        if (cap2 >= 0 && cap2 < 128) {
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out23.b);
            var pos24: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos24 + 1;
            b20[pos24] = cap2;
        } else {
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out24.b);
            var pos25: Int = (@:privateAccess out24.pos);
            @:privateAccess out24.pos = pos25 + 1;
            b21[pos25] = 128;
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                (@:privateAccess out25.__expand(0));
            }
            (@:privateAccess out25.b).setI32((@:privateAccess out25.pos), cap2);
            @:privateAccess out25.pos += 4;
        }
        var pant2: Int = this.pant;
        if (pant2 >= 0 && pant2 < 128) {
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            var b22: hl.Bytes = (@:privateAccess out26.b);
            var pos26: Int = (@:privateAccess out26.pos);
            @:privateAccess out26.pos = pos26 + 1;
            b22[pos26] = pant2;
        } else {
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                (@:privateAccess out27.__expand(0));
            }
            var b23: hl.Bytes = (@:privateAccess out27.b);
            var pos27: Int = (@:privateAccess out27.pos);
            @:privateAccess out27.pos = pos27 + 1;
            b23[pos27] = 128;
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
                (@:privateAccess out28.__expand(0));
            }
            (@:privateAccess out28.b).setI32((@:privateAccess out28.pos), pant2);
            @:privateAccess out28.pos += 4;
        }
        var skirt2: Int = this.skirt;
        if (skirt2 >= 0 && skirt2 < 128) {
            var out29: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                (@:privateAccess out29.__expand(0));
            }
            var b24: hl.Bytes = (@:privateAccess out29.b);
            var pos28: Int = (@:privateAccess out29.pos);
            @:privateAccess out29.pos = pos28 + 1;
            b24[pos28] = skirt2;
        } else {
            var out30: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                (@:privateAccess out30.__expand(0));
            }
            var b25: hl.Bytes = (@:privateAccess out30.b);
            var pos29: Int = (@:privateAccess out30.pos);
            @:privateAccess out30.pos = pos29 + 1;
            b25[pos29] = 128;
            var out31: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out31.size) < (@:privateAccess out31.pos) + 4) {
                (@:privateAccess out31.__expand(0));
            }
            (@:privateAccess out31.b).setI32((@:privateAccess out31.pos), skirt2);
            @:privateAccess out31.pos += 4;
        }
        var skull2: Int = this.skull;
        if (skull2 >= 0 && skull2 < 128) {
            var out32: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                (@:privateAccess out32.__expand(0));
            }
            var b26: hl.Bytes = (@:privateAccess out32.b);
            var pos30: Int = (@:privateAccess out32.pos);
            @:privateAccess out32.pos = pos30 + 1;
            b26[pos30] = skull2;
        } else {
            var out33: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                (@:privateAccess out33.__expand(0));
            }
            var b27: hl.Bytes = (@:privateAccess out33.b);
            var pos31: Int = (@:privateAccess out33.pos);
            @:privateAccess out33.pos = pos31 + 1;
            b27[pos31] = 128;
            var out34: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out34.size) < (@:privateAccess out34.pos) + 4) {
                (@:privateAccess out34.__expand(0));
            }
            (@:privateAccess out34.b).setI32((@:privateAccess out34.pos), skull2);
            @:privateAccess out34.pos += 4;
        }
        var top2: Int = this.top;
        if (top2 >= 0 && top2 < 128) {
            var out35: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                (@:privateAccess out35.__expand(0));
            }
            var b28: hl.Bytes = (@:privateAccess out35.b);
            var pos32: Int = (@:privateAccess out35.pos);
            @:privateAccess out35.pos = pos32 + 1;
            b28[pos32] = top2;
        } else {
            var out36: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                (@:privateAccess out36.__expand(0));
            }
            var b29: hl.Bytes = (@:privateAccess out36.b);
            var pos33: Int = (@:privateAccess out36.pos);
            @:privateAccess out36.pos = pos33 + 1;
            b29[pos33] = 128;
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.size) < (@:privateAccess out37.pos) + 4) {
                (@:privateAccess out37.__expand(0));
            }
            (@:privateAccess out37.b).setI32((@:privateAccess out37.pos), top2);
            @:privateAccess out37.pos += 4;
        }
        var weapon2: Int = this.weapon;
        if (weapon2 >= 0 && weapon2 < 128) {
            var out38: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                (@:privateAccess out38.__expand(0));
            }
            var b30: hl.Bytes = (@:privateAccess out38.b);
            var pos34: Int = (@:privateAccess out38.pos);
            @:privateAccess out38.pos = pos34 + 1;
            b30[pos34] = weapon2;
        } else {
            var out39: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                (@:privateAccess out39.__expand(0));
            }
            var b31: hl.Bytes = (@:privateAccess out39.b);
            var pos35: Int = (@:privateAccess out39.pos);
            @:privateAccess out39.pos = pos35 + 1;
            b31[pos35] = 128;
            var out40: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out40.size) < (@:privateAccess out40.pos) + 4) {
                (@:privateAccess out40.__expand(0));
            }
            (@:privateAccess out40.b).setI32((@:privateAccess out40.pos), weapon2);
            @:privateAccess out40.pos += 4;
        }
        var material2: Int = this.material;
        if (material2 >= 0 && material2 < 128) {
            var out41: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                (@:privateAccess out41.__expand(0));
            }
            var b32: hl.Bytes = (@:privateAccess out41.b);
            var pos36: Int = (@:privateAccess out41.pos);
            @:privateAccess out41.pos = pos36 + 1;
            b32[pos36] = material2;
        } else {
            var out42: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                (@:privateAccess out42.__expand(0));
            }
            var b33: hl.Bytes = (@:privateAccess out42.b);
            var pos37: Int = (@:privateAccess out42.pos);
            @:privateAccess out42.pos = pos37 + 1;
            b33[pos37] = 128;
            var out43: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out43.size) < (@:privateAccess out43.pos) + 4) {
                (@:privateAccess out43.__expand(0));
            }
            (@:privateAccess out43.b).setI32((@:privateAccess out43.pos), material2);
            @:privateAccess out43.pos += 4;
        }
        var basementUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.basementUnlock;
        if (basementUnlock2 == null) {
            var out44: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                (@:privateAccess out44.__expand(0));
            }
            var b34: hl.Bytes = (@:privateAccess out44.b);
            var pos38: Int = (@:privateAccess out44.pos);
            @:privateAccess out44.pos = pos38 + 1;
            b34[pos38] = 0;
        } else {
            var var456: Int = basementUnlock2.length + 1;
            if (var456 >= 0 && var456 < 128) {
                out45 = __ctx.out;
                if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                    (@:privateAccess out45.__expand(0));
                }
                b35 = (@:privateAccess out45.b);
                pos39 = (@:privateAccess out45.pos);
                @:privateAccess out45.pos = pos39 + 1;
                b35[pos39] = var456;
            } else {
                out46 = __ctx.out;
                if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                    (@:privateAccess out46.__expand(0));
                }
                b36 = (@:privateAccess out46.b);
                pos40 = (@:privateAccess out46.pos);
                @:privateAccess out46.pos = pos40 + 1;
                b36[pos40] = 128;
                out47 = __ctx.out;
                if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                    (@:privateAccess out47.__expand(0));
                }
                (@:privateAccess out47.b).setI32((@:privateAccess out47.pos), var456);
                @:privateAccess out47.pos += 4;
            }
            for (var490 in basementUnlock2) {
                if (var490 == null) {
                    out48 = __ctx.out;
                    if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                        (@:privateAccess out48.__expand(0));
                    }
                    b37 = (@:privateAccess out48.b);
                    pos41 = (@:privateAccess out48.pos);
                    @:privateAccess out48.pos = pos41 + 1;
                    b37[pos41] = 0;
                } else {
                    var504 = 0 + 1;
                    if (0 + 1 >= 0 && 0 + 1 < 128) {
                        out49 = __ctx.out;
                        if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                            (@:privateAccess out49.__expand(0));
                        }
                        b38 = (@:privateAccess out49.b);
                        pos42 = (@:privateAccess out49.pos);
                        @:privateAccess out49.pos = pos42 + 1;
                        b38[pos42] = var504;
                    } else {
                        out50 = __ctx.out;
                        if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                            (@:privateAccess out50.__expand(0));
                        }
                        b39 = (@:privateAccess out50.b);
                        pos43 = (@:privateAccess out50.pos);
                        @:privateAccess out50.pos = pos43 + 1;
                        b39[pos43] = 128;
                        out51 = __ctx.out;
                        pos44 = (@:privateAccess out51.pos);
                        if ((@:privateAccess out51.size) < (@:privateAccess out51.pos) + 4) {
                            (@:privateAccess out51.__expand(0));
                        }
                        b40 = (@:privateAccess out51.b);
                        pos45 = (@:privateAccess out51.pos);
                        b40.setI32((@:privateAccess out51.pos), var504);
                        pos46 = (@:privateAccess out51.pos);
                        @:privateAccess out51.pos += 4;
                    }
                    idx3 = var490.idx;
                    if (idx3 >= 0 && idx3 < 128) {
                        out52 = __ctx.out;
                        if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                            (@:privateAccess out52.__expand(0));
                        }
                        b41 = (@:privateAccess out52.b);
                        pos47 = (@:privateAccess out52.pos);
                        @:privateAccess out52.pos = pos47 + 1;
                        b41[pos47] = idx3;
                    } else {
                        out53 = __ctx.out;
                        if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                            (@:privateAccess out53.__expand(0));
                        }
                        b42 = (@:privateAccess out53.b);
                        pos48 = (@:privateAccess out53.pos);
                        @:privateAccess out53.pos = pos48 + 1;
                        b42[pos48] = 128;
                        out54 = __ctx.out;
                        pos49 = (@:privateAccess out54.pos);
                        if ((@:privateAccess out54.size) < (@:privateAccess out54.pos) + 4) {
                            (@:privateAccess out54.__expand(0));
                        }
                        b43 = (@:privateAccess out54.b);
                        pos50 = (@:privateAccess out54.pos);
                        b43.setI32((@:privateAccess out54.pos), idx3);
                        pos51 = (@:privateAccess out54.pos);
                        @:privateAccess out54.pos += 4;
                    }
                    var567 = (var490.unlock ? 1 : 0);
                    out55 = __ctx.out;
                    if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                        (@:privateAccess out55.__expand(0));
                    }
                    b44 = (@:privateAccess out55.b);
                    pos52 = (@:privateAccess out55.pos);
                    @:privateAccess out55.pos = pos52 + 1;
                    b44[pos52] = var567;
                }
            }
        }
        var capUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.capUnlock;
        if (capUnlock2 == null) {
            var out56: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                (@:privateAccess out56.__expand(0));
            }
            var b45: hl.Bytes = (@:privateAccess out56.b);
            var pos53: Int = (@:privateAccess out56.pos);
            @:privateAccess out56.pos = pos53 + 1;
            b45[pos53] = 0;
        } else {
            var var588: Int = capUnlock2.length + 1;
            if (var588 >= 0 && var588 < 128) {
                out57 = __ctx.out;
                if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                    (@:privateAccess out57.__expand(0));
                }
                b46 = (@:privateAccess out57.b);
                pos54 = (@:privateAccess out57.pos);
                @:privateAccess out57.pos = pos54 + 1;
                b46[pos54] = var588;
            } else {
                out58 = __ctx.out;
                if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                    (@:privateAccess out58.__expand(0));
                }
                b47 = (@:privateAccess out58.b);
                pos55 = (@:privateAccess out58.pos);
                @:privateAccess out58.pos = pos55 + 1;
                b47[pos55] = 128;
                out59 = __ctx.out;
                if ((@:privateAccess out59.size) < (@:privateAccess out59.pos) + 4) {
                    (@:privateAccess out59.__expand(0));
                }
                (@:privateAccess out59.b).setI32((@:privateAccess out59.pos), var588);
                @:privateAccess out59.pos += 4;
            }
            for (var622 in capUnlock2) {
                if (var622 == null) {
                    out60 = __ctx.out;
                    if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                        (@:privateAccess out60.__expand(0));
                    }
                    b48 = (@:privateAccess out60.b);
                    pos56 = (@:privateAccess out60.pos);
                    @:privateAccess out60.pos = pos56 + 1;
                    b48[pos56] = 0;
                } else {
                    var636 = 0 + 1;
                    if (0 + 1 >= 0 && 0 + 1 < 128) {
                        out61 = __ctx.out;
                        if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                            (@:privateAccess out61.__expand(0));
                        }
                        b49 = (@:privateAccess out61.b);
                        pos57 = (@:privateAccess out61.pos);
                        @:privateAccess out61.pos = pos57 + 1;
                        b49[pos57] = var636;
                    } else {
                        out62 = __ctx.out;
                        if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                            (@:privateAccess out62.__expand(0));
                        }
                        b50 = (@:privateAccess out62.b);
                        pos58 = (@:privateAccess out62.pos);
                        @:privateAccess out62.pos = pos58 + 1;
                        b50[pos58] = 128;
                        out63 = __ctx.out;
                        pos59 = (@:privateAccess out63.pos);
                        if ((@:privateAccess out63.size) < (@:privateAccess out63.pos) + 4) {
                            (@:privateAccess out63.__expand(0));
                        }
                        b51 = (@:privateAccess out63.b);
                        pos60 = (@:privateAccess out63.pos);
                        b51.setI32((@:privateAccess out63.pos), var636);
                        pos61 = (@:privateAccess out63.pos);
                        @:privateAccess out63.pos += 4;
                    }
                    idx4 = var622.idx;
                    if (idx4 >= 0 && idx4 < 128) {
                        out64 = __ctx.out;
                        if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                            (@:privateAccess out64.__expand(0));
                        }
                        b52 = (@:privateAccess out64.b);
                        pos62 = (@:privateAccess out64.pos);
                        @:privateAccess out64.pos = pos62 + 1;
                        b52[pos62] = idx4;
                    } else {
                        out65 = __ctx.out;
                        if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                            (@:privateAccess out65.__expand(0));
                        }
                        b53 = (@:privateAccess out65.b);
                        pos63 = (@:privateAccess out65.pos);
                        @:privateAccess out65.pos = pos63 + 1;
                        b53[pos63] = 128;
                        out66 = __ctx.out;
                        pos64 = (@:privateAccess out66.pos);
                        if ((@:privateAccess out66.size) < (@:privateAccess out66.pos) + 4) {
                            (@:privateAccess out66.__expand(0));
                        }
                        b54 = (@:privateAccess out66.b);
                        pos65 = (@:privateAccess out66.pos);
                        b54.setI32((@:privateAccess out66.pos), idx4);
                        pos66 = (@:privateAccess out66.pos);
                        @:privateAccess out66.pos += 4;
                    }
                    var699 = (var622.unlock ? 1 : 0);
                    out67 = __ctx.out;
                    if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                        (@:privateAccess out67.__expand(0));
                    }
                    b55 = (@:privateAccess out67.b);
                    pos67 = (@:privateAccess out67.pos);
                    @:privateAccess out67.pos = pos67 + 1;
                    b55[pos67] = var699;
                }
            }
        }
        var pantUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.pantUnlock;
        if (pantUnlock2 == null) {
            var out68: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                (@:privateAccess out68.__expand(0));
            }
            var b56: hl.Bytes = (@:privateAccess out68.b);
            var pos68: Int = (@:privateAccess out68.pos);
            @:privateAccess out68.pos = pos68 + 1;
            b56[pos68] = 0;
        } else {
            var var720: Int = pantUnlock2.length + 1;
            if (var720 >= 0 && var720 < 128) {
                out69 = __ctx.out;
                if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                    (@:privateAccess out69.__expand(0));
                }
                b57 = (@:privateAccess out69.b);
                pos69 = (@:privateAccess out69.pos);
                @:privateAccess out69.pos = pos69 + 1;
                b57[pos69] = var720;
            } else {
                out70 = __ctx.out;
                if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                    (@:privateAccess out70.__expand(0));
                }
                b58 = (@:privateAccess out70.b);
                pos70 = (@:privateAccess out70.pos);
                @:privateAccess out70.pos = pos70 + 1;
                b58[pos70] = 128;
                out71 = __ctx.out;
                if ((@:privateAccess out71.size) < (@:privateAccess out71.pos) + 4) {
                    (@:privateAccess out71.__expand(0));
                }
                (@:privateAccess out71.b).setI32((@:privateAccess out71.pos), var720);
                @:privateAccess out71.pos += 4;
            }
            for (var754 in pantUnlock2) {
                if (var754 == null) {
                    out72 = __ctx.out;
                    if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                        (@:privateAccess out72.__expand(0));
                    }
                    b59 = (@:privateAccess out72.b);
                    pos71 = (@:privateAccess out72.pos);
                    @:privateAccess out72.pos = pos71 + 1;
                    b59[pos71] = 0;
                } else {
                    var768 = 0 + 1;
                    if (0 + 1 >= 0 && 0 + 1 < 128) {
                        out73 = __ctx.out;
                        if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                            (@:privateAccess out73.__expand(0));
                        }
                        b60 = (@:privateAccess out73.b);
                        pos72 = (@:privateAccess out73.pos);
                        @:privateAccess out73.pos = pos72 + 1;
                        b60[pos72] = var768;
                    } else {
                        out74 = __ctx.out;
                        if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
                            (@:privateAccess out74.__expand(0));
                        }
                        b61 = (@:privateAccess out74.b);
                        pos73 = (@:privateAccess out74.pos);
                        @:privateAccess out74.pos = pos73 + 1;
                        b61[pos73] = 128;
                        out75 = __ctx.out;
                        pos74 = (@:privateAccess out75.pos);
                        if ((@:privateAccess out75.size) < (@:privateAccess out75.pos) + 4) {
                            (@:privateAccess out75.__expand(0));
                        }
                        b62 = (@:privateAccess out75.b);
                        pos75 = (@:privateAccess out75.pos);
                        b62.setI32((@:privateAccess out75.pos), var768);
                        pos76 = (@:privateAccess out75.pos);
                        @:privateAccess out75.pos += 4;
                    }
                    idx5 = var754.idx;
                    if (idx5 >= 0 && idx5 < 128) {
                        out76 = __ctx.out;
                        if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                            (@:privateAccess out76.__expand(0));
                        }
                        b63 = (@:privateAccess out76.b);
                        pos77 = (@:privateAccess out76.pos);
                        @:privateAccess out76.pos = pos77 + 1;
                        b63[pos77] = idx5;
                    } else {
                        out77 = __ctx.out;
                        if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                            (@:privateAccess out77.__expand(0));
                        }
                        b64 = (@:privateAccess out77.b);
                        pos78 = (@:privateAccess out77.pos);
                        @:privateAccess out77.pos = pos78 + 1;
                        b64[pos78] = 128;
                        out78 = __ctx.out;
                        pos79 = (@:privateAccess out78.pos);
                        if ((@:privateAccess out78.size) < (@:privateAccess out78.pos) + 4) {
                            (@:privateAccess out78.__expand(0));
                        }
                        b65 = (@:privateAccess out78.b);
                        pos80 = (@:privateAccess out78.pos);
                        b65.setI32((@:privateAccess out78.pos), idx5);
                        pos81 = (@:privateAccess out78.pos);
                        @:privateAccess out78.pos += 4;
                    }
                    var831 = (var754.unlock ? 1 : 0);
                    out79 = __ctx.out;
                    if ((@:privateAccess out79.pos) == (@:privateAccess out79.size)) {
                        (@:privateAccess out79.__expand(0));
                    }
                    b66 = (@:privateAccess out79.b);
                    pos82 = (@:privateAccess out79.pos);
                    @:privateAccess out79.pos = pos82 + 1;
                    b66[pos82] = var831;
                }
            }
        }
        var skirtUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.skirtUnlock;
        if (skirtUnlock2 == null) {
            var out80: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                (@:privateAccess out80.__expand(0));
            }
            var b67: hl.Bytes = (@:privateAccess out80.b);
            var pos83: Int = (@:privateAccess out80.pos);
            @:privateAccess out80.pos = pos83 + 1;
            b67[pos83] = 0;
        } else {
            var var852: Int = skirtUnlock2.length + 1;
            if (var852 >= 0 && var852 < 128) {
                out81 = __ctx.out;
                if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                    (@:privateAccess out81.__expand(0));
                }
                b68 = (@:privateAccess out81.b);
                pos84 = (@:privateAccess out81.pos);
                @:privateAccess out81.pos = pos84 + 1;
                b68[pos84] = var852;
            } else {
                out82 = __ctx.out;
                if ((@:privateAccess out82.pos) == (@:privateAccess out82.size)) {
                    (@:privateAccess out82.__expand(0));
                }
                b69 = (@:privateAccess out82.b);
                pos85 = (@:privateAccess out82.pos);
                @:privateAccess out82.pos = pos85 + 1;
                b69[pos85] = 128;
                out83 = __ctx.out;
                if ((@:privateAccess out83.size) < (@:privateAccess out83.pos) + 4) {
                    (@:privateAccess out83.__expand(0));
                }
                (@:privateAccess out83.b).setI32((@:privateAccess out83.pos), var852);
                @:privateAccess out83.pos += 4;
            }
            for (var886 in skirtUnlock2) {
                if (var886 == null) {
                    out84 = __ctx.out;
                    if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                        (@:privateAccess out84.__expand(0));
                    }
                    b70 = (@:privateAccess out84.b);
                    pos86 = (@:privateAccess out84.pos);
                    @:privateAccess out84.pos = pos86 + 1;
                    b70[pos86] = 0;
                } else {
                    var900 = 0 + 1;
                    if (0 + 1 >= 0 && 0 + 1 < 128) {
                        out85 = __ctx.out;
                        if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                            (@:privateAccess out85.__expand(0));
                        }
                        b71 = (@:privateAccess out85.b);
                        pos87 = (@:privateAccess out85.pos);
                        @:privateAccess out85.pos = pos87 + 1;
                        b71[pos87] = var900;
                    } else {
                        out86 = __ctx.out;
                        if ((@:privateAccess out86.pos) == (@:privateAccess out86.size)) {
                            (@:privateAccess out86.__expand(0));
                        }
                        b72 = (@:privateAccess out86.b);
                        pos88 = (@:privateAccess out86.pos);
                        @:privateAccess out86.pos = pos88 + 1;
                        b72[pos88] = 128;
                        out87 = __ctx.out;
                        pos89 = (@:privateAccess out87.pos);
                        if ((@:privateAccess out87.size) < (@:privateAccess out87.pos) + 4) {
                            (@:privateAccess out87.__expand(0));
                        }
                        b73 = (@:privateAccess out87.b);
                        pos90 = (@:privateAccess out87.pos);
                        b73.setI32((@:privateAccess out87.pos), var900);
                        pos91 = (@:privateAccess out87.pos);
                        @:privateAccess out87.pos += 4;
                    }
                    idx6 = var886.idx;
                    if (idx6 >= 0 && idx6 < 128) {
                        out88 = __ctx.out;
                        if ((@:privateAccess out88.pos) == (@:privateAccess out88.size)) {
                            (@:privateAccess out88.__expand(0));
                        }
                        b74 = (@:privateAccess out88.b);
                        pos92 = (@:privateAccess out88.pos);
                        @:privateAccess out88.pos = pos92 + 1;
                        b74[pos92] = idx6;
                    } else {
                        out89 = __ctx.out;
                        if ((@:privateAccess out89.pos) == (@:privateAccess out89.size)) {
                            (@:privateAccess out89.__expand(0));
                        }
                        b75 = (@:privateAccess out89.b);
                        pos93 = (@:privateAccess out89.pos);
                        @:privateAccess out89.pos = pos93 + 1;
                        b75[pos93] = 128;
                        out90 = __ctx.out;
                        pos94 = (@:privateAccess out90.pos);
                        if ((@:privateAccess out90.size) < (@:privateAccess out90.pos) + 4) {
                            (@:privateAccess out90.__expand(0));
                        }
                        b76 = (@:privateAccess out90.b);
                        pos95 = (@:privateAccess out90.pos);
                        b76.setI32((@:privateAccess out90.pos), idx6);
                        pos96 = (@:privateAccess out90.pos);
                        @:privateAccess out90.pos += 4;
                    }
                    var963 = (var886.unlock ? 1 : 0);
                    out91 = __ctx.out;
                    if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                        (@:privateAccess out91.__expand(0));
                    }
                    b77 = (@:privateAccess out91.b);
                    pos97 = (@:privateAccess out91.pos);
                    @:privateAccess out91.pos = pos97 + 1;
                    b77[pos97] = var963;
                }
            }
        }
        var skullUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.skullUnlock;
        if (skullUnlock2 == null) {
            var out92: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                (@:privateAccess out92.__expand(0));
            }
            var b78: hl.Bytes = (@:privateAccess out92.b);
            var pos98: Int = (@:privateAccess out92.pos);
            @:privateAccess out92.pos = pos98 + 1;
            b78[pos98] = 0;
        } else {
            var var984: Int = skullUnlock2.length + 1;
            if (var984 >= 0 && var984 < 128) {
                out93 = __ctx.out;
                if ((@:privateAccess out93.pos) == (@:privateAccess out93.size)) {
                    (@:privateAccess out93.__expand(0));
                }
                b79 = (@:privateAccess out93.b);
                pos99 = (@:privateAccess out93.pos);
                @:privateAccess out93.pos = pos99 + 1;
                b79[pos99] = var984;
            } else {
                out94 = __ctx.out;
                if ((@:privateAccess out94.pos) == (@:privateAccess out94.size)) {
                    (@:privateAccess out94.__expand(0));
                }
                b80 = (@:privateAccess out94.b);
                pos100 = (@:privateAccess out94.pos);
                @:privateAccess out94.pos = pos100 + 1;
                b80[pos100] = 128;
                out95 = __ctx.out;
                if ((@:privateAccess out95.size) < (@:privateAccess out95.pos) + 4) {
                    (@:privateAccess out95.__expand(0));
                }
                (@:privateAccess out95.b).setI32((@:privateAccess out95.pos), var984);
                @:privateAccess out95.pos += 4;
            }
            for (var1018 in skullUnlock2) {
                if (var1018 == null) {
                    out96 = __ctx.out;
                    if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                        (@:privateAccess out96.__expand(0));
                    }
                    b81 = (@:privateAccess out96.b);
                    pos101 = (@:privateAccess out96.pos);
                    @:privateAccess out96.pos = pos101 + 1;
                    b81[pos101] = 0;
                } else {
                    var1032 = 0 + 1;
                    if (0 + 1 >= 0 && 0 + 1 < 128) {
                        out97 = __ctx.out;
                        if ((@:privateAccess out97.pos) == (@:privateAccess out97.size)) {
                            (@:privateAccess out97.__expand(0));
                        }
                        b82 = (@:privateAccess out97.b);
                        pos102 = (@:privateAccess out97.pos);
                        @:privateAccess out97.pos = pos102 + 1;
                        b82[pos102] = var1032;
                    } else {
                        out98 = __ctx.out;
                        if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                            (@:privateAccess out98.__expand(0));
                        }
                        b83 = (@:privateAccess out98.b);
                        pos103 = (@:privateAccess out98.pos);
                        @:privateAccess out98.pos = pos103 + 1;
                        b83[pos103] = 128;
                        out99 = __ctx.out;
                        pos104 = (@:privateAccess out99.pos);
                        if ((@:privateAccess out99.size) < (@:privateAccess out99.pos) + 4) {
                            (@:privateAccess out99.__expand(0));
                        }
                        b84 = (@:privateAccess out99.b);
                        pos105 = (@:privateAccess out99.pos);
                        b84.setI32((@:privateAccess out99.pos), var1032);
                        pos106 = (@:privateAccess out99.pos);
                        @:privateAccess out99.pos += 4;
                    }
                    idx7 = var1018.idx;
                    if (idx7 >= 0 && idx7 < 128) {
                        out100 = __ctx.out;
                        if ((@:privateAccess out100.pos) == (@:privateAccess out100.size)) {
                            (@:privateAccess out100.__expand(0));
                        }
                        b85 = (@:privateAccess out100.b);
                        pos107 = (@:privateAccess out100.pos);
                        @:privateAccess out100.pos = pos107 + 1;
                        b85[pos107] = idx7;
                    } else {
                        out101 = __ctx.out;
                        if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                            (@:privateAccess out101.__expand(0));
                        }
                        b86 = (@:privateAccess out101.b);
                        pos108 = (@:privateAccess out101.pos);
                        @:privateAccess out101.pos = pos108 + 1;
                        b86[pos108] = 128;
                        out102 = __ctx.out;
                        pos109 = (@:privateAccess out102.pos);
                        if ((@:privateAccess out102.size) < (@:privateAccess out102.pos) + 4) {
                            (@:privateAccess out102.__expand(0));
                        }
                        b87 = (@:privateAccess out102.b);
                        pos110 = (@:privateAccess out102.pos);
                        b87.setI32((@:privateAccess out102.pos), idx7);
                        pos111 = (@:privateAccess out102.pos);
                        @:privateAccess out102.pos += 4;
                    }
                    var1095 = (var1018.unlock ? 1 : 0);
                    out103 = __ctx.out;
                    if ((@:privateAccess out103.pos) == (@:privateAccess out103.size)) {
                        (@:privateAccess out103.__expand(0));
                    }
                    b88 = (@:privateAccess out103.b);
                    pos112 = (@:privateAccess out103.pos);
                    @:privateAccess out103.pos = pos112 + 1;
                    b88[pos112] = var1095;
                }
            }
        }
        var topUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.topUnlock;
        if (topUnlock2 == null) {
            var out104: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out104.pos) == (@:privateAccess out104.size)) {
                (@:privateAccess out104.__expand(0));
            }
            var b89: hl.Bytes = (@:privateAccess out104.b);
            var pos113: Int = (@:privateAccess out104.pos);
            @:privateAccess out104.pos = pos113 + 1;
            b89[pos113] = 0;
        } else {
            var var1116: Int = topUnlock2.length + 1;
            if (var1116 >= 0 && var1116 < 128) {
                out105 = __ctx.out;
                if ((@:privateAccess out105.pos) == (@:privateAccess out105.size)) {
                    (@:privateAccess out105.__expand(0));
                }
                b90 = (@:privateAccess out105.b);
                pos114 = (@:privateAccess out105.pos);
                @:privateAccess out105.pos = pos114 + 1;
                b90[pos114] = var1116;
            } else {
                out106 = __ctx.out;
                if ((@:privateAccess out106.pos) == (@:privateAccess out106.size)) {
                    (@:privateAccess out106.__expand(0));
                }
                b91 = (@:privateAccess out106.b);
                pos115 = (@:privateAccess out106.pos);
                @:privateAccess out106.pos = pos115 + 1;
                b91[pos115] = 128;
                out107 = __ctx.out;
                if ((@:privateAccess out107.size) < (@:privateAccess out107.pos) + 4) {
                    (@:privateAccess out107.__expand(0));
                }
                (@:privateAccess out107.b).setI32((@:privateAccess out107.pos), var1116);
                @:privateAccess out107.pos += 4;
            }
            for (var1150 in topUnlock2) {
                if (var1150 == null) {
                    out108 = __ctx.out;
                    if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                        (@:privateAccess out108.__expand(0));
                    }
                    b92 = (@:privateAccess out108.b);
                    pos116 = (@:privateAccess out108.pos);
                    @:privateAccess out108.pos = pos116 + 1;
                    b92[pos116] = 0;
                } else {
                    var1164 = 0 + 1;
                    if (0 + 1 >= 0 && 0 + 1 < 128) {
                        out109 = __ctx.out;
                        if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                            (@:privateAccess out109.__expand(0));
                        }
                        b93 = (@:privateAccess out109.b);
                        pos117 = (@:privateAccess out109.pos);
                        @:privateAccess out109.pos = pos117 + 1;
                        b93[pos117] = var1164;
                    } else {
                        out110 = __ctx.out;
                        if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                            (@:privateAccess out110.__expand(0));
                        }
                        b94 = (@:privateAccess out110.b);
                        pos118 = (@:privateAccess out110.pos);
                        @:privateAccess out110.pos = pos118 + 1;
                        b94[pos118] = 128;
                        out111 = __ctx.out;
                        pos119 = (@:privateAccess out111.pos);
                        if ((@:privateAccess out111.size) < (@:privateAccess out111.pos) + 4) {
                            (@:privateAccess out111.__expand(0));
                        }
                        b95 = (@:privateAccess out111.b);
                        pos120 = (@:privateAccess out111.pos);
                        b95.setI32((@:privateAccess out111.pos), var1164);
                        pos121 = (@:privateAccess out111.pos);
                        @:privateAccess out111.pos += 4;
                    }
                    idx8 = var1150.idx;
                    if (idx8 >= 0 && idx8 < 128) {
                        out112 = __ctx.out;
                        if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                            (@:privateAccess out112.__expand(0));
                        }
                        b96 = (@:privateAccess out112.b);
                        pos122 = (@:privateAccess out112.pos);
                        @:privateAccess out112.pos = pos122 + 1;
                        b96[pos122] = idx8;
                    } else {
                        out113 = __ctx.out;
                        if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                            (@:privateAccess out113.__expand(0));
                        }
                        b97 = (@:privateAccess out113.b);
                        pos123 = (@:privateAccess out113.pos);
                        @:privateAccess out113.pos = pos123 + 1;
                        b97[pos123] = 128;
                        out114 = __ctx.out;
                        pos124 = (@:privateAccess out114.pos);
                        if ((@:privateAccess out114.size) < (@:privateAccess out114.pos) + 4) {
                            (@:privateAccess out114.__expand(0));
                        }
                        b98 = (@:privateAccess out114.b);
                        pos125 = (@:privateAccess out114.pos);
                        b98.setI32((@:privateAccess out114.pos), idx8);
                        pos126 = (@:privateAccess out114.pos);
                        @:privateAccess out114.pos += 4;
                    }
                    var1227 = (var1150.unlock ? 1 : 0);
                    out115 = __ctx.out;
                    if ((@:privateAccess out115.pos) == (@:privateAccess out115.size)) {
                        (@:privateAccess out115.__expand(0));
                    }
                    b99 = (@:privateAccess out115.b);
                    pos127 = (@:privateAccess out115.pos);
                    @:privateAccess out115.pos = pos127 + 1;
                    b99[pos127] = var1227;
                }
            }
        }
        var weaponUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.weaponUnlock;
        if (weaponUnlock2 == null) {
            var out116: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                (@:privateAccess out116.__expand(0));
            }
            var b100: hl.Bytes = (@:privateAccess out116.b);
            var pos128: Int = (@:privateAccess out116.pos);
            @:privateAccess out116.pos = pos128 + 1;
            b100[pos128] = 0;
        } else {
            var var1248: Int = weaponUnlock2.length + 1;
            if (var1248 >= 0 && var1248 < 128) {
                out117 = __ctx.out;
                if ((@:privateAccess out117.pos) == (@:privateAccess out117.size)) {
                    (@:privateAccess out117.__expand(0));
                }
                b101 = (@:privateAccess out117.b);
                pos129 = (@:privateAccess out117.pos);
                @:privateAccess out117.pos = pos129 + 1;
                b101[pos129] = var1248;
            } else {
                out118 = __ctx.out;
                if ((@:privateAccess out118.pos) == (@:privateAccess out118.size)) {
                    (@:privateAccess out118.__expand(0));
                }
                b102 = (@:privateAccess out118.b);
                pos130 = (@:privateAccess out118.pos);
                @:privateAccess out118.pos = pos130 + 1;
                b102[pos130] = 128;
                out119 = __ctx.out;
                if ((@:privateAccess out119.size) < (@:privateAccess out119.pos) + 4) {
                    (@:privateAccess out119.__expand(0));
                }
                (@:privateAccess out119.b).setI32((@:privateAccess out119.pos), var1248);
                @:privateAccess out119.pos += 4;
            }
            for (var1282 in weaponUnlock2) {
                if (var1282 == null) {
                    out120 = __ctx.out;
                    if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                        (@:privateAccess out120.__expand(0));
                    }
                    b103 = (@:privateAccess out120.b);
                    pos131 = (@:privateAccess out120.pos);
                    @:privateAccess out120.pos = pos131 + 1;
                    b103[pos131] = 0;
                } else {
                    var1296 = 0 + 1;
                    if (0 + 1 >= 0 && 0 + 1 < 128) {
                        out121 = __ctx.out;
                        if ((@:privateAccess out121.pos) == (@:privateAccess out121.size)) {
                            (@:privateAccess out121.__expand(0));
                        }
                        b104 = (@:privateAccess out121.b);
                        pos132 = (@:privateAccess out121.pos);
                        @:privateAccess out121.pos = pos132 + 1;
                        b104[pos132] = var1296;
                    } else {
                        out122 = __ctx.out;
                        if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                            (@:privateAccess out122.__expand(0));
                        }
                        b105 = (@:privateAccess out122.b);
                        pos133 = (@:privateAccess out122.pos);
                        @:privateAccess out122.pos = pos133 + 1;
                        b105[pos133] = 128;
                        out123 = __ctx.out;
                        pos134 = (@:privateAccess out123.pos);
                        if ((@:privateAccess out123.size) < (@:privateAccess out123.pos) + 4) {
                            (@:privateAccess out123.__expand(0));
                        }
                        b106 = (@:privateAccess out123.b);
                        pos135 = (@:privateAccess out123.pos);
                        b106.setI32((@:privateAccess out123.pos), var1296);
                        pos136 = (@:privateAccess out123.pos);
                        @:privateAccess out123.pos += 4;
                    }
                    idx9 = var1282.idx;
                    if (idx9 >= 0 && idx9 < 128) {
                        out124 = __ctx.out;
                        if ((@:privateAccess out124.pos) == (@:privateAccess out124.size)) {
                            (@:privateAccess out124.__expand(0));
                        }
                        b107 = (@:privateAccess out124.b);
                        pos137 = (@:privateAccess out124.pos);
                        @:privateAccess out124.pos = pos137 + 1;
                        b107[pos137] = idx9;
                    } else {
                        out125 = __ctx.out;
                        if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                            (@:privateAccess out125.__expand(0));
                        }
                        b108 = (@:privateAccess out125.b);
                        pos138 = (@:privateAccess out125.pos);
                        @:privateAccess out125.pos = pos138 + 1;
                        b108[pos138] = 128;
                        out126 = __ctx.out;
                        pos139 = (@:privateAccess out126.pos);
                        if ((@:privateAccess out126.size) < (@:privateAccess out126.pos) + 4) {
                            (@:privateAccess out126.__expand(0));
                        }
                        b109 = (@:privateAccess out126.b);
                        pos140 = (@:privateAccess out126.pos);
                        b109.setI32((@:privateAccess out126.pos), idx9);
                        pos141 = (@:privateAccess out126.pos);
                        @:privateAccess out126.pos += 4;
                    }
                    var1359 = (var1282.unlock ? 1 : 0);
                    out127 = __ctx.out;
                    if ((@:privateAccess out127.pos) == (@:privateAccess out127.size)) {
                        (@:privateAccess out127.__expand(0));
                    }
                    b110 = (@:privateAccess out127.b);
                    pos142 = (@:privateAccess out127.pos);
                    @:privateAccess out127.pos = pos142 + 1;
                    b110[pos142] = var1359;
                }
            }
        }
        var materialUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.materialUnlock;
        if (materialUnlock2 == null) {
            var out128: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                (@:privateAccess out128.__expand(0));
            }
            var b111: hl.Bytes = (@:privateAccess out128.b);
            var pos143: Int = (@:privateAccess out128.pos);
            @:privateAccess out128.pos = pos143 + 1;
            b111[pos143] = 0;
        } else {
            var var1380: Int = materialUnlock2.length + 1;
            if (var1380 >= 0 && var1380 < 128) {
                out129 = __ctx.out;
                if ((@:privateAccess out129.pos) == (@:privateAccess out129.size)) {
                    (@:privateAccess out129.__expand(0));
                }
                b112 = (@:privateAccess out129.b);
                pos144 = (@:privateAccess out129.pos);
                @:privateAccess out129.pos = pos144 + 1;
                b112[pos144] = var1380;
            } else {
                out130 = __ctx.out;
                if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                    (@:privateAccess out130.__expand(0));
                }
                b113 = (@:privateAccess out130.b);
                pos145 = (@:privateAccess out130.pos);
                @:privateAccess out130.pos = pos145 + 1;
                b113[pos145] = 128;
                out131 = __ctx.out;
                if ((@:privateAccess out131.size) < (@:privateAccess out131.pos) + 4) {
                    (@:privateAccess out131.__expand(0));
                }
                (@:privateAccess out131.b).setI32((@:privateAccess out131.pos), var1380);
                @:privateAccess out131.pos += 4;
            }
            for (var1414 in materialUnlock2) {
                if (var1414 == null) {
                    out132 = __ctx.out;
                    if ((@:privateAccess out132.pos) == (@:privateAccess out132.size)) {
                        (@:privateAccess out132.__expand(0));
                    }
                    b114 = (@:privateAccess out132.b);
                    pos146 = (@:privateAccess out132.pos);
                    @:privateAccess out132.pos = pos146 + 1;
                    b114[pos146] = 0;
                } else {
                    var1428 = 0 + 1;
                    if (0 + 1 >= 0 && 0 + 1 < 128) {
                        out133 = __ctx.out;
                        if ((@:privateAccess out133.pos) == (@:privateAccess out133.size)) {
                            (@:privateAccess out133.__expand(0));
                        }
                        b115 = (@:privateAccess out133.b);
                        pos147 = (@:privateAccess out133.pos);
                        @:privateAccess out133.pos = pos147 + 1;
                        b115[pos147] = var1428;
                    } else {
                        out134 = __ctx.out;
                        if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                            (@:privateAccess out134.__expand(0));
                        }
                        b116 = (@:privateAccess out134.b);
                        pos148 = (@:privateAccess out134.pos);
                        @:privateAccess out134.pos = pos148 + 1;
                        b116[pos148] = 128;
                        out135 = __ctx.out;
                        pos149 = (@:privateAccess out135.pos);
                        if ((@:privateAccess out135.size) < (@:privateAccess out135.pos) + 4) {
                            (@:privateAccess out135.__expand(0));
                        }
                        b117 = (@:privateAccess out135.b);
                        pos150 = (@:privateAccess out135.pos);
                        b117.setI32((@:privateAccess out135.pos), var1428);
                        pos151 = (@:privateAccess out135.pos);
                        @:privateAccess out135.pos += 4;
                    }
                    idx10 = var1414.idx;
                    if (idx10 >= 0 && idx10 < 128) {
                        out136 = __ctx.out;
                        if ((@:privateAccess out136.pos) == (@:privateAccess out136.size)) {
                            (@:privateAccess out136.__expand(0));
                        }
                        b118 = (@:privateAccess out136.b);
                        pos152 = (@:privateAccess out136.pos);
                        @:privateAccess out136.pos = pos152 + 1;
                        b118[pos152] = idx10;
                    } else {
                        out137 = __ctx.out;
                        if ((@:privateAccess out137.pos) == (@:privateAccess out137.size)) {
                            (@:privateAccess out137.__expand(0));
                        }
                        b119 = (@:privateAccess out137.b);
                        pos153 = (@:privateAccess out137.pos);
                        @:privateAccess out137.pos = pos153 + 1;
                        b119[pos153] = 128;
                        out138 = __ctx.out;
                        pos154 = (@:privateAccess out138.pos);
                        if ((@:privateAccess out138.size) < (@:privateAccess out138.pos) + 4) {
                            (@:privateAccess out138.__expand(0));
                        }
                        b120 = (@:privateAccess out138.b);
                        pos155 = (@:privateAccess out138.pos);
                        b120.setI32((@:privateAccess out138.pos), idx10);
                        pos156 = (@:privateAccess out138.pos);
                        @:privateAccess out138.pos += 4;
                    }
                    var1491 = (var1414.unlock ? 1 : 0);
                    out139 = __ctx.out;
                    if ((@:privateAccess out139.pos) == (@:privateAccess out139.size)) {
                        (@:privateAccess out139.__expand(0));
                    }
                    b121 = (@:privateAccess out139.b);
                    pos157 = (@:privateAccess out139.pos);
                    @:privateAccess out139.pos = pos157 + 1;
                    b121[pos157] = var1491;
                }
            }
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("unlockedGameMode");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var8[0] = cast { name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt };
        var8[1] = cast { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)) : Dynamic)));
        schema.fieldsNames.push("newGameMode");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("unlockCustomMode");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("basement");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cap");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("pant");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("skirt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("skull");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("top");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("weapon");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("material");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("basementUnlock");
        var schemaFieldsTypes2: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var92: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var92[0] = cast { name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt };
        var92[1] = cast { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes2.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var92)) : Dynamic)));
        schema.fieldsNames.push("capUnlock");
        var schemaFieldsTypes3: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var113: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var113[0] = cast { name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt };
        var113[1] = cast { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes3.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var113)) : Dynamic)));
        schema.fieldsNames.push("pantUnlock");
        var schemaFieldsTypes4: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var134: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var134[0] = cast { name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt };
        var134[1] = cast { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes4.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var134)) : Dynamic)));
        schema.fieldsNames.push("skirtUnlock");
        var schemaFieldsTypes5: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var155: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var155[0] = cast { name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt };
        var155[1] = cast { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes5.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var155)) : Dynamic)));
        schema.fieldsNames.push("skullUnlock");
        var schemaFieldsTypes6: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var176: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var176[0] = cast { name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt };
        var176[1] = cast { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes6.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var176)) : Dynamic)));
        schema.fieldsNames.push("topUnlock");
        var schemaFieldsTypes7: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var197: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var197[0] = cast { name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt };
        var197[1] = cast { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes7.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var197)) : Dynamic)));
        schema.fieldsNames.push("weaponUnlock");
        var schemaFieldsTypes8: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var218: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var218[0] = cast { name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt };
        var218[1] = cast { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes8.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var218)) : Dynamic)));
        schema.fieldsNames.push("materialUnlock");
        var schemaFieldsTypes9: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var239: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var239[0] = cast { name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt };
        var239[1] = cast { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes9.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var239)) : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.bossRush.BossRushData.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<{ var idx: Int; var unlock: Bool; }>;
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var var13: Int;
        var var44: Int;
        var e0: { var idx: Int; var unlock: Bool; };
        var input4: haxe.io.Bytes;
        var inPos5: Int;
        var var55: Int;
        var var57: Int;
        var input5: haxe.io.Bytes;
        var inPos6: Int;
        var var206: Array<{ var idx: Int; var unlock: Bool; }>;
        var input18: haxe.io.Bytes;
        var inPos4: Int;
        var var24: Int;
        var var215: Int;
        var var16: { var idx: Int; var unlock: Bool; };
        var input19: haxe.io.Bytes;
        var inPos19: Int;
        var var226: Int;
        var var228: Int;
        var input20: haxe.io.Bytes;
        var inPos20: Int;
        var e01: { var idx: Int; var unlock: Bool; };
        var var257: Array<{ var idx: Int; var unlock: Bool; }>;
        var input22: haxe.io.Bytes;
        var inPos22: Int;
        var var267: Int;
        var var269: Int;
        var var1610: { var idx: Int; var unlock: Bool; };
        var input23: haxe.io.Bytes;
        var inPos23: Int;
        var var282: Int;
        var var284: Int;
        var input24: haxe.io.Bytes;
        var inPos24: Int;
        var var315: Array<{ var idx: Int; var unlock: Bool; }>;
        var input26: haxe.io.Bytes;
        var inPos26: Int;
        var var325: Int;
        var var327: Int;
        var var1611: { var idx: Int; var unlock: Bool; };
        var input27: haxe.io.Bytes;
        var inPos27: Int;
        var var340: Int;
        var var342: Int;
        var input28: haxe.io.Bytes;
        var inPos28: Int;
        var var373: Array<{ var idx: Int; var unlock: Bool; }>;
        var input30: haxe.io.Bytes;
        var inPos30: Int;
        var var383: Int;
        var var385: Int;
        var var1612: { var idx: Int; var unlock: Bool; };
        var input31: haxe.io.Bytes;
        var inPos31: Int;
        var var398: Int;
        var var400: Int;
        var input32: haxe.io.Bytes;
        var inPos32: Int;
        var var431: Array<{ var idx: Int; var unlock: Bool; }>;
        var input34: haxe.io.Bytes;
        var inPos34: Int;
        var var441: Int;
        var var443: Int;
        var var1613: { var idx: Int; var unlock: Bool; };
        var input35: haxe.io.Bytes;
        var inPos35: Int;
        var var456: Int;
        var var458: Int;
        var input36: haxe.io.Bytes;
        var inPos36: Int;
        var var489: Array<{ var idx: Int; var unlock: Bool; }>;
        var input38: haxe.io.Bytes;
        var inPos38: Int;
        var var499: Int;
        var var501: Int;
        var var1614: { var idx: Int; var unlock: Bool; };
        var input39: haxe.io.Bytes;
        var inPos39: Int;
        var var514: Int;
        var var516: Int;
        var input40: haxe.io.Bytes;
        var inPos40: Int;
        var var547: Array<{ var idx: Int; var unlock: Bool; }>;
        var input42: haxe.io.Bytes;
        var inPos42: Int;
        var var557: Int;
        var var559: Int;
        var var1615: { var idx: Int; var unlock: Bool; };
        var input43: haxe.io.Bytes;
        var inPos43: Int;
        var var572: Int;
        var var574: Int;
        var input44: haxe.io.Bytes;
        var inPos44: Int;
        var var605: Array<{ var idx: Int; var unlock: Bool; }>;
        var input46: haxe.io.Bytes;
        var inPos46: Int;
        var var615: Int;
        var var617: Int;
        var var1616: { var idx: Int; var unlock: Bool; };
        var input47: haxe.io.Bytes;
        var inPos47: Int;
        var var630: Int;
        var var632: Int;
        var input48: haxe.io.Bytes;
        var inPos48: Int;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var30: Int = input2.get(inPos2);
        if (var30 == 128) {
            var30 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var30 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
            var var41: Int = var30 - 1;
            for (var11 in 0...var41) {
                input3 = __ctx.input;
                inPos3 = __ctx.inPos;
                var13 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var44 = input3.get(inPos3);
                if (var44 == 128) {
                    var44 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var44 == 0) {
                    e0 = null;
                } else {
                    input4 = __ctx.input;
                    inPos5 = __ctx.inPos;
                    var55 = inPos5;
                    __ctx.inPos = inPos5 + 1;
                    var57 = input4.get(inPos5);
                    if (var57 == 128) {
                        var57 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    input5 = __ctx.input;
                    inPos6 = __ctx.inPos;
                    __ctx.inPos = inPos6 + 1;
                    e0 = { idx: var57, unlock: input5.get(inPos6) != 0 };
                }
                var8[var11] = e0;
            }
        }
        this.unlockedGameMode = var8;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var73: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var get2: Int = input6.get(inPos7);
        if (get2 == 0) {
            this.newGameMode = null;
        } else {
            var input7: haxe.io.Bytes = __ctx.input;
            var inPos8: Int = __ctx.inPos;
            var var79: Int = inPos8;
            __ctx.inPos = inPos8 + 1;
            var var81: Int = input7.get(inPos8);
            if (var81 == 128) {
                var81 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.newGameMode = var81;
        }
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        __ctx.inPos = inPos9 + 1;
        this.unlockCustomMode = input8.get(inPos9) != 0;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var99: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var101: Int = input9.get(inPos10);
        if (var101 == 128) {
            var101 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.basement = var101;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        var var111: Int = inPos11;
        __ctx.inPos = inPos11 + 1;
        var var113: Int = input10.get(inPos11);
        if (var113 == 128) {
            var113 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cap = var113;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        var var123: Int = inPos12;
        __ctx.inPos = inPos12 + 1;
        var var125: Int = input11.get(inPos12);
        if (var125 == 128) {
            var125 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.pant = var125;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        var var135: Int = inPos13;
        __ctx.inPos = inPos13 + 1;
        var var137: Int = input12.get(inPos13);
        if (var137 == 128) {
            var137 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.skirt = var137;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        var var147: Int = inPos14;
        __ctx.inPos = inPos14 + 1;
        var var149: Int = input13.get(inPos14);
        if (var149 == 128) {
            var149 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.skull = var149;
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos;
        var var159: Int = inPos15;
        __ctx.inPos = inPos15 + 1;
        var var161: Int = input14.get(inPos15);
        if (var161 == 128) {
            var161 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.top = var161;
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos16: Int = __ctx.inPos;
        var var171: Int = inPos16;
        __ctx.inPos = inPos16 + 1;
        var var173: Int = input15.get(inPos16);
        if (var173 == 128) {
            var173 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.weapon = var173;
        var input16: haxe.io.Bytes = __ctx.input;
        var inPos17: Int = __ctx.inPos;
        var var183: Int = inPos17;
        __ctx.inPos = inPos17 + 1;
        var var185: Int = input16.get(inPos17);
        if (var185 == 128) {
            var185 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.material = var185;
        var input17: haxe.io.Bytes = __ctx.input;
        var inPos18: Int = __ctx.inPos;
        var var195: Int = inPos18;
        __ctx.inPos = inPos18 + 1;
        var var197: Int = input17.get(inPos18);
        if (var197 == 128) {
            var197 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var197 == 0) {
            var206 = null;
        } else {
            var206 = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
            var var212: Int = var197 - 1;
            for (var22 in 0...var212) {
                input18 = __ctx.input;
                inPos4 = __ctx.inPos;
                var24 = inPos4;
                __ctx.inPos = inPos4 + 1;
                var215 = input18.get(inPos4);
                if (var215 == 128) {
                    var215 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var215 == 0) {
                    e0 = null;
                    var16 = e0;
                } else {
                    input19 = __ctx.input;
                    inPos19 = __ctx.inPos;
                    var226 = inPos19;
                    __ctx.inPos = inPos19 + 1;
                    var228 = input19.get(inPos19);
                    if (var228 == 128) {
                        var228 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    input20 = __ctx.input;
                    inPos20 = __ctx.inPos;
                    __ctx.inPos = inPos20 + 1;
                    e01 = { idx: var228, unlock: input20.get(inPos20) != 0 };
                    var16 = e01;
                }
                var206[var22] = var16;
            }
        }
        this.basementUnlock = var206;
        var input21: haxe.io.Bytes = __ctx.input;
        var inPos21: Int = __ctx.inPos;
        var var245: Int = inPos21;
        __ctx.inPos = inPos21 + 1;
        var var247: Int = input21.get(inPos21);
        if (var247 == 128) {
            var247 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var247 == 0) {
            var257 = null;
        } else {
            var257 = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
            var var263: Int = var247 - 1;
            for (var264 in 0...var263) {
                input22 = __ctx.input;
                inPos22 = __ctx.inPos;
                var267 = inPos22;
                __ctx.inPos = inPos22 + 1;
                var269 = input22.get(inPos22);
                if (var269 == 128) {
                    var269 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var269 == 0) {
                    e0 = null;
                    var1610 = e0;
                } else {
                    input23 = __ctx.input;
                    inPos23 = __ctx.inPos;
                    var282 = inPos23;
                    __ctx.inPos = inPos23 + 1;
                    var284 = input23.get(inPos23);
                    if (var284 == 128) {
                        var284 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    input24 = __ctx.input;
                    inPos24 = __ctx.inPos;
                    __ctx.inPos = inPos24 + 1;
                    e01 = { idx: var284, unlock: input24.get(inPos24) != 0 };
                    var1610 = e01;
                }
                var257[var264] = var1610;
            }
        }
        this.capUnlock = var257;
        var input25: haxe.io.Bytes = __ctx.input;
        var inPos25: Int = __ctx.inPos;
        var var303: Int = inPos25;
        __ctx.inPos = inPos25 + 1;
        var var305: Int = input25.get(inPos25);
        if (var305 == 128) {
            var305 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var305 == 0) {
            var315 = null;
        } else {
            var315 = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
            var var321: Int = var305 - 1;
            for (var322 in 0...var321) {
                input26 = __ctx.input;
                inPos26 = __ctx.inPos;
                var325 = inPos26;
                __ctx.inPos = inPos26 + 1;
                var327 = input26.get(inPos26);
                if (var327 == 128) {
                    var327 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var327 == 0) {
                    e0 = null;
                    var1611 = e0;
                } else {
                    input27 = __ctx.input;
                    inPos27 = __ctx.inPos;
                    var340 = inPos27;
                    __ctx.inPos = inPos27 + 1;
                    var342 = input27.get(inPos27);
                    if (var342 == 128) {
                        var342 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    input28 = __ctx.input;
                    inPos28 = __ctx.inPos;
                    __ctx.inPos = inPos28 + 1;
                    e01 = { idx: var342, unlock: input28.get(inPos28) != 0 };
                    var1611 = e01;
                }
                var315[var322] = var1611;
            }
        }
        this.pantUnlock = var315;
        var input29: haxe.io.Bytes = __ctx.input;
        var inPos29: Int = __ctx.inPos;
        var var361: Int = inPos29;
        __ctx.inPos = inPos29 + 1;
        var var363: Int = input29.get(inPos29);
        if (var363 == 128) {
            var363 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var363 == 0) {
            var373 = null;
        } else {
            var373 = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
            var var379: Int = var363 - 1;
            for (var380 in 0...var379) {
                input30 = __ctx.input;
                inPos30 = __ctx.inPos;
                var383 = inPos30;
                __ctx.inPos = inPos30 + 1;
                var385 = input30.get(inPos30);
                if (var385 == 128) {
                    var385 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var385 == 0) {
                    e0 = null;
                    var1612 = e0;
                } else {
                    input31 = __ctx.input;
                    inPos31 = __ctx.inPos;
                    var398 = inPos31;
                    __ctx.inPos = inPos31 + 1;
                    var400 = input31.get(inPos31);
                    if (var400 == 128) {
                        var400 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    input32 = __ctx.input;
                    inPos32 = __ctx.inPos;
                    __ctx.inPos = inPos32 + 1;
                    e01 = { idx: var400, unlock: input32.get(inPos32) != 0 };
                    var1612 = e01;
                }
                var373[var380] = var1612;
            }
        }
        this.skirtUnlock = var373;
        var input33: haxe.io.Bytes = __ctx.input;
        var inPos33: Int = __ctx.inPos;
        var var419: Int = inPos33;
        __ctx.inPos = inPos33 + 1;
        var var421: Int = input33.get(inPos33);
        if (var421 == 128) {
            var421 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var421 == 0) {
            var431 = null;
        } else {
            var431 = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
            var var437: Int = var421 - 1;
            for (var438 in 0...var437) {
                input34 = __ctx.input;
                inPos34 = __ctx.inPos;
                var441 = inPos34;
                __ctx.inPos = inPos34 + 1;
                var443 = input34.get(inPos34);
                if (var443 == 128) {
                    var443 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var443 == 0) {
                    e0 = null;
                    var1613 = e0;
                } else {
                    input35 = __ctx.input;
                    inPos35 = __ctx.inPos;
                    var456 = inPos35;
                    __ctx.inPos = inPos35 + 1;
                    var458 = input35.get(inPos35);
                    if (var458 == 128) {
                        var458 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    input36 = __ctx.input;
                    inPos36 = __ctx.inPos;
                    __ctx.inPos = inPos36 + 1;
                    e01 = { idx: var458, unlock: input36.get(inPos36) != 0 };
                    var1613 = e01;
                }
                var431[var438] = var1613;
            }
        }
        this.skullUnlock = var431;
        var input37: haxe.io.Bytes = __ctx.input;
        var inPos37: Int = __ctx.inPos;
        var var477: Int = inPos37;
        __ctx.inPos = inPos37 + 1;
        var var479: Int = input37.get(inPos37);
        if (var479 == 128) {
            var479 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var479 == 0) {
            var489 = null;
        } else {
            var489 = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
            var var495: Int = var479 - 1;
            for (var496 in 0...var495) {
                input38 = __ctx.input;
                inPos38 = __ctx.inPos;
                var499 = inPos38;
                __ctx.inPos = inPos38 + 1;
                var501 = input38.get(inPos38);
                if (var501 == 128) {
                    var501 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var501 == 0) {
                    e0 = null;
                    var1614 = e0;
                } else {
                    input39 = __ctx.input;
                    inPos39 = __ctx.inPos;
                    var514 = inPos39;
                    __ctx.inPos = inPos39 + 1;
                    var516 = input39.get(inPos39);
                    if (var516 == 128) {
                        var516 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    input40 = __ctx.input;
                    inPos40 = __ctx.inPos;
                    __ctx.inPos = inPos40 + 1;
                    e01 = { idx: var516, unlock: input40.get(inPos40) != 0 };
                    var1614 = e01;
                }
                var489[var496] = var1614;
            }
        }
        this.topUnlock = var489;
        var input41: haxe.io.Bytes = __ctx.input;
        var inPos41: Int = __ctx.inPos;
        var var535: Int = inPos41;
        __ctx.inPos = inPos41 + 1;
        var var537: Int = input41.get(inPos41);
        if (var537 == 128) {
            var537 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var537 == 0) {
            var547 = null;
        } else {
            var547 = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
            var var553: Int = var537 - 1;
            for (var554 in 0...var553) {
                input42 = __ctx.input;
                inPos42 = __ctx.inPos;
                var557 = inPos42;
                __ctx.inPos = inPos42 + 1;
                var559 = input42.get(inPos42);
                if (var559 == 128) {
                    var559 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var559 == 0) {
                    e0 = null;
                    var1615 = e0;
                } else {
                    input43 = __ctx.input;
                    inPos43 = __ctx.inPos;
                    var572 = inPos43;
                    __ctx.inPos = inPos43 + 1;
                    var574 = input43.get(inPos43);
                    if (var574 == 128) {
                        var574 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    input44 = __ctx.input;
                    inPos44 = __ctx.inPos;
                    __ctx.inPos = inPos44 + 1;
                    e01 = { idx: var574, unlock: input44.get(inPos44) != 0 };
                    var1615 = e01;
                }
                var547[var554] = var1615;
            }
        }
        this.weaponUnlock = var547;
        var input45: haxe.io.Bytes = __ctx.input;
        var inPos45: Int = __ctx.inPos;
        var var593: Int = inPos45;
        __ctx.inPos = inPos45 + 1;
        var var595: Int = input45.get(inPos45);
        if (var595 == 128) {
            var595 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var595 == 0) {
            var605 = null;
        } else {
            var605 = ([] : Array<{ var idx: Int; var unlock: Bool; }>);
            var var611: Int = var595 - 1;
            for (var612 in 0...var611) {
                input46 = __ctx.input;
                inPos46 = __ctx.inPos;
                var615 = inPos46;
                __ctx.inPos = inPos46 + 1;
                var617 = input46.get(inPos46);
                if (var617 == 128) {
                    var617 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var617 == 0) {
                    e0 = null;
                    var1616 = e0;
                } else {
                    input47 = __ctx.input;
                    inPos47 = __ctx.inPos;
                    var630 = inPos47;
                    __ctx.inPos = inPos47 + 1;
                    var632 = input47.get(inPos47);
                    if (var632 == 128) {
                        var632 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    input48 = __ctx.input;
                    inPos48 = __ctx.inPos;
                    __ctx.inPos = inPos48 + 1;
                    e01 = { idx: var632, unlock: input48.get(inPos48) != 0 };
                    var1616 = e01;
                }
                var605[var612] = var1616;
            }
        }
        this.materialUnlock = var605;
    }
}
