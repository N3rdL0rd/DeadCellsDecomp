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
        var var67: Int;
        var var504: Int;
        var var636: Int;
        var var768: Int;
        var var900: Int;
        var var1032: Int;
        var var1164: Int;
        var var1296: Int;
        var var1428: Int;
        var unlockedGameMode2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.unlockedGameMode;
        if (unlockedGameMode2 == null) {
            var out2 = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            @:privateAccess {
                out2.b[out2.pos++] = 0;
            }
        } else {
            var var23 = unlockedGameMode2.length + 1;
            if (var23 >= 0 && var23 < 128) {
                var out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                @:privateAccess {
                    out3.b[out3.pos++] = var23;
                }
            } else {
                var out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                @:privateAccess {
                    out4.b[out4.pos++] = 128;
                }
                var out5 = __ctx.out;
                if ((@:privateAccess out5.pos) + 4 > (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var23);
                @:privateAccess out5.pos += 4;
            }
            for (var10 in unlockedGameMode2) {
                if (var10 == null) {
                    var out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    @:privateAccess {
                        out6.b[out6.pos++] = 0;
                    }
                } else {
                    var fbits = 0;
                    var var67 = fbits + 1;
                    if (var67 >= 0 && var67 < 128) {
                        var out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        @:privateAccess {
                            out7.b[out7.pos++] = var67;
                        }
                    } else {
                        var out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        @:privateAccess {
                            out8.b[out8.pos++] = 128;
                        }
                        var out9 = __ctx.out;
                        if ((@:privateAccess out9.pos) + 4 > (@:privateAccess out9.size)) {
                            (@:privateAccess out9.__expand(0));
                        }
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var67);
                        @:privateAccess out9.pos += 4;
                    }
                    var idx2 = var10.idx;
                    if (idx2 >= 0 && idx2 < 128) {
                        var out10 = __ctx.out;
                        if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                            (@:privateAccess out10.__expand(0));
                        }
                        @:privateAccess {
                            out10.b[out10.pos++] = idx2;
                        }
                    } else {
                        var out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        @:privateAccess {
                            out11.b[out11.pos++] = 128;
                        }
                        var out12 = __ctx.out;
                        if ((@:privateAccess out12.pos) + 4 > (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), idx2);
                        @:privateAccess out12.pos += 4;
                    }
                    var var127 = (var10.unlock ? 1 : 0);
                    var out13 = __ctx.out;
                    if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                        (@:privateAccess out13.__expand(0));
                    }
                    @:privateAccess {
                        out13.b[out13.pos++] = var127;
                    }
                }
            }
        }
        if (this.newGameMode == null) {
            var out14 = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            @:privateAccess {
                out14.b[out14.pos++] = 0;
            }
        } else {
            var out15 = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            @:privateAccess {
                out15.b[out15.pos++] = 1;
            }
            var newGameMode2 = cast(this.newGameMode, Int);
            if (newGameMode2 >= 0 && newGameMode2 < 128) {
                var out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                @:privateAccess {
                    out16.b[out16.pos++] = newGameMode2;
                }
            } else {
                var out17 = __ctx.out;
                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                    (@:privateAccess out17.__expand(0));
                }
                @:privateAccess {
                    out17.b[out17.pos++] = 128;
                }
                var out18 = __ctx.out;
                if ((@:privateAccess out18.pos) + 4 > (@:privateAccess out18.size)) {
                    (@:privateAccess out18.__expand(0));
                }
                (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), newGameMode2);
                @:privateAccess out18.pos += 4;
            }
        }
        var var187 = (this.unlockCustomMode ? 1 : 0);
        var out19 = __ctx.out;
        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
            (@:privateAccess out19.__expand(0));
        }
        @:privateAccess {
            out19.b[out19.pos++] = var187;
        }
        var basement2 = this.basement;
        if (basement2 >= 0 && basement2 < 128) {
            var out20 = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            @:privateAccess {
                out20.b[out20.pos++] = basement2;
            }
        } else {
            var out21 = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            @:privateAccess {
                out21.b[out21.pos++] = 128;
            }
            var out22 = __ctx.out;
            if ((@:privateAccess out22.pos) + 4 > (@:privateAccess out22.size)) {
                (@:privateAccess out22.__expand(0));
            }
            (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), basement2);
            @:privateAccess out22.pos += 4;
        }
        var cap2 = this.cap;
        if (cap2 >= 0 && cap2 < 128) {
            var out23 = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            @:privateAccess {
                out23.b[out23.pos++] = cap2;
            }
        } else {
            var out24 = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            @:privateAccess {
                out24.b[out24.pos++] = 128;
            }
            var out25 = __ctx.out;
            if ((@:privateAccess out25.pos) + 4 > (@:privateAccess out25.size)) {
                (@:privateAccess out25.__expand(0));
            }
            (@:privateAccess out25.b).setI32((@:privateAccess out25.pos), cap2);
            @:privateAccess out25.pos += 4;
        }
        var pant2 = this.pant;
        if (pant2 >= 0 && pant2 < 128) {
            var out26 = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            @:privateAccess {
                out26.b[out26.pos++] = pant2;
            }
        } else {
            var out27 = __ctx.out;
            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                (@:privateAccess out27.__expand(0));
            }
            @:privateAccess {
                out27.b[out27.pos++] = 128;
            }
            var out28 = __ctx.out;
            if ((@:privateAccess out28.pos) + 4 > (@:privateAccess out28.size)) {
                (@:privateAccess out28.__expand(0));
            }
            (@:privateAccess out28.b).setI32((@:privateAccess out28.pos), pant2);
            @:privateAccess out28.pos += 4;
        }
        var skirt2 = this.skirt;
        if (skirt2 >= 0 && skirt2 < 128) {
            var out29 = __ctx.out;
            if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                (@:privateAccess out29.__expand(0));
            }
            @:privateAccess {
                out29.b[out29.pos++] = skirt2;
            }
        } else {
            var out30 = __ctx.out;
            if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                (@:privateAccess out30.__expand(0));
            }
            @:privateAccess {
                out30.b[out30.pos++] = 128;
            }
            var out31 = __ctx.out;
            if ((@:privateAccess out31.pos) + 4 > (@:privateAccess out31.size)) {
                (@:privateAccess out31.__expand(0));
            }
            (@:privateAccess out31.b).setI32((@:privateAccess out31.pos), skirt2);
            @:privateAccess out31.pos += 4;
        }
        var skull2 = this.skull;
        if (skull2 >= 0 && skull2 < 128) {
            var out32 = __ctx.out;
            if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                (@:privateAccess out32.__expand(0));
            }
            @:privateAccess {
                out32.b[out32.pos++] = skull2;
            }
        } else {
            var out33 = __ctx.out;
            if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                (@:privateAccess out33.__expand(0));
            }
            @:privateAccess {
                out33.b[out33.pos++] = 128;
            }
            var out34 = __ctx.out;
            if ((@:privateAccess out34.pos) + 4 > (@:privateAccess out34.size)) {
                (@:privateAccess out34.__expand(0));
            }
            (@:privateAccess out34.b).setI32((@:privateAccess out34.pos), skull2);
            @:privateAccess out34.pos += 4;
        }
        var top2 = this.top;
        if (top2 >= 0 && top2 < 128) {
            var out35 = __ctx.out;
            if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                (@:privateAccess out35.__expand(0));
            }
            @:privateAccess {
                out35.b[out35.pos++] = top2;
            }
        } else {
            var out36 = __ctx.out;
            if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                (@:privateAccess out36.__expand(0));
            }
            @:privateAccess {
                out36.b[out36.pos++] = 128;
            }
            var out37 = __ctx.out;
            if ((@:privateAccess out37.pos) + 4 > (@:privateAccess out37.size)) {
                (@:privateAccess out37.__expand(0));
            }
            (@:privateAccess out37.b).setI32((@:privateAccess out37.pos), top2);
            @:privateAccess out37.pos += 4;
        }
        var weapon2 = this.weapon;
        if (weapon2 >= 0 && weapon2 < 128) {
            var out38 = __ctx.out;
            if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                (@:privateAccess out38.__expand(0));
            }
            @:privateAccess {
                out38.b[out38.pos++] = weapon2;
            }
        } else {
            var out39 = __ctx.out;
            if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                (@:privateAccess out39.__expand(0));
            }
            @:privateAccess {
                out39.b[out39.pos++] = 128;
            }
            var out40 = __ctx.out;
            if ((@:privateAccess out40.pos) + 4 > (@:privateAccess out40.size)) {
                (@:privateAccess out40.__expand(0));
            }
            (@:privateAccess out40.b).setI32((@:privateAccess out40.pos), weapon2);
            @:privateAccess out40.pos += 4;
        }
        var material2 = this.material;
        if (material2 >= 0 && material2 < 128) {
            var out41 = __ctx.out;
            if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                (@:privateAccess out41.__expand(0));
            }
            @:privateAccess {
                out41.b[out41.pos++] = material2;
            }
        } else {
            var out42 = __ctx.out;
            if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                (@:privateAccess out42.__expand(0));
            }
            @:privateAccess {
                out42.b[out42.pos++] = 128;
            }
            var out43 = __ctx.out;
            if ((@:privateAccess out43.pos) + 4 > (@:privateAccess out43.size)) {
                (@:privateAccess out43.__expand(0));
            }
            (@:privateAccess out43.b).setI32((@:privateAccess out43.pos), material2);
            @:privateAccess out43.pos += 4;
        }
        var basementUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.basementUnlock;
        if (basementUnlock2 == null) {
            var out44 = __ctx.out;
            if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                (@:privateAccess out44.__expand(0));
            }
            @:privateAccess {
                out44.b[out44.pos++] = 0;
            }
        } else {
            var var456 = basementUnlock2.length + 1;
            if (var456 >= 0 && var456 < 128) {
                var out45 = __ctx.out;
                if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                    (@:privateAccess out45.__expand(0));
                }
                @:privateAccess {
                    out45.b[out45.pos++] = var456;
                }
            } else {
                var out46 = __ctx.out;
                if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                    (@:privateAccess out46.__expand(0));
                }
                @:privateAccess {
                    out46.b[out46.pos++] = 128;
                }
                var out47 = __ctx.out;
                if ((@:privateAccess out47.pos) + 4 > (@:privateAccess out47.size)) {
                    (@:privateAccess out47.__expand(0));
                }
                (@:privateAccess out47.b).setI32((@:privateAccess out47.pos), var456);
                @:privateAccess out47.pos += 4;
            }
            for (var490 in basementUnlock2) {
                if (var490 == null) {
                    var out48 = __ctx.out;
                    if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                        (@:privateAccess out48.__expand(0));
                    }
                    @:privateAccess {
                        out48.b[out48.pos++] = 0;
                    }
                } else {
                    var fbits = 0;
                    var var504 = fbits + 1;
                    if (var504 >= 0 && var504 < 128) {
                        var out49 = __ctx.out;
                        if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                            (@:privateAccess out49.__expand(0));
                        }
                        @:privateAccess {
                            out49.b[out49.pos++] = var504;
                        }
                    } else {
                        var out50 = __ctx.out;
                        if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                            (@:privateAccess out50.__expand(0));
                        }
                        @:privateAccess {
                            out50.b[out50.pos++] = 128;
                        }
                        var out51 = __ctx.out;
                        if ((@:privateAccess out51.pos) + 4 > (@:privateAccess out51.size)) {
                            (@:privateAccess out51.__expand(0));
                        }
                        (@:privateAccess out51.b).setI32((@:privateAccess out51.pos), var504);
                        @:privateAccess out51.pos += 4;
                    }
                    var idx3 = var490.idx;
                    if (idx3 >= 0 && idx3 < 128) {
                        var out52 = __ctx.out;
                        if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                            (@:privateAccess out52.__expand(0));
                        }
                        @:privateAccess {
                            out52.b[out52.pos++] = idx3;
                        }
                    } else {
                        var out53 = __ctx.out;
                        if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                            (@:privateAccess out53.__expand(0));
                        }
                        @:privateAccess {
                            out53.b[out53.pos++] = 128;
                        }
                        var out54 = __ctx.out;
                        if ((@:privateAccess out54.pos) + 4 > (@:privateAccess out54.size)) {
                            (@:privateAccess out54.__expand(0));
                        }
                        (@:privateAccess out54.b).setI32((@:privateAccess out54.pos), idx3);
                        @:privateAccess out54.pos += 4;
                    }
                    var var567 = (var490.unlock ? 1 : 0);
                    var out55 = __ctx.out;
                    if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                        (@:privateAccess out55.__expand(0));
                    }
                    @:privateAccess {
                        out55.b[out55.pos++] = var567;
                    }
                }
            }
        }
        var capUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.capUnlock;
        if (capUnlock2 == null) {
            var out56 = __ctx.out;
            if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                (@:privateAccess out56.__expand(0));
            }
            @:privateAccess {
                out56.b[out56.pos++] = 0;
            }
        } else {
            var var588 = capUnlock2.length + 1;
            if (var588 >= 0 && var588 < 128) {
                var out57 = __ctx.out;
                if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                    (@:privateAccess out57.__expand(0));
                }
                @:privateAccess {
                    out57.b[out57.pos++] = var588;
                }
            } else {
                var out58 = __ctx.out;
                if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                    (@:privateAccess out58.__expand(0));
                }
                @:privateAccess {
                    out58.b[out58.pos++] = 128;
                }
                var out59 = __ctx.out;
                if ((@:privateAccess out59.pos) + 4 > (@:privateAccess out59.size)) {
                    (@:privateAccess out59.__expand(0));
                }
                (@:privateAccess out59.b).setI32((@:privateAccess out59.pos), var588);
                @:privateAccess out59.pos += 4;
            }
            for (var622 in capUnlock2) {
                if (var622 == null) {
                    var out60 = __ctx.out;
                    if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                        (@:privateAccess out60.__expand(0));
                    }
                    @:privateAccess {
                        out60.b[out60.pos++] = 0;
                    }
                } else {
                    var fbits = 0;
                    var var636 = fbits + 1;
                    if (var636 >= 0 && var636 < 128) {
                        var out61 = __ctx.out;
                        if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                            (@:privateAccess out61.__expand(0));
                        }
                        @:privateAccess {
                            out61.b[out61.pos++] = var636;
                        }
                    } else {
                        var out62 = __ctx.out;
                        if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                            (@:privateAccess out62.__expand(0));
                        }
                        @:privateAccess {
                            out62.b[out62.pos++] = 128;
                        }
                        var out63 = __ctx.out;
                        if ((@:privateAccess out63.pos) + 4 > (@:privateAccess out63.size)) {
                            (@:privateAccess out63.__expand(0));
                        }
                        (@:privateAccess out63.b).setI32((@:privateAccess out63.pos), var636);
                        @:privateAccess out63.pos += 4;
                    }
                    var idx4 = var622.idx;
                    if (idx4 >= 0 && idx4 < 128) {
                        var out64 = __ctx.out;
                        if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                            (@:privateAccess out64.__expand(0));
                        }
                        @:privateAccess {
                            out64.b[out64.pos++] = idx4;
                        }
                    } else {
                        var out65 = __ctx.out;
                        if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                            (@:privateAccess out65.__expand(0));
                        }
                        @:privateAccess {
                            out65.b[out65.pos++] = 128;
                        }
                        var out66 = __ctx.out;
                        if ((@:privateAccess out66.pos) + 4 > (@:privateAccess out66.size)) {
                            (@:privateAccess out66.__expand(0));
                        }
                        (@:privateAccess out66.b).setI32((@:privateAccess out66.pos), idx4);
                        @:privateAccess out66.pos += 4;
                    }
                    var var699 = (var622.unlock ? 1 : 0);
                    var out67 = __ctx.out;
                    if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                        (@:privateAccess out67.__expand(0));
                    }
                    @:privateAccess {
                        out67.b[out67.pos++] = var699;
                    }
                }
            }
        }
        var pantUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.pantUnlock;
        if (pantUnlock2 == null) {
            var out68 = __ctx.out;
            if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                (@:privateAccess out68.__expand(0));
            }
            @:privateAccess {
                out68.b[out68.pos++] = 0;
            }
        } else {
            var var720 = pantUnlock2.length + 1;
            if (var720 >= 0 && var720 < 128) {
                var out69 = __ctx.out;
                if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                    (@:privateAccess out69.__expand(0));
                }
                @:privateAccess {
                    out69.b[out69.pos++] = var720;
                }
            } else {
                var out70 = __ctx.out;
                if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                    (@:privateAccess out70.__expand(0));
                }
                @:privateAccess {
                    out70.b[out70.pos++] = 128;
                }
                var out71 = __ctx.out;
                if ((@:privateAccess out71.pos) + 4 > (@:privateAccess out71.size)) {
                    (@:privateAccess out71.__expand(0));
                }
                (@:privateAccess out71.b).setI32((@:privateAccess out71.pos), var720);
                @:privateAccess out71.pos += 4;
            }
            for (var754 in pantUnlock2) {
                if (var754 == null) {
                    var out72 = __ctx.out;
                    if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                        (@:privateAccess out72.__expand(0));
                    }
                    @:privateAccess {
                        out72.b[out72.pos++] = 0;
                    }
                } else {
                    var fbits = 0;
                    var var768 = fbits + 1;
                    if (var768 >= 0 && var768 < 128) {
                        var out73 = __ctx.out;
                        if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                            (@:privateAccess out73.__expand(0));
                        }
                        @:privateAccess {
                            out73.b[out73.pos++] = var768;
                        }
                    } else {
                        var out74 = __ctx.out;
                        if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
                            (@:privateAccess out74.__expand(0));
                        }
                        @:privateAccess {
                            out74.b[out74.pos++] = 128;
                        }
                        var out75 = __ctx.out;
                        if ((@:privateAccess out75.pos) + 4 > (@:privateAccess out75.size)) {
                            (@:privateAccess out75.__expand(0));
                        }
                        (@:privateAccess out75.b).setI32((@:privateAccess out75.pos), var768);
                        @:privateAccess out75.pos += 4;
                    }
                    var idx5 = var754.idx;
                    if (idx5 >= 0 && idx5 < 128) {
                        var out76 = __ctx.out;
                        if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                            (@:privateAccess out76.__expand(0));
                        }
                        @:privateAccess {
                            out76.b[out76.pos++] = idx5;
                        }
                    } else {
                        var out77 = __ctx.out;
                        if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                            (@:privateAccess out77.__expand(0));
                        }
                        @:privateAccess {
                            out77.b[out77.pos++] = 128;
                        }
                        var out78 = __ctx.out;
                        if ((@:privateAccess out78.pos) + 4 > (@:privateAccess out78.size)) {
                            (@:privateAccess out78.__expand(0));
                        }
                        (@:privateAccess out78.b).setI32((@:privateAccess out78.pos), idx5);
                        @:privateAccess out78.pos += 4;
                    }
                    var var831 = (var754.unlock ? 1 : 0);
                    var out79 = __ctx.out;
                    if ((@:privateAccess out79.pos) == (@:privateAccess out79.size)) {
                        (@:privateAccess out79.__expand(0));
                    }
                    @:privateAccess {
                        out79.b[out79.pos++] = var831;
                    }
                }
            }
        }
        var skirtUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.skirtUnlock;
        if (skirtUnlock2 == null) {
            var out80 = __ctx.out;
            if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                (@:privateAccess out80.__expand(0));
            }
            @:privateAccess {
                out80.b[out80.pos++] = 0;
            }
        } else {
            var var852 = skirtUnlock2.length + 1;
            if (var852 >= 0 && var852 < 128) {
                var out81 = __ctx.out;
                if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                    (@:privateAccess out81.__expand(0));
                }
                @:privateAccess {
                    out81.b[out81.pos++] = var852;
                }
            } else {
                var out82 = __ctx.out;
                if ((@:privateAccess out82.pos) == (@:privateAccess out82.size)) {
                    (@:privateAccess out82.__expand(0));
                }
                @:privateAccess {
                    out82.b[out82.pos++] = 128;
                }
                var out83 = __ctx.out;
                if ((@:privateAccess out83.pos) + 4 > (@:privateAccess out83.size)) {
                    (@:privateAccess out83.__expand(0));
                }
                (@:privateAccess out83.b).setI32((@:privateAccess out83.pos), var852);
                @:privateAccess out83.pos += 4;
            }
            for (var886 in skirtUnlock2) {
                if (var886 == null) {
                    var out84 = __ctx.out;
                    if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                        (@:privateAccess out84.__expand(0));
                    }
                    @:privateAccess {
                        out84.b[out84.pos++] = 0;
                    }
                } else {
                    var fbits = 0;
                    var var900 = fbits + 1;
                    if (var900 >= 0 && var900 < 128) {
                        var out85 = __ctx.out;
                        if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                            (@:privateAccess out85.__expand(0));
                        }
                        @:privateAccess {
                            out85.b[out85.pos++] = var900;
                        }
                    } else {
                        var out86 = __ctx.out;
                        if ((@:privateAccess out86.pos) == (@:privateAccess out86.size)) {
                            (@:privateAccess out86.__expand(0));
                        }
                        @:privateAccess {
                            out86.b[out86.pos++] = 128;
                        }
                        var out87 = __ctx.out;
                        if ((@:privateAccess out87.pos) + 4 > (@:privateAccess out87.size)) {
                            (@:privateAccess out87.__expand(0));
                        }
                        (@:privateAccess out87.b).setI32((@:privateAccess out87.pos), var900);
                        @:privateAccess out87.pos += 4;
                    }
                    var idx6 = var886.idx;
                    if (idx6 >= 0 && idx6 < 128) {
                        var out88 = __ctx.out;
                        if ((@:privateAccess out88.pos) == (@:privateAccess out88.size)) {
                            (@:privateAccess out88.__expand(0));
                        }
                        @:privateAccess {
                            out88.b[out88.pos++] = idx6;
                        }
                    } else {
                        var out89 = __ctx.out;
                        if ((@:privateAccess out89.pos) == (@:privateAccess out89.size)) {
                            (@:privateAccess out89.__expand(0));
                        }
                        @:privateAccess {
                            out89.b[out89.pos++] = 128;
                        }
                        var out90 = __ctx.out;
                        if ((@:privateAccess out90.pos) + 4 > (@:privateAccess out90.size)) {
                            (@:privateAccess out90.__expand(0));
                        }
                        (@:privateAccess out90.b).setI32((@:privateAccess out90.pos), idx6);
                        @:privateAccess out90.pos += 4;
                    }
                    var var963 = (var886.unlock ? 1 : 0);
                    var out91 = __ctx.out;
                    if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                        (@:privateAccess out91.__expand(0));
                    }
                    @:privateAccess {
                        out91.b[out91.pos++] = var963;
                    }
                }
            }
        }
        var skullUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.skullUnlock;
        if (skullUnlock2 == null) {
            var out92 = __ctx.out;
            if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                (@:privateAccess out92.__expand(0));
            }
            @:privateAccess {
                out92.b[out92.pos++] = 0;
            }
        } else {
            var var984 = skullUnlock2.length + 1;
            if (var984 >= 0 && var984 < 128) {
                var out93 = __ctx.out;
                if ((@:privateAccess out93.pos) == (@:privateAccess out93.size)) {
                    (@:privateAccess out93.__expand(0));
                }
                @:privateAccess {
                    out93.b[out93.pos++] = var984;
                }
            } else {
                var out94 = __ctx.out;
                if ((@:privateAccess out94.pos) == (@:privateAccess out94.size)) {
                    (@:privateAccess out94.__expand(0));
                }
                @:privateAccess {
                    out94.b[out94.pos++] = 128;
                }
                var out95 = __ctx.out;
                if ((@:privateAccess out95.pos) + 4 > (@:privateAccess out95.size)) {
                    (@:privateAccess out95.__expand(0));
                }
                (@:privateAccess out95.b).setI32((@:privateAccess out95.pos), var984);
                @:privateAccess out95.pos += 4;
            }
            for (var1018 in skullUnlock2) {
                if (var1018 == null) {
                    var out96 = __ctx.out;
                    if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                        (@:privateAccess out96.__expand(0));
                    }
                    @:privateAccess {
                        out96.b[out96.pos++] = 0;
                    }
                } else {
                    var fbits = 0;
                    var var1032 = fbits + 1;
                    if (var1032 >= 0 && var1032 < 128) {
                        var out97 = __ctx.out;
                        if ((@:privateAccess out97.pos) == (@:privateAccess out97.size)) {
                            (@:privateAccess out97.__expand(0));
                        }
                        @:privateAccess {
                            out97.b[out97.pos++] = var1032;
                        }
                    } else {
                        var out98 = __ctx.out;
                        if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                            (@:privateAccess out98.__expand(0));
                        }
                        @:privateAccess {
                            out98.b[out98.pos++] = 128;
                        }
                        var out99 = __ctx.out;
                        if ((@:privateAccess out99.pos) + 4 > (@:privateAccess out99.size)) {
                            (@:privateAccess out99.__expand(0));
                        }
                        (@:privateAccess out99.b).setI32((@:privateAccess out99.pos), var1032);
                        @:privateAccess out99.pos += 4;
                    }
                    var idx7 = var1018.idx;
                    if (idx7 >= 0 && idx7 < 128) {
                        var out100 = __ctx.out;
                        if ((@:privateAccess out100.pos) == (@:privateAccess out100.size)) {
                            (@:privateAccess out100.__expand(0));
                        }
                        @:privateAccess {
                            out100.b[out100.pos++] = idx7;
                        }
                    } else {
                        var out101 = __ctx.out;
                        if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                            (@:privateAccess out101.__expand(0));
                        }
                        @:privateAccess {
                            out101.b[out101.pos++] = 128;
                        }
                        var out102 = __ctx.out;
                        if ((@:privateAccess out102.pos) + 4 > (@:privateAccess out102.size)) {
                            (@:privateAccess out102.__expand(0));
                        }
                        (@:privateAccess out102.b).setI32((@:privateAccess out102.pos), idx7);
                        @:privateAccess out102.pos += 4;
                    }
                    var var1095 = (var1018.unlock ? 1 : 0);
                    var out103 = __ctx.out;
                    if ((@:privateAccess out103.pos) == (@:privateAccess out103.size)) {
                        (@:privateAccess out103.__expand(0));
                    }
                    @:privateAccess {
                        out103.b[out103.pos++] = var1095;
                    }
                }
            }
        }
        var topUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.topUnlock;
        if (topUnlock2 == null) {
            var out104 = __ctx.out;
            if ((@:privateAccess out104.pos) == (@:privateAccess out104.size)) {
                (@:privateAccess out104.__expand(0));
            }
            @:privateAccess {
                out104.b[out104.pos++] = 0;
            }
        } else {
            var var1116 = topUnlock2.length + 1;
            if (var1116 >= 0 && var1116 < 128) {
                var out105 = __ctx.out;
                if ((@:privateAccess out105.pos) == (@:privateAccess out105.size)) {
                    (@:privateAccess out105.__expand(0));
                }
                @:privateAccess {
                    out105.b[out105.pos++] = var1116;
                }
            } else {
                var out106 = __ctx.out;
                if ((@:privateAccess out106.pos) == (@:privateAccess out106.size)) {
                    (@:privateAccess out106.__expand(0));
                }
                @:privateAccess {
                    out106.b[out106.pos++] = 128;
                }
                var out107 = __ctx.out;
                if ((@:privateAccess out107.pos) + 4 > (@:privateAccess out107.size)) {
                    (@:privateAccess out107.__expand(0));
                }
                (@:privateAccess out107.b).setI32((@:privateAccess out107.pos), var1116);
                @:privateAccess out107.pos += 4;
            }
            for (var1150 in topUnlock2) {
                if (var1150 == null) {
                    var out108 = __ctx.out;
                    if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                        (@:privateAccess out108.__expand(0));
                    }
                    @:privateAccess {
                        out108.b[out108.pos++] = 0;
                    }
                } else {
                    var fbits = 0;
                    var var1164 = fbits + 1;
                    if (var1164 >= 0 && var1164 < 128) {
                        var out109 = __ctx.out;
                        if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                            (@:privateAccess out109.__expand(0));
                        }
                        @:privateAccess {
                            out109.b[out109.pos++] = var1164;
                        }
                    } else {
                        var out110 = __ctx.out;
                        if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                            (@:privateAccess out110.__expand(0));
                        }
                        @:privateAccess {
                            out110.b[out110.pos++] = 128;
                        }
                        var out111 = __ctx.out;
                        if ((@:privateAccess out111.pos) + 4 > (@:privateAccess out111.size)) {
                            (@:privateAccess out111.__expand(0));
                        }
                        (@:privateAccess out111.b).setI32((@:privateAccess out111.pos), var1164);
                        @:privateAccess out111.pos += 4;
                    }
                    var idx8 = var1150.idx;
                    if (idx8 >= 0 && idx8 < 128) {
                        var out112 = __ctx.out;
                        if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                            (@:privateAccess out112.__expand(0));
                        }
                        @:privateAccess {
                            out112.b[out112.pos++] = idx8;
                        }
                    } else {
                        var out113 = __ctx.out;
                        if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                            (@:privateAccess out113.__expand(0));
                        }
                        @:privateAccess {
                            out113.b[out113.pos++] = 128;
                        }
                        var out114 = __ctx.out;
                        if ((@:privateAccess out114.pos) + 4 > (@:privateAccess out114.size)) {
                            (@:privateAccess out114.__expand(0));
                        }
                        (@:privateAccess out114.b).setI32((@:privateAccess out114.pos), idx8);
                        @:privateAccess out114.pos += 4;
                    }
                    var var1227 = (var1150.unlock ? 1 : 0);
                    var out115 = __ctx.out;
                    if ((@:privateAccess out115.pos) == (@:privateAccess out115.size)) {
                        (@:privateAccess out115.__expand(0));
                    }
                    @:privateAccess {
                        out115.b[out115.pos++] = var1227;
                    }
                }
            }
        }
        var weaponUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.weaponUnlock;
        if (weaponUnlock2 == null) {
            var out116 = __ctx.out;
            if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                (@:privateAccess out116.__expand(0));
            }
            @:privateAccess {
                out116.b[out116.pos++] = 0;
            }
        } else {
            var var1248 = weaponUnlock2.length + 1;
            if (var1248 >= 0 && var1248 < 128) {
                var out117 = __ctx.out;
                if ((@:privateAccess out117.pos) == (@:privateAccess out117.size)) {
                    (@:privateAccess out117.__expand(0));
                }
                @:privateAccess {
                    out117.b[out117.pos++] = var1248;
                }
            } else {
                var out118 = __ctx.out;
                if ((@:privateAccess out118.pos) == (@:privateAccess out118.size)) {
                    (@:privateAccess out118.__expand(0));
                }
                @:privateAccess {
                    out118.b[out118.pos++] = 128;
                }
                var out119 = __ctx.out;
                if ((@:privateAccess out119.pos) + 4 > (@:privateAccess out119.size)) {
                    (@:privateAccess out119.__expand(0));
                }
                (@:privateAccess out119.b).setI32((@:privateAccess out119.pos), var1248);
                @:privateAccess out119.pos += 4;
            }
            for (var1282 in weaponUnlock2) {
                if (var1282 == null) {
                    var out120 = __ctx.out;
                    if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                        (@:privateAccess out120.__expand(0));
                    }
                    @:privateAccess {
                        out120.b[out120.pos++] = 0;
                    }
                } else {
                    var fbits = 0;
                    var var1296 = fbits + 1;
                    if (var1296 >= 0 && var1296 < 128) {
                        var out121 = __ctx.out;
                        if ((@:privateAccess out121.pos) == (@:privateAccess out121.size)) {
                            (@:privateAccess out121.__expand(0));
                        }
                        @:privateAccess {
                            out121.b[out121.pos++] = var1296;
                        }
                    } else {
                        var out122 = __ctx.out;
                        if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                            (@:privateAccess out122.__expand(0));
                        }
                        @:privateAccess {
                            out122.b[out122.pos++] = 128;
                        }
                        var out123 = __ctx.out;
                        if ((@:privateAccess out123.pos) + 4 > (@:privateAccess out123.size)) {
                            (@:privateAccess out123.__expand(0));
                        }
                        (@:privateAccess out123.b).setI32((@:privateAccess out123.pos), var1296);
                        @:privateAccess out123.pos += 4;
                    }
                    var idx9 = var1282.idx;
                    if (idx9 >= 0 && idx9 < 128) {
                        var out124 = __ctx.out;
                        if ((@:privateAccess out124.pos) == (@:privateAccess out124.size)) {
                            (@:privateAccess out124.__expand(0));
                        }
                        @:privateAccess {
                            out124.b[out124.pos++] = idx9;
                        }
                    } else {
                        var out125 = __ctx.out;
                        if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                            (@:privateAccess out125.__expand(0));
                        }
                        @:privateAccess {
                            out125.b[out125.pos++] = 128;
                        }
                        var out126 = __ctx.out;
                        if ((@:privateAccess out126.pos) + 4 > (@:privateAccess out126.size)) {
                            (@:privateAccess out126.__expand(0));
                        }
                        (@:privateAccess out126.b).setI32((@:privateAccess out126.pos), idx9);
                        @:privateAccess out126.pos += 4;
                    }
                    var var1359 = (var1282.unlock ? 1 : 0);
                    var out127 = __ctx.out;
                    if ((@:privateAccess out127.pos) == (@:privateAccess out127.size)) {
                        (@:privateAccess out127.__expand(0));
                    }
                    @:privateAccess {
                        out127.b[out127.pos++] = var1359;
                    }
                }
            }
        }
        var materialUnlock2: Array<{ var idx: Int; var unlock: Bool; }> = cast this.materialUnlock;
        if (materialUnlock2 == null) {
            var out128 = __ctx.out;
            if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                (@:privateAccess out128.__expand(0));
            }
            @:privateAccess {
                out128.b[out128.pos++] = 0;
            }
        } else {
            var var1380 = materialUnlock2.length + 1;
            if (var1380 >= 0 && var1380 < 128) {
                var out129 = __ctx.out;
                if ((@:privateAccess out129.pos) == (@:privateAccess out129.size)) {
                    (@:privateAccess out129.__expand(0));
                }
                @:privateAccess {
                    out129.b[out129.pos++] = var1380;
                }
            } else {
                var out130 = __ctx.out;
                if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                    (@:privateAccess out130.__expand(0));
                }
                @:privateAccess {
                    out130.b[out130.pos++] = 128;
                }
                var out131 = __ctx.out;
                if ((@:privateAccess out131.pos) + 4 > (@:privateAccess out131.size)) {
                    (@:privateAccess out131.__expand(0));
                }
                (@:privateAccess out131.b).setI32((@:privateAccess out131.pos), var1380);
                @:privateAccess out131.pos += 4;
            }
            for (var1414 in materialUnlock2) {
                if (var1414 == null) {
                    var out132 = __ctx.out;
                    if ((@:privateAccess out132.pos) == (@:privateAccess out132.size)) {
                        (@:privateAccess out132.__expand(0));
                    }
                    @:privateAccess {
                        out132.b[out132.pos++] = 0;
                    }
                } else {
                    var fbits = 0;
                    var var1428 = fbits + 1;
                    if (var1428 >= 0 && var1428 < 128) {
                        var out133 = __ctx.out;
                        if ((@:privateAccess out133.pos) == (@:privateAccess out133.size)) {
                            (@:privateAccess out133.__expand(0));
                        }
                        @:privateAccess {
                            out133.b[out133.pos++] = var1428;
                        }
                    } else {
                        var out134 = __ctx.out;
                        if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                            (@:privateAccess out134.__expand(0));
                        }
                        @:privateAccess {
                            out134.b[out134.pos++] = 128;
                        }
                        var out135 = __ctx.out;
                        if ((@:privateAccess out135.pos) + 4 > (@:privateAccess out135.size)) {
                            (@:privateAccess out135.__expand(0));
                        }
                        (@:privateAccess out135.b).setI32((@:privateAccess out135.pos), var1428);
                        @:privateAccess out135.pos += 4;
                    }
                    var idx10 = var1414.idx;
                    if (idx10 >= 0 && idx10 < 128) {
                        var out136 = __ctx.out;
                        if ((@:privateAccess out136.pos) == (@:privateAccess out136.size)) {
                            (@:privateAccess out136.__expand(0));
                        }
                        @:privateAccess {
                            out136.b[out136.pos++] = idx10;
                        }
                    } else {
                        var out137 = __ctx.out;
                        if ((@:privateAccess out137.pos) == (@:privateAccess out137.size)) {
                            (@:privateAccess out137.__expand(0));
                        }
                        @:privateAccess {
                            out137.b[out137.pos++] = 128;
                        }
                        var out138 = __ctx.out;
                        if ((@:privateAccess out138.pos) + 4 > (@:privateAccess out138.size)) {
                            (@:privateAccess out138.__expand(0));
                        }
                        (@:privateAccess out138.b).setI32((@:privateAccess out138.pos), idx10);
                        @:privateAccess out138.pos += 4;
                    }
                    var var1491 = (var1414.unlock ? 1 : 0);
                    var out139 = __ctx.out;
                    if ((@:privateAccess out139.pos) == (@:privateAccess out139.size)) {
                        (@:privateAccess out139.__expand(0));
                    }
                    @:privateAccess {
                        out139.b[out139.pos++] = var1491;
                    }
                }
            }
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("unlockedGameMode");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc((cast [{ name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool }] : hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>))) : Dynamic)));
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
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc((cast [{ name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool }] : hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>))) : Dynamic)));
        schema.fieldsNames.push("capUnlock");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc((cast [{ name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool }] : hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>))) : Dynamic)));
        schema.fieldsNames.push("pantUnlock");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc((cast [{ name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool }] : hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>))) : Dynamic)));
        schema.fieldsNames.push("skirtUnlock");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc((cast [{ name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool }] : hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>))) : Dynamic)));
        schema.fieldsNames.push("skullUnlock");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc((cast [{ name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool }] : hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>))) : Dynamic)));
        schema.fieldsNames.push("topUnlock");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc((cast [{ name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool }] : hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>))) : Dynamic)));
        schema.fieldsNames.push("weaponUnlock");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc((cast [{ name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool }] : hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>))) : Dynamic)));
        schema.fieldsNames.push("materialUnlock");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc((cast [{ name: "idx", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "unlock", opt: false, type: hxbit.PropTypeDesc.PBool }] : hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>))) : Dynamic)));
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
                var var30: Int = __ctx.input.get(__ctx.inPos++);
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
                                var44 = __ctx.input.get(__ctx.inPos++);
                if (var44 == 128) {
                    var44 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var44 == 0) {
                    e0 = null;
                } else {
                                        var57 = __ctx.input.get(__ctx.inPos++);
                    if (var57 == 128) {
                        var57 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                                        e0 = { idx: var57, unlock: __ctx.input.get(__ctx.inPos++) != 0 };
                }
                var8[var11] = e0;
            }
        }
        this.unlockedGameMode = var8;
                var get2: Int = __ctx.input.get(__ctx.inPos++);
        if (get2 == 0) {
            this.newGameMode = null;
        } else {
                        var var81: Int = __ctx.input.get(__ctx.inPos++);
            if (var81 == 128) {
                var81 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.newGameMode = var81;
        }
                this.unlockCustomMode = __ctx.input.get(__ctx.inPos++) != 0;
                var var101: Int = __ctx.input.get(__ctx.inPos++);
        if (var101 == 128) {
            var101 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.basement = var101;
                var var113: Int = __ctx.input.get(__ctx.inPos++);
        if (var113 == 128) {
            var113 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cap = var113;
                var var125: Int = __ctx.input.get(__ctx.inPos++);
        if (var125 == 128) {
            var125 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.pant = var125;
                var var137: Int = __ctx.input.get(__ctx.inPos++);
        if (var137 == 128) {
            var137 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.skirt = var137;
                var var149: Int = __ctx.input.get(__ctx.inPos++);
        if (var149 == 128) {
            var149 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.skull = var149;
                var var161: Int = __ctx.input.get(__ctx.inPos++);
        if (var161 == 128) {
            var161 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.top = var161;
                var var173: Int = __ctx.input.get(__ctx.inPos++);
        if (var173 == 128) {
            var173 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.weapon = var173;
                var var185: Int = __ctx.input.get(__ctx.inPos++);
        if (var185 == 128) {
            var185 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.material = var185;
                var var197: Int = __ctx.input.get(__ctx.inPos++);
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
                                var215 = __ctx.input.get(__ctx.inPos++);
                if (var215 == 128) {
                    var215 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var215 == 0) {
                    e0 = null;
                    var16 = e0;
                } else {
                                        var228 = __ctx.input.get(__ctx.inPos++);
                    if (var228 == 128) {
                        var228 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                                        e01 = { idx: var228, unlock: __ctx.input.get(__ctx.inPos++) != 0 };
                    var16 = e01;
                }
                var206[var22] = var16;
            }
        }
        this.basementUnlock = var206;
                var var247: Int = __ctx.input.get(__ctx.inPos++);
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
                                var269 = __ctx.input.get(__ctx.inPos++);
                if (var269 == 128) {
                    var269 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var269 == 0) {
                    e0 = null;
                    var1610 = e0;
                } else {
                                        var284 = __ctx.input.get(__ctx.inPos++);
                    if (var284 == 128) {
                        var284 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                                        e01 = { idx: var284, unlock: __ctx.input.get(__ctx.inPos++) != 0 };
                    var1610 = e01;
                }
                var257[var264] = var1610;
            }
        }
        this.capUnlock = var257;
                var var305: Int = __ctx.input.get(__ctx.inPos++);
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
                                var327 = __ctx.input.get(__ctx.inPos++);
                if (var327 == 128) {
                    var327 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var327 == 0) {
                    e0 = null;
                    var1611 = e0;
                } else {
                                        var342 = __ctx.input.get(__ctx.inPos++);
                    if (var342 == 128) {
                        var342 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                                        e01 = { idx: var342, unlock: __ctx.input.get(__ctx.inPos++) != 0 };
                    var1611 = e01;
                }
                var315[var322] = var1611;
            }
        }
        this.pantUnlock = var315;
                var var363: Int = __ctx.input.get(__ctx.inPos++);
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
                                var385 = __ctx.input.get(__ctx.inPos++);
                if (var385 == 128) {
                    var385 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var385 == 0) {
                    e0 = null;
                    var1612 = e0;
                } else {
                                        var400 = __ctx.input.get(__ctx.inPos++);
                    if (var400 == 128) {
                        var400 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                                        e01 = { idx: var400, unlock: __ctx.input.get(__ctx.inPos++) != 0 };
                    var1612 = e01;
                }
                var373[var380] = var1612;
            }
        }
        this.skirtUnlock = var373;
                var var421: Int = __ctx.input.get(__ctx.inPos++);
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
                                var443 = __ctx.input.get(__ctx.inPos++);
                if (var443 == 128) {
                    var443 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var443 == 0) {
                    e0 = null;
                    var1613 = e0;
                } else {
                                        var458 = __ctx.input.get(__ctx.inPos++);
                    if (var458 == 128) {
                        var458 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                                        e01 = { idx: var458, unlock: __ctx.input.get(__ctx.inPos++) != 0 };
                    var1613 = e01;
                }
                var431[var438] = var1613;
            }
        }
        this.skullUnlock = var431;
                var var479: Int = __ctx.input.get(__ctx.inPos++);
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
                                var501 = __ctx.input.get(__ctx.inPos++);
                if (var501 == 128) {
                    var501 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var501 == 0) {
                    e0 = null;
                    var1614 = e0;
                } else {
                                        var516 = __ctx.input.get(__ctx.inPos++);
                    if (var516 == 128) {
                        var516 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                                        e01 = { idx: var516, unlock: __ctx.input.get(__ctx.inPos++) != 0 };
                    var1614 = e01;
                }
                var489[var496] = var1614;
            }
        }
        this.topUnlock = var489;
                var var537: Int = __ctx.input.get(__ctx.inPos++);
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
                                var559 = __ctx.input.get(__ctx.inPos++);
                if (var559 == 128) {
                    var559 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var559 == 0) {
                    e0 = null;
                    var1615 = e0;
                } else {
                                        var574 = __ctx.input.get(__ctx.inPos++);
                    if (var574 == 128) {
                        var574 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                                        e01 = { idx: var574, unlock: __ctx.input.get(__ctx.inPos++) != 0 };
                    var1615 = e01;
                }
                var547[var554] = var1615;
            }
        }
        this.weaponUnlock = var547;
                var var595: Int = __ctx.input.get(__ctx.inPos++);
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
                                var617 = __ctx.input.get(__ctx.inPos++);
                if (var617 == 128) {
                    var617 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var617 == 0) {
                    e0 = null;
                    var1616 = e0;
                } else {
                                        var632 = __ctx.input.get(__ctx.inPos++);
                    if (var632 == 128) {
                        var632 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                                        e01 = { idx: var632, unlock: __ctx.input.get(__ctx.inPos++) != 0 };
                    var1616 = e01;
                }
                var605[var612] = var1616;
            }
        }
        this.materialUnlock = var605;
    }
}
