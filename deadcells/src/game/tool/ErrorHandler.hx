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
        var info: { var current: Bool; var isSecret: Bool; var kind: String; var lastHeroCX: Int; var lastHeroCY: Int; var seed: Int; } = null;
        var result: Array<{ var current: Bool; var isSecret: Bool; var kind: String; var lastHeroCX: Int; var lastHeroCY: Int; var seed: Int; }> = ([] : Array<{ var current: Bool; var isSecret: Bool; var kind: String; var lastHeroCX: Int; var lastHeroCY: Int; var seed: Int; }>);
        for (lvl in g.subLevels) {
            try {
                info = { current: lvl == g.curLevel, seed: lvl.map.seed, kind: lvl.map.id, isSecret: lvl.isSecret, lastHeroCX: lvl.lastHeroCX, lastHeroCY: lvl.lastHeroCY };
            } catch (var9:Dynamic) {
                info = null;
            }
            result.push(info);
        }
        return result;
    }

    public static function stackItemToObj(s: haxe.CallStack.StackItem): Dynamic {
        if (s == null) {
            return null;
        }
        var meth: String;
        var cname: String;
        switch (s) {
            case CFunction:
                return { type: "CFunction" };
            case Module(m):
                return { module: m };
            case FilePos(s1, file, line, _):
                switch (s1) {
                    case Method(cname, meth):
                        return { cname: cname, method: meth, file: file, line: line };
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

    public static function prepareGameObj<T:{ var hero: { var actives: Array<DynElem>; var cells: Int; var destroyed: Bool; var healings: Int; var inventory: Array<DynElem>; var life: Int; var maxLife: Int; var tierBrutality: Int; var tierFinesse: Int; var tierSurvival: Int; var weapons: Array<DynElem>; }; var game: { var curLevel: Array<DynElem>; var custom: CustomGameData; var gameTimeS: Float; var isTwitch: Bool; var money: Int; var seed: Int; }; }>(obj: T): Void {
        var h: en.Hero = cast null;
        var weaponItems: Array<String>;
        var inventoryNbWeapons: Int;
        var item: tool.InventItem = cast null;
        var itemKind: tool.InventItemKind = cast null;
        var enumIndex: Int;
        var push: String;
        var activeItems: Array<String>;
        var inventoryNbActives: Int;
        var itemKind2: tool.InventItemKind = cast null;
        var enumIndex2: Int;
        var healBB: tool.mainSkills.blackboards.HealBlackBoard = cast null;
        var hDestroyed: Bool;
        var hSurvivalTier: Int;
        var hBrutalityTier: Int;
        var hTacticTier: Int;
        var hLife: Int;
        var hMaxLife: Int;
        var healBBHealings: Int;
        var hCells: Int;
        var list: Array<{ var affixes: Array<DynElem>; var ammo: Int; var itemLevel: Int; var kind: String; var posID: Int; }> = null;
        var n: Int;
        var inventoryItems: Array<tool.InventItem>;
        var inventoryItem: tool.InventItem = cast null;
        var info: { var affixes: Array<DynElem>; var ammo: Int; var itemLevel: Int; var kind: String; var posID: Int; } = null;
        var string: String;
        var ammo2: Int;
        var list2: Array<String>;
        var n2: Int;
        var affixes2: Array<String>;
        var affixe: String;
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
                        enumIndex = Type.enumIndex(itemKind);
                        push = switch (itemKind) {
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
                        weaponItems.push(push);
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
                        enumIndex2 = Type.enumIndex(itemKind2);
                        push = switch (itemKind2) {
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
                        activeItems.push(push);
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
                    list = ([] : Array<{ var affixes: Array<DynElem>; var ammo: Int; var itemLevel: Int; var kind: String; var posID: Int; }>);
                    n = 0;
                    inventoryItems = cast h.inventory.items;
                    while (true) {
                        if (n >= inventoryItems.length) {
                            break;
                        }
                        inventoryItem = inventoryItems[n];
                        n++;
                        if (inventoryItem == null) {
                            info = null;
                        } else {
                            string = Std.string(inventoryItem.kind);
                            ammo2 = inventoryItem.ammo;
                            if (inventoryItem.affixes == null) {
                                list2 = null;
                            } else {
                                list2 = ([] : Array<String>);
                                n2 = 0;
                                affixes2 = cast inventoryItem.affixes;
                                while (true) {
                                    if (n2 >= affixes2.length) {
                                        break;
                                    }
                                    affixe = affixes2[n2];
                                    n2++;
                                    list2.push(affixe);
                                    continue;
                                }
                            }
                            info = { kind: string, ammo: ammo2, affixes: (cast list2), itemLevel: inventoryItem.getAdjustedItemLevel(), posID: inventoryItem.posID };
                        }
                        list.push(info);
                        continue;
                    }
                } else {
                    list = null;
                }
                obj.hero = { destroyed: hDestroyed, tierSurvival: hSurvivalTier, tierBrutality: hBrutalityTier, tierFinesse: hTacticTier, life: hLife, maxLife: hMaxLife, healings: healBBHealings, cells: hCells, inventory: (cast list), weapons: (cast weaponItems), actives: (cast activeItems) };
            }
        } catch (var1:Dynamic) {
        }
        try {
            if (Main.ME != null && Main.ME.user != null && Main.ME.user.game != null) {
                g = Main.ME.user.game;
                obj.game = { seed: g.data.gameSeed, gameTimeS: g.data.gameTimeS, money: g.data.money, curLevel: (cast tool.ErrorHandler.tryGetLevelData(g)), isTwitch: g.data._twitchMode, custom: g.data.cgData };
            }
        } catch (var43:Dynamic) {
        }
    }

    public static function prepareStoryObject(story: tool.StoryManager): { var counters: Dynamic; var npcs: Dynamic; } {
        var obj: { var counters: Dynamic; var npcs: Dynamic; } = { counters: {}, npcs: {} };
        if (story.counters != null) {
            var k: { function hasNext(): Bool; function next(): String; } = story.counters.keys();
            while (k.hasNext()) {
                var k1: String;
                k1 = k.next();
                Reflect.setField(obj.counters, k1, story.counters.get(k1));
            }
        }
        if (story.npcProgresses != null) {
            var k2: { function hasNext(): Bool; function next(): NpcId; } = story.npcProgresses.keys();
            while (k2.hasNext()) {
                var k3: NpcId;
                k3 = k2.next();
                Reflect.setField(obj.npcs, Std.string(k3), story.npcProgresses.get(k3));
            }
        }
        return obj;
    }

    public static function prepareCommonObj<T:{ var build: { var branch: String; var date: String; var dt: String; var flags: Array<String>; var git: String; var hasFullPackMod: String; var libs: Dynamic; }; var steam: { var lang: String; }; var system: { var date: { var locale: String; var timestamp: Float; }; var locale: String; var name: String; var programStart: { var locale: String; var timestamp: Float; }; }; var user: { var bossRuneActivated: Int; var deathMoney: Int; var flags: hxbit.EnumFlagsProxy<UserFlag>; var heroHeadSkin: String; var heroSkin: String; var itemProgress: Array<DynElem>; var maxHealings: Int; var permanentItems: Array<DynElem>; var story: { var counters: Dynamic; var npcs: Dynamic; }; var userId: Int; }; var options: Dynamic; var uniqId: String; }>(obj: T): Void {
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
                var ids: Array<String> = [for (modId in activeMods) haxe.Int64.toStr(modId)];
                (obj : Dynamic).steam.activeMods = ids;
            }
        } catch (var2:Dynamic) {
        }
        try {
            obj.system = { name: Sys.systemName(), locale: hxd.System.get_lang(), date: { timestamp: Date.now().getTime(), locale: DateTools.format(Date.now(), "%Y-%m-%dT%H:%M:%S") }, programStart: { timestamp: tool.ErrorHandler.start.getTime(), locale: DateTools.format(tool.ErrorHandler.start, "%Y-%m-%dT%H:%M:%S") } };
            var parameter: Dynamic = sdl.GL.getParameter(7938);
            var vendor: Dynamic = sdl.GL.getParameter(7936);
            var renderer: Dynamic = sdl.GL.getParameter(7937);
            var parameter2: Dynamic = sdl.GL.getParameter(35724);
            (obj : Dynamic).system.gl = { version: parameter, vendor: vendor, renderer: renderer, glsl: parameter2 };
            if (Boot.ME != null && Boot.ME.controller != null && Boot.ME.controller.gc != null && Boot.ME.controller.gc.device != null) {
                var controllerGc: GamePad = Boot.ME.controller.gc;
                var deviceName: String;
                if (controllerGc.device == null) {
                    deviceName = null;
                } else {
                    deviceName = controllerGc.device.get_name();
                }
                (obj : Dynamic).system.gameController = { name: deviceName };
            }
        } catch (var3:Dynamic) {
        }
        try {
            if (Main.ME != null && Main.ME.user != null) {
                var u1: User = Main.ME.user;
                var u1UserId: Int = u1.userId;
                var progress: Array<{ var investedCells: Int; var isUnlocked: Bool; var item: String; }> = (u1.itemMeta.itemProgress == null ? null : [for (p in (cast u1.itemMeta.itemProgress : Array<tool.ItemMetaManager.ItemProgress>)) (p == null ? null : { item: ((cast Data.item.byId.get(p.itemId) : Rows.ItemRow2) == null ? null : (Data.item.byId : haxe.Constraints.IMap<String, Rows.ItemRow2>).get(p.itemId).id), isUnlocked: p.unlocked, investedCells: p.investedCells })]);
                obj.user = cast { userId: u1UserId, itemProgress: progress, permanentItems: u1.itemMeta.permanentItems, bossRuneActivated: u1.bossRuneActivated, flags: u1.flags, deathMoney: u1.deathMoney, maxHealings: u1.itemMeta.getHealingsCount(), story: (u1.story == null ? null : tool.ErrorHandler.prepareStoryObject(u1.story)), heroSkin: u1.heroSkin, heroHeadSkin: u1.heroHeadSkin };
            }
        } catch (var4:Dynamic) {
        }
        try {
            if (Main.ME != null && Main.ME.options != null) {
                var opt: Options = Main.ME.options;
                obj.options = {};
                for (field in Reflect.fields(opt)) {
                    Reflect.setField((obj : Dynamic).options, field, Reflect.field(opt, field));
                }
                obj.uniqId = opt.uniqId;
            }
        } catch (var5:Dynamic) {
        }
    }

    public static function prepareErrorReportObj(e: Dynamic, includeSave: Bool = false, isException: Bool = true): { var error: String; } {
        var stack: Array<Dynamic> = null;
        try {
            if (isException) {
                stack = haxe.CallStack.exceptionStack().map(tool.ErrorHandler.stackItemToObj);
            } else {
                stack = haxe.CallStack.callStack().map(tool.ErrorHandler.stackItemToObj);
            }
        } catch (e1:Dynamic) {
        }
        var bufferedLogOutput: tool.log.BufferedFileOutput = (cast tool.log.LogUtils.getOutput(tool.log.BufferedFileOutput) : tool.log.BufferedFileOutput);
        var log: String = "";
        if (bufferedLogOutput != null) {
            log = bufferedLogOutput.getLogs();
        }
        var str: String = try Std.string(e) catch (e2:Dynamic) "?????";
        var obj: { var error: String; var log: String; var stack: Array<Dynamic>; } = { error: str, stack: stack, log: log };
        if (includeSave) {
            tool.ErrorHandler.addSave((obj : Dynamic));
        }
        tool.ErrorHandler.prepareCommonObj((obj : Dynamic));
        tool.ErrorHandler.prepareGameObj((obj : Dynamic));
        var report: Dynamic;
        report = obj;
        return report;
    }

    public static function addSave<T:{ var saveBytes64: String; }>(obj: T): Void {
        try {
            if (tool.File.exists(tool.Save.fileName(null))) {
                var bytes = tool.File.getBytes(tool.Save.fileName(null));
                obj.saveBytes64 = haxe.crypto.Base64.encode(bytes);
            }
        } catch (var1:Dynamic) {
        }
    }

    public static function sendReport(obj: Dynamic): Void {
#if deadcells_no_telemetry
        return;
#end
        if (tool.ErrorHandler.totalSent > 15) {
            return;
        }
        if (obj == null) {
            obj = { error: "sendReport error: null object", nullError: true };
        }
        var dat: String = haxe.format.JsonPrinter.print(obj, null, null);
        var dat64: String = haxe.crypto.Base64.encode(haxe.io.Bytes.ofString(dat, null));
        var sign: String = haxe.crypto.Sha1.encode(dat64);
        var baseUrl: String = "https://dead-cells.com";
        var n: Int = 0;
        var signBytes: hl.Bytes = (@:privateAccess sign.bytes);
        var ref: hl.Ref<Int> = new hl.Ref(n);
        var string: String = (@:privateAccess String.__alloc__((@:privateAccess signBytes.urlEncode(ref)), n));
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
        var obj: Dynamic = try {
            tool.ErrorHandler.prepareErrorReportObj(e, inclSave, isException);
        } catch (_:Dynamic) {
            null;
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
        var report: ((Dynamic) -> Void) = function(e: Dynamic): Void {
            var obj: { var error: String; } = null;
            var str2: String = null;
            var err: String = null;
            var wDisplayMode: sdl.Window.DisplayMode;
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
                str2 = Std.string(e);
                err = str2;
            } catch (var15:Dynamic) {
                str2 = "????";
                err = "????";
            }
            Sys.println(str2 + stack);
            for (w in sdl.Window.windows) {
                wDisplayMode = w.displayMode;
                switch (wDisplayMode) {
                    case Windowed, Borderless:
                    default:
                        w.displayMode = Windowed;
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
        };
        hxd.System.reportError = report;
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
