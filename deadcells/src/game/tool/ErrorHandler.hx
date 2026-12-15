// This file has been completely decompiled.
package tool;

import level.LevelGen.SeedErrorException;
import libs.GitVersion;
import libs.heaps.GamePad;
import steam.Api;
import steam.User as Pkg_steam_User;

class ErrorHandler {
    public static var start: Date = Date.now();
    public static var totalSent: Int = 0;

    public static function shouldIncludeSave(e: Dynamic): Bool {
        var exceptionMessage: String = "";
        try {
            exceptionMessage = Std.string(e);
        } catch (var2:Dynamic) {
        }
        exceptionMessage = StringTools.trim(exceptionMessage);
        return Std.is(e, SeedErrorException) || exceptionMessage.indexOf("Null access", null) != -1 || exceptionMessage.indexOf("Access violation", null) != -1;
    }

    public static function tryGetLevelData(g: pr.Game): Array<{ var current: Bool; var isSecret: Bool; var kind: String; var lastHeroCX: Int; var lastHeroCY: Int; var seed: Int; }> {
        var var10: { var current: Bool; var isSecret: Bool; var kind: String; var lastHeroCX: Int; var lastHeroCY: Int; var seed: Int; } = null;
        var var1: Array<{ var current: Bool; var isSecret: Bool; var kind: String; var lastHeroCX: Int; var lastHeroCY: Int; var seed: Int; }> = ([] : Array<{ var current: Bool; var isSecret: Bool; var kind: String; var lastHeroCX: Int; var lastHeroCY: Int; var seed: Int; }>);
        for (lvl in g.subLevels) {
            try {
                var10 = { current: lvl == g.curLevel, seed: lvl.map.seed, kind: lvl.map.id, isSecret: lvl.isSecret, lastHeroCX: lvl.lastHeroCX, lastHeroCY: lvl.lastHeroCY };
            } catch (var9:Dynamic) {
                var10 = null;
            }
            var1.push(var10);
        }
        return var1;
    }

    public static function stackItemToObj(s: haxe.CallStack.StackItem): Dynamic {
        var meth: String;
        var cname: String;
        if (s == null) {
            return null;
        }
        switch (s) {
            case CFunction:
                return { type: "CFunction" };
            case Module(m):
                return { module: m };
            case FilePos(s1, file, line, _):
                if (s1 == null) {
                    return { s: tool.ErrorHandler.stackItemToObj(s1), file: file, line: line };
                }
                switch (s1) {
                    case Method(enumParam27, enumParam26):
                        meth = enumParam26;
                        cname = enumParam27;
                        return { cname: enumParam27, method: enumParam26, file: file, line: line };
                    default:
                        return { s: tool.ErrorHandler.stackItemToObj(s1), file: file, line: line };
                }
            case Method(enumParam25, enumParam24):
                meth = enumParam24;
                cname = enumParam25;
                return { cname: enumParam25, method: enumParam24 };
            case LocalFunction(n):
                return { localFunction: n };
            default:
                return null;
        }
    }

    public static function prepareGameObj<T:{ var hero: { var actives: Array<Dynamic>; var cells: Int; var destroyed: Bool; var healings: Int; var inventory: Array<Dynamic>; var life: Int; var maxLife: Int; var tierBrutality: Int; var tierFinesse: Int; var tierSurvival: Int; var weapons: Array<Dynamic>; }; var game: { var curLevel: Array<Dynamic>; var custom: CustomGameData; var gameTimeS: Float; var isTwitch: Bool; var money: Int; var seed: Int; }; }>(obj: T): Void {
        var h: en.Hero = cast null;
        var weaponItems: Array<String> = null;
        var inventoryNbWeapons: Int = 0;
        var item: tool.InventItem = cast null;
        var itemKind: tool.InventItemKind = cast null;
        var var16: Int = 0;
        var var20: String;
        var activeItems: Array<String> = null;
        var inventoryNbActives: Int = 0;
        var itemKind2: tool.InventItemKind = cast null;
        var var79: Int = 0;
        var healBB: tool.mainSkills.blackboards.HealBlackBoard = cast null;
        var hDestroyed: Bool = false;
        var hSurvivalTier: Int = 0;
        var hBrutalityTier: Int = 0;
        var hTacticTier: Int = 0;
        var hLife: Int = 0;
        var hMaxLife: Int = 0;
        var healBBHealings: Int = 0;
        var hCells: Int = 0;
        var var31: Array<{ var affixes: Array<Dynamic>; var ammo: Int; var itemLevel: Int; var kind: String; var posID: Int; }> = null;
        var var103: Int = 0;
        var inventoryItems: Array<tool.InventItem> = null;
        var var17: tool.InventItem = cast null;
        var var37: { var affixes: Array<Dynamic>; var ammo: Int; var itemLevel: Int; var kind: String; var posID: Int; } = null;
        var string2: String = null;
        var ammo2: Int = 0;
        var var38: Array<String> = null;
        var var112: Int = 0;
        var affixes2: Array<String> = null;
        var var114: String = null;
        var g: pr.Game = cast null;
        try {
            if (Main.ME != null && Main.ME.user != null && pr.Game.ME != null && pr.Game.ME.hero != null) {
                h = pr.Game.ME.hero;
                weaponItems = ([] : Array<String>);
                inventoryNbWeapons = h.inventory.nbWeapons;
                for (i in 0...inventoryNbWeapons) {
                    item = h.inventory.getEquippedWeaponOn(i);
                    if (item != null) {
                        itemKind = item.kind;
                        var16 = Type.enumIndex(itemKind);
                        var20 = switch (itemKind) {
                            case Weapon(arg0): arg0;
                            case Active(arg0): arg0;
                            case Talisman(arg0): arg0;
                            case BagItem(arg0): arg0;
                            case __D_Passive: null;
                            case Consumable(arg0): arg0;
                            case PreciousLoot(arg0): arg0;
                            case Meta(arg0): arg0;
                            case Perk(arg0): arg0;
                            case Skin(arg0): arg0;
                            case Head(arg0): arg0;
                            case Aspect(arg0): arg0;
                            case BossRushStatueUnlock(arg0): arg0;
                        }
                        weaponItems.push(var20);
                        continue;
                    }
                    weaponItems.push(null);
                    continue;
                }
                activeItems = ([] : Array<String>);
                inventoryNbActives = h.inventory.nbActives;
                for (i in 0...inventoryNbActives) {
                    item = h.inventory.getActiveOn(i);
                    if (item != null) {
                        itemKind2 = item.kind;
                        var79 = Type.enumIndex(itemKind2);
                        var20 = switch (itemKind2) {
                            case Weapon(arg0): arg0;
                            case Active(arg0): arg0;
                            case Talisman(arg0): arg0;
                            case BagItem(arg0): arg0;
                            case __D_Passive: null;
                            case Consumable(arg0): arg0;
                            case PreciousLoot(arg0): arg0;
                            case Meta(arg0): arg0;
                            case Perk(arg0): arg0;
                            case Skin(arg0): arg0;
                            case Head(arg0): arg0;
                            case Aspect(arg0): arg0;
                            case BossRushStatueUnlock(arg0): arg0;
                        }
                        activeItems.push(var20);
                        continue;
                    }
                    activeItems.push(null);
                    continue;
                }
                healBB = (cast h.mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.HealBlackBoard) : tool.mainSkills.blackboards.HealBlackBoard);
                hDestroyed = h.destroyed;
                hSurvivalTier = h.survivalTier;
                hBrutalityTier = h.brutalityTier;
                hTacticTier = h.tacticTier;
                hLife = h.life;
                hMaxLife = h.maxLife;
                healBBHealings = healBB.healings;
                hCells = h.cells;
                if (h.inventory != null && h.inventory.items != null) {
                    var31 = ([] : Array<{ var affixes: Array<Dynamic>; var ammo: Int; var itemLevel: Int; var kind: String; var posID: Int; }>);
                    var103 = 0;
                    inventoryItems = cast h.inventory.items;
                    while (true) {
                        if (var103 >= inventoryItems.length) {
                            break;
                        }
                        var17 = inventoryItems[var103];
                        var103++;
                        if (var17 == null) {
                            var37 = null;
                        } else {
                            string2 = Std.string(var17.kind);
                            ammo2 = var17.ammo;
                            if (var17.affixes == null) {
                                var38 = null;
                            } else {
                                var38 = ([] : Array<String>);
                                var112 = 0;
                                affixes2 = cast var17.affixes;
                                while (true) {
                                    if (var112 >= affixes2.length) {
                                        break;
                                    }
                                    var114 = affixes2[var112];
                                    var112++;
                                    var38.push(var114);
                                    continue;
                                }
                            }
                            var37 = { kind: string2, ammo: ammo2, affixes: var38, itemLevel: var17.getAdjustedItemLevel(), posID: var17.posID };
                        }
                        var31.push(var37);
                        continue;
                    }
                } else {
                    var31 = null;
                }
                obj.hero = { destroyed: hDestroyed, tierSurvival: hSurvivalTier, tierBrutality: hBrutalityTier, tierFinesse: hTacticTier, life: hLife, maxLife: hMaxLife, healings: healBBHealings, cells: hCells, inventory: var31, weapons: weaponItems, actives: activeItems };
            }
        } catch (var1:Dynamic) {
        }
        try {
            if (Main.ME != null && Main.ME.user != null && Main.ME.user.game != null) {
                g = Main.ME.user.game;
                obj.game = { seed: g.data.gameSeed, gameTimeS: g.data.gameTimeS, money: g.data.money, curLevel: tool.ErrorHandler.tryGetLevelData(g), isTwitch: g.data._twitchMode, custom: g.data.cgData };
            }
        } catch (var43:Dynamic) {
        }
    }

    public static function prepareStoryObject(story: tool.StoryManager): { var counters: Dynamic; var npcs: Dynamic; } {
        var k1: String;
        var k3: NpcId;
        var obj: { var counters: Dynamic; var npcs: Dynamic; } = { counters: {}, npcs: {} };
        if (story.counters != null) {
            var k: { function hasNext(): Bool; function next(): String; } = story.counters.keys();
            while (k.hasNext()) {
                k1 = k.next();
                Reflect.setField(obj.counters, k1, story.counters.get(k1));
            }
        }
        if (story.npcProgresses != null) {
            var k2: { function hasNext(): Bool; function next(): NpcId; } = story.npcProgresses.keys();
            while (k2.hasNext()) {
                k3 = k2.next();
                Reflect.setField(obj.npcs, Std.string(k3), story.npcProgresses.get(k3));
            }
        }
        return obj;
    }

    public static function prepareCommonObj<T:{ var build: { var branch: String; var date: String; var dt: String; var flags: Array<Dynamic>; var git: String; var hasFullPackMod: String; var libs: Dynamic; }; var steam: { var lang: String; }; var system: { var date: { var locale: String; var timestamp: Float; }; var locale: String; var name: String; var programStart: { var locale: String; var timestamp: Float; }; }; var user: { var bossRuneActivated: Int; var deathMoney: Int; var flags: hxbit.EnumFlagsProxy.EnumFlagsData; var heroHeadSkin: String; var heroSkin: String; var itemProgress: Array<Dynamic>; var maxHealings: Int; var permanentItems: Array<Dynamic>; var story: { var counters: Dynamic; var npcs: Dynamic; }; var userId: Int; }; var options: Dynamic; var uniqId: String; }>(obj: T): Void {
        var var18: Array<String> = null;
        var var72: Int = 0;
        var var22: Dynamic = null;
        var objSteam: Dynamic = null;
        var var29: Dynamic = null;
        var var30: Dynamic = null;
        var controllerGc: GamePad = cast null;
        var var107: String = null;
        var u1: User = cast null;
        var u1UserId: Int = 0;
        var var116: Array<{ var investedCells: Int; var isUnlocked: Bool; var item: String; }> = null;
        var var120: Int = 0;
        var itemMetaItemProgress: Array<tool.ItemMetaManager.ItemProgress> = null;
        var var45: tool.ItemMetaManager.ItemProgress = cast null;
        var var46: { var investedCells: Int; var isUnlocked: Bool; var item: String; } = null;
        var var126: String = null;
        var var53: { var bossRuneActivated: Int; var deathMoney: Int; var flags: hxbit.EnumFlagsProxy.EnumFlagsData; var heroHeadSkin: String; var heroSkin: String; var itemProgress: Array<Dynamic>; var maxHealings: Int; var permanentItems: Array<Dynamic>; var story: { var counters: Dynamic; var npcs: Dynamic; }; var userId: Int; } = null;
        var var55: { var counters: Dynamic; var npcs: Dynamic; } = null;
        var opt: Options = cast null;
        var var149: Int = 0;
        var fields2: Array<String> = null;
        var f: String = null;
        try {
            var hasFullPackMod: String = "unkown";
            var runtimeCDBHash: String = Cdb.getCdbHashAtRuntime();
            hasFullPackMod = (runtimeCDBHash == "eab97bde2ab12e22be5c09c8ee7a91d7edd15eb01a800ce345973f62bac582ba" ? "false" : "true");
            obj.build = { git: GitVersion.HASH, branch: GitVersion.BRANCH, date: GitVersion.BUILD_DATE, dt: GitVersion.BUILD_DT, hasFullPackMod: hasFullPackMod, flags: GitVersion.BUILD_FLAGS, libs: GitVersion.LIBRARIES };
        } catch (var1:Dynamic) {
        }
        try {
            var u: Pkg_steam_User = Api.getUser();
            obj.steam = { lang: Api.getCurrentGameLanguage() };
            var activeMods: Array<haxe.Int64> = ([] : Array<haxe.Int64>);
            tool.mod.ModManager.instance.retrieveActivatedModsIDs(activeMods);
            if (activeMods.length > 0) {
                var18 = ([] : Array<String>);
                var72 = 0;
                while (true) {
                    if (var72 >= activeMods.length) {
                        break;
                    }
                    var22 = activeMods[var72];
                    var72++;
                    var18.push((cast (haxe.Int64.toStr(var22)) : String));
                    continue;
                }
                objSteam = (obj : Dynamic).steam;
                objSteam.activeMods = var18;
            }
        } catch (objSteam:Dynamic) {
        }
        try {
            obj.system = { name: Sys.systemName(), locale: hxd.System.get_lang(), date: { timestamp: Date.now().getTime(), locale: DateTools.format(Date.now(), "%Y-%m-%dT%H:%M:%S") }, programStart: { timestamp: tool.ErrorHandler.start.getTime(), locale: DateTools.format(tool.ErrorHandler.start, "%Y-%m-%dT%H:%M:%S") } };
            var parameter: Dynamic = sdl.GL.getParameter(7938);
            var29 = sdl.GL.getParameter(7936);
            var30 = sdl.GL.getParameter(7937);
            var parameter2: Dynamic = sdl.GL.getParameter(35724);
            (obj : Dynamic).system.gl = { version: parameter, vendor: var29, renderer: var30, glsl: parameter2 };
            if (Boot.ME != null && Boot.ME.controller != null && Boot.ME.controller.gc != null && Boot.ME.controller.gc.device != null) {
                controllerGc = Boot.ME.controller.gc;
                if (controllerGc.device == null) {
                    var107 = null;
                } else {
                    var107 = controllerGc.device.get_name();
                }
                (obj : Dynamic).system.gameController = { name: var107 };
            }
        } catch (parameter:Dynamic) {
        }
        try {
            if (Main.ME != null && Main.ME.user != null) {
                u1 = Main.ME.user;
                u1UserId = u1.userId;
                if (u1.itemMeta.itemProgress == null) {
                    var116 = null;
                } else {
                    var116 = ([] : Array<{ var investedCells: Int; var isUnlocked: Bool; var item: String; }>);
                    var120 = 0;
                    itemMetaItemProgress = cast u1.itemMeta.itemProgress;
                    while (true) {
                        if (var120 >= itemMetaItemProgress.length) {
                            break;
                        }
                        var45 = itemMetaItemProgress[var120];
                        var120++;
                        if (var45 == null) {
                            var46 = null;
                        } else {
                            var29 = Data.item.byId.get(var45.itemId);
                            if (var29 == null) {
                                var126 = null;
                            } else {
                                var126 = (cast (cast Data.item.byId : haxe.Constraints.IMap<Dynamic, Dynamic>).get(var45.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).id;
                            }
                            var46 = { item: var126, isUnlocked: var45.unlocked, investedCells: var45.investedCells };
                        }
                        var116.push(var46);
                        continue;
                    }
                }
                var53 = cast {};
                var53.userId = u1UserId;
                var53.itemProgress = var116;
                var53.permanentItems = u1.itemMeta.permanentItems;
                var53.bossRuneActivated = u1.bossRuneActivated;
                var53.flags = u1.flags;
                var53.deathMoney = u1.deathMoney;
                var53.maxHealings = u1.itemMeta.getHealingsCount();
                if (u1.story == null) {
                    var55 = null;
                } else {
                    var55 = tool.ErrorHandler.prepareStoryObject(u1.story);
                }
                var53.story = var55;
                var53.heroSkin = u1.heroSkin;
                var53.heroHeadSkin = u1.heroHeadSkin;
                obj.user = var53;
            }
        } catch (var29:Dynamic) {
        }
        try {
            if (Main.ME != null && Main.ME.options != null) {
                opt = Main.ME.options;
                obj.options = {};
                var149 = 0;
                fields2 = Reflect.fields(opt);
                while (true) {
                    if (var149 >= fields2.length) {
                        break;
                    }
                    f = fields2[var149];
                    var149++;
                    var30 = (obj : Dynamic).options;
                    Reflect.setField(var30, f, Reflect.field(opt, f));
                    continue;
                }
                obj.uniqId = opt.uniqId;
            }
        } catch (var30:Dynamic) {
        }
    }

    public static function prepareErrorReportObj(e: Dynamic, includeSave: Bool = false, isException: Bool = true): { var error: String; } {
        var var10: Array<Dynamic> = null;
        var var26: Int = 0;
        var exceptionStack2: Array<haxe.CallStack.StackItem> = null;
        var var17: haxe.CallStack.StackItem = cast null;
        var var7: Dynamic = null;
        var var35: Array<Dynamic> = null;
        var var36: Int = 0;
        var callStack2: Array<haxe.CallStack.StackItem> = null;
        var var40: haxe.CallStack.StackItem = cast null;
        var var23: String = null;
        var stack: Array<Dynamic> = null;
        try {
            if (isException) {
                var10 = [];
                var26 = 0;
                exceptionStack2 = haxe.CallStack.exceptionStack();
                while (true) {
                    if (var26 >= exceptionStack2.length) {
                        break;
                    }
                    var17 = exceptionStack2[var26];
                    var26++;
                    var7 = tool.ErrorHandler.stackItemToObj(var17);
                    var10.push(var7);
                    continue;
                }
                stack = var10;
            } else {
                var35 = [];
                var36 = 0;
                callStack2 = haxe.CallStack.callStack();
                while (true) {
                    if (var36 >= callStack2.length) {
                        break;
                    }
                    var40 = callStack2[var36];
                    var36++;
                    var7 = tool.ErrorHandler.stackItemToObj(var40);
                    var35.push(var7);
                    continue;
                }
                stack = var35;
            }
        } catch (var7:Dynamic) {
        }
        var output: Dynamic = tool.log.LogUtils.getOutput(tool.log.BufferedFileOutput);
        var bufferedLogOutput: tool.log.BufferedFileOutput = output;
        var log: String = "";
        if (bufferedLogOutput != null) {
            log = bufferedLogOutput.getLogs();
        }
        try {
            var23 = Std.string(e);
        } catch (output:Dynamic) {
            var23 = "?????";
        }
        var obj: { var error: String; var log: String; var stack: Array<Dynamic>; } = { error: var23, stack: stack, log: log };
        if (includeSave) {
            tool.ErrorHandler.addSave(cast obj);
        }
        tool.ErrorHandler.prepareCommonObj(cast obj);
        tool.ErrorHandler.prepareGameObj(cast obj);
        return obj;
    }

    public static function addSave<T:{ var saveBytes64: String; }>(obj: T): Void {
        var bytes: haxe.io.Bytes = cast null;
        try {
            var exists2: Bool = tool.File.exists(tool.Save.fileName(null));
            if (exists2) {
                bytes = tool.File.getBytes(tool.Save.fileName(null));
                obj.saveBytes64 = haxe.crypto.Base64.encode(bytes);
            }
        } catch (var1:Dynamic) {
        }
    }

    public static function sendReport(obj: Dynamic): Void {
        var errorHandlerTotalSent: Int = tool.ErrorHandler.totalSent;
        if (errorHandlerTotalSent > 15) {
            return;
        }
        if (obj == null) {
            obj = { error: "sendReport error: null object", nullError: true };
        }
        var dat: String = haxe.format.JsonPrinter.print(obj, null, null);
        var dat64: String = haxe.crypto.Base64.encode(haxe.io.Bytes.ofString(dat, null));
        var sign: String = haxe.crypto.Sha1.encode(dat64);
        var baseUrl: String = "https://dead-cells.com";
        var var25: Int = 0;
        var signBytes: hl.Bytes = (@:privateAccess sign.bytes);
        var var18: hl.Ref<Int> = new hl.Ref(var25);
        var string: String = (@:privateAccess String.__alloc__((@:privateAccess signBytes.urlEncode(var18)), var25));
        var h: CustomHttp = new CustomHttp('$baseUrl/collect?sign=$string');
        h.setHeader("User-Agent", "Dead-Cells ErrorHandler");
        h.setHeader("X-Encoding", "base64");
        h.setPostData(dat64);
        try {
            h.request(true);
        } catch (var5:Dynamic) {
        }
        tool.ErrorHandler.totalSent++;
    }

    public static function reportError(e: Dynamic, inclSave: Bool = false, isException: Bool = true): Void {
        var obj: Dynamic = null;
        var var10: Dynamic = null;
        try {
            obj = tool.ErrorHandler.prepareErrorReportObj(e, inclSave, isException);
        } catch (var6:Dynamic) {
            var10 = null;
            obj = null;
        }
        try {
            if (obj == null) {
                obj = { error: Std.string(e) };
            }
        } catch (var10:Dynamic) {
        }
        if (obj != null) {
            obj.catched = true;
        }
        tool.ErrorHandler.sendReport(obj);
    }

    public static function init(): Void {
        var report: ((Dynamic) -> Void) = __anon_34847;
        hxd.System.reportError = report;
    }

    public static function __anon_34847(e: Dynamic): Void {
        var obj: { var error: String; } = null;
        var var16: String = null;
        var err: String = null;
        var wDisplayMode: Int;
        var output: Dynamic = tool.log.LogUtils.getOutput(tool.log.BufferedFileOutput);
        var bufferedOutput: tool.log.BufferedFileOutput = output;
        if (bufferedOutput != null) {
            bufferedOutput.saveLogs();
        }
        var stack: String = haxe.CallStack.toString(haxe.CallStack.exceptionStack());
        var inclSave: Bool = tool.ErrorHandler.shouldIncludeSave(e);
        try {
            obj = tool.ErrorHandler.prepareErrorReportObj(e, inclSave, true);
        } catch (output:Dynamic) {
            obj = null;
        }
        try {
            if (obj == null) {
                obj = { error: Std.string(e) };
            }
        } catch (var13:Dynamic) {
        }
        tool.ErrorHandler.sendReport(cast obj);
        try {
            var16 = Std.string(e);
            err = var16;
        } catch (var15:Dynamic) {
            var16 = "????";
            err = "????";
        }
        Sys.println(var16 + stack);
        for (w in sdl.Window.windows) {
            wDisplayMode = w.displayMode;
            switch (wDisplayMode) {
                case 0, 2:
                default:
                    w.set_displayMode(0);
            }
        }
        try {
            Native.n34076_set_relative_mouse_mode(false);
        } catch (var23:Dynamic) {
        }
        var f: hl.UI.WinLog = new hl.UI.WinLog("Uncaught Exception", 500, 400);
        var str: String = err + "\n" + stack;
        var activeMods: Array<haxe.Int64> = ([] : Array<haxe.Int64>);
        tool.mod.ModManager.instance.retrieveActivatedModsIDs(activeMods);
        if (activeMods.length > 0) {
            str = "This error may be due to one of the mods currently enabled.\n\n" + str;
        }
        f.setTextContent(str);
        var but: hl.UI.Button = new hl.UI.Button(f, "Exit");
        but.onClick = () -> hxd.System.exit();
        while ((cast hl.UI.loop(true) : Int) != 2) {
            hxd.System.timeoutTick();
        }
        f.destroy();
    }
}

@:native("tool._ErrorHandler.CustomHttp")
class CustomHttp extends sys.Http {
    public function new(url: String) {
        super(url);
    }

    public override function readHttpResponse(api: haxe.io.Output, sock: sys.net.Socket): Void {
    }
}
