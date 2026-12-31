// This file has been completely decompiled.
package ui;
import Options;

import ui.Confirmation;
import ui.HUD;
import ui.PerkSelect;
import pr.TitleScreen;
import ui.Window;
import libs.heaps.GamePad;
import libs.heaps.slib.AnimManager;
import libs.misc.Lib;
import steam.Api;
import steam.UID.UID;
import steam.User as Pkg_steam_User;
import ui.Process;
import tool.Cooldown.Weapon;
import en.Active;
import tool.Cooldown.__ClosureCtx_23782;

class Console extends h2d.Console {
    public static var ME: ui.Console;
    public static var HIDE_UI: String = "hideUI";
    public static var HIDE_DEBUG: String = "hideDebug";
    public static var HIDE_CONSOLE: String = "hideConsole";
    public static var VP: String = "vp";

    public var flags: haxe.ds.StringMap<Dynamic>;
    public var logBuffer: tool.RingBuffer;

    public function new() {
        super(Assets.font12, null);
        this.flags = new haxe.ds.StringMap<Dynamic>();
        Main.ME.root.addChildAt(this, Const.ROOT_DP_DEBUG);
        ui.Console.ME = this;
        this.logBuffer = new tool.RingBuffer(100);
        super.addCommand("cls", "Clear log", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(): Void { this.logTxt.set_text(""); });
        super.addCommand("gpu", "Show GPU infos", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function() {
        this.log("GL Version: " + Std.string(sdl.GL.getParameter(7938)), null);
        this.log("GLSL Version: " + Std.string(sdl.GL.getParameter(35724)), null);
        this.log("GL Renderer: " + Std.string(sdl.GL.getParameter(7937)), null);
        this.log("SDL Devices: " + sdl.Sdl.getDevices().join(" || "), null);
    });
        super.addCommand("pad", "Show controller infos", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function() {
        var name2: String;
        if (Boot.ME.controller.activeGamepads.length <= 0) {
            this.log("No game controller detected", null);
        } else {
            var controllerGc: GamePad = Boot.ME.controller.gc;
            if (controllerGc.device == null) {
                name2 = null;
            } else {
                name2 = controllerGc.device.get_name();
            }
            this.log("Controller used: " + name2, null);
        }
    });
        this.flags.set(ui.Console.HIDE_DEBUG, true);
        super.addCommand("memorydump", "Create memory dump file", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), () -> hl.Gc.dumpMemory(null));
        super.addCommand("toggleUI", "Toggle all UI", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function() {
        var n: Null<Int>;
        var hideUi: String = ui.Console.HIDE_UI;
        if (this.flags.exists(hideUi)) {
            this.flags.remove(hideUi);
        } else {
            this.flags.set(hideUi, true);
        }
        this.updateUIVisibility();
        var str: String = (this.flags.exists(ui.Console.HIDE_UI) ? "OFF" : "ON");
        if (this.flags.exists(ui.Console.HIDE_UI)) {
            n = 16711680;
        } else {
            n = 65280;
        }
        this.log("UI " + str, n);
    });
        super.addCommand("flags", "List flags", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function() {
        this.log("Current flags:", null);
        var k: { function hasNext(): Bool; function next(): String; } = this.flags.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            this.log("  " + k1, null);
        }
    });
        super.addCommand("inv", "Print inventory", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function() {
        var enumParam: String;
        var tierColor: Int;
        var tier: { var color: Int; var icon: Rows.ItemRowIcon; var id: String; };
        var options: Options;
        var options2: Options;
        if (pr.Game.ME == null) {
            return;
        }
        this.log(pr.Game.ME.hero.inventory.items.length + " item(s)", null);
        for (i in pr.Game.ME.hero.inventory.items) {
            var str2: String = " -> " + Std.string(i);
            if (i._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iKind: tool.InventItemKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam91):
                        enumParam = enumParam91;
                    case Active(enumParam92):
                        enumParam = enumParam92;
                    case Talisman(enumParam93):
                        enumParam = enumParam93;
                    case BagItem(enumParam94):
                        enumParam = enumParam94;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam95):
                        enumParam = enumParam95;
                    case PreciousLoot(enumParam96):
                        enumParam = enumParam96;
                    case Meta(enumParam97):
                        enumParam = enumParam97;
                    case Perk(enumParam98):
                        enumParam = enumParam98;
                    case Skin(enumParam99):
                        enumParam = enumParam99;
                    case Head(enumParam100):
                        enumParam = enumParam100;
                    case Aspect(enumParam101):
                        enumParam = enumParam101;
                    case BossRushStatueUnlock(enumParam102):
                        enumParam = enumParam102;
                }
                i._itemData = dataItem.byId.get(enumParam);
            }
            if (i._itemData.tier1 == null) {
                tierColor = 11648214;
            } else {
                if (i._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind2: tool.InventItemKind = i.kind;
                    switch (iKind2) {
                        case Weapon(enumParam103):
                            enumParam = enumParam103;
                        case Active(enumParam104):
                            enumParam = enumParam104;
                        case Talisman(enumParam105):
                            enumParam = enumParam105;
                        case BagItem(enumParam106):
                            enumParam = enumParam106;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam107):
                            enumParam = enumParam107;
                        case PreciousLoot(enumParam108):
                            enumParam = enumParam108;
                        case Meta(enumParam109):
                            enumParam = enumParam109;
                        case Perk(enumParam110):
                            enumParam = enumParam110;
                        case Skin(enumParam111):
                            enumParam = enumParam111;
                        case Head(enumParam112):
                            enumParam = enumParam112;
                        case Aspect(enumParam113):
                            enumParam = enumParam113;
                        case BossRushStatueUnlock(enumParam114):
                            enumParam = enumParam114;
                    }
                    i._itemData = dataItem2.byId.get(enumParam);
                }
                tier = (i._itemData : Data.Item).tier1;
                if (Main.ME == null) {
                    options = null;
                } else {
                    options = Main.ME.options;
                }
                if (options != null) {
                    if (Main.ME == null) {
                        options2 = null;
                    } else {
                        options2 = Main.ME.options;
                    }
                    tierColor = options2.getTierColor(tier.id);
                } else {
                    tierColor = tier.color;
                }
            }
            this.log(str2, tierColor);
        }
    });
        super.addCommand("gif", "to set the game for the Gifs", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function() {
        var n: Null<Int>;
        var v: Bool = !this.flags.exists(ui.Console.HIDE_UI);
        this.flags.set(ui.Console.VP, v);
        this.flags.set("nofx", v);
        this.flags.set(ui.Console.HIDE_DEBUG, v);
        this.flags.set(ui.Console.HIDE_UI, v);
        this.updateUIVisibility();
        var str3: String = (this.flags.exists(ui.Console.HIDE_UI) ? "OFF" : "ON");
        if (this.flags.exists(ui.Console.HIDE_UI)) {
            n = 16711680;
        } else {
            n = 65280;
        }
        this.log("UI " + str3, n);
    });
        super.addCommand("market", "to set the game for market", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function() {
        var v: Bool = !this.flags.exists("NoStatusIcon");
        this.flags.set("hideCineBars", v);
        this.flags.set("noVignette", v);
        this.flags.set("lightTip", v);
        this.flags.set("NoPopText", v);
        this.flags.set("NoStatusIcon", v);
        this.updateUIVisibility();
        if (pr.Game.ME != null && pr.Game.ME.hero.awake) {
            if (v) {
                var heroCd: tool.Cooldown = pr.Game.ME.hero.cd;
                heroCd._setF(765460480, 99999.0 * pr.Game.ME.hero.cd.baseFps, false);
            } else {
                var heroCd2: tool.Cooldown = pr.Game.ME.hero.cd;
                heroCd2._unsetK(765460480);
            }
        }
        this.log("market mode" + (v ? " ON" : " OFF"), null);
    });
        super.addCommand("version", "Print library versions", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), () -> this.log("" + "Generated by Haxe 4.0.2" + " - HL " + "1.10.0" + " - castle " + "1.6.1" + " - heaps " + "1.5.0" + " - hxbit " + "1.5.0" + " - hlsdl " + "1.10.0" + " - hlopenal " + "1.5.0" + " - hlsteam " + "1.0.0", null));
        super.addCommand("rtprofile", "toggle realtime frame profiler", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), () -> tool.DebugScrollingGraph.toggle());
#if !deadcells_no_steam
        super.addCommand("steam", "Show Steam User infos", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function() {
        var u: Pkg_steam_User = Api.getUser();
        this.log('Steam User: ${u.get_name()} (${(u.uid : UID).toString()})', null);
    });
#end
        super.addCommand("lockItem", "lock one item away", [{ name: "id", t: h2d.Console.ConsoleArg.AString, opt: false }], function(id: String) {
        var item: String = null;
        for (i in (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>)) {
            if (i.id == id) {
                item = i.id;
                break;
            }
        }
        if (item == null) {
            this.logError("Item " + id + " doesn't exist or already locked.");
        }
        pr.Game.ME.user.itemMeta.unrevealItem(item);
        this.log("Item " + id + " locked.", null);
    });
#if deadcells_debug_console
        this.activateDebug();
#else
        if (Main.ME.options.debug != null) {
            this.activateDebug();
        }
#end
        var t1: ((Dynamic, ?haxe.PosInfos) -> Void) = haxe.Log.trace;
        Lib.redirectTracesToH2dConsole(this);
        var t2: ((Dynamic, ?haxe.PosInfos) -> Void) = haxe.Log.trace;
        haxe.Log.trace = (v, ?i) -> t1(v, i);
    }

    public override function onEvent(e: hxd.Event): Void {
        var enumIndex: Int = Type.enumIndex(e.kind);
        switch (enumIndex) {
            case 8:
                if (!this.bg.visible && e.keyCode == 112 && hxd.Key.isDown(17) && hxd.Key.isDown(16)) {
                    super.show();
                }
            case 11:
            default:
                super.onEvent(e);
        }
    }

    public override function log(text: String, ?color: Int): Void {
#if deadcells_debug_console
        super.log(text, color);
#end
    }

    public function logError(e: Dynamic): Void {
        var str: String = (e == null ? null : Std.string(e));
        this.log(str, 16711680);
        h2d.Console.HIDE_LOG_TIMEOUT = 9999.0;
    }

    public function updateUIVisibility(): Void {
        for (w in Window.ALL) {
            w.root.set_visible(!this.flags.exists(ui.Console.HIDE_UI));
        }
        if (pr.Game.ME != null && pr.Game.ME.log != null) {
            pr.Game.ME.log.root.set_visible(!this.flags.exists(ui.Console.HIDE_UI));
        }
        super.set_visible(!this.flags.exists(ui.Console.HIDE_UI) && !this.flags.exists(ui.Console.HIDE_CONSOLE));
    }

    public function activateDebug(): Void {
        super.addCommand("save", "Save", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function():Void { Main.ME.writeSave(); });
        super.addCommand("load", "Load", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), () -> Main.ME.launchGame(LaunchMode.LoadSave, null, null));
        super.addCommand("goto", "Set Hero position", ([{ name: "cx", t: h2d.Console.ConsoleArg.AInt }, { name: "cy", t: h2d.Console.ConsoleArg.AInt }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(cx: Int, cy: Int): Void {
            if (pr.Game.ME != null && pr.Game.ME.hero.awake) {
                pr.Game.ME.hero.cx = cx;
                pr.Game.ME.hero.cy = cy;
            }
        });
        super.addCommand("gold", "Add Hero money ", ([{ name: "n", t: h2d.Console.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(n: Null<Int>): Void {
            if (pr.Game.ME != null) {
                if (n == null) {
                    pr.Game.ME.hero.addMoney(10000000, true);
                } else {
                    pr.Game.ME.hero.addMoney(cast(n, Int), true);
                }
            }
        });
        super.addCommand("debt", "Add Hero debt ", ([{ name: "n", t: h2d.Console.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(n: Null<Int>): Void {
            if (pr.Game.ME != null) {
                if (n == null) {
                    pr.Game.ME.hero.addDebt(10000000, true);
                } else {
                    pr.Game.ME.hero.addDebt(cast(n, Int), true);
                }
            }
        });
        super.addCommand("cells", "Add cells", ([{ name: "n", t: h2d.Console.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(n: Null<Int>) {
            if (pr.Game.ME != null) {
                var hero2: en.Hero = pr.Game.ME.hero;
                hero2.addCells(n == null ? 500 : cast(n, Int), true);
                this.log(pr.Game.ME.hero.cells + " cells", 16757504);
            }
        });
        super.addAlias("c", "cells");
        super.addAlias("cell", "cells");
#if !deadcells_debug_console
        // Needs `options.debug`, which only a debug options file provides.
        super.addCommand("game", "Starts a game with a specific seed", ([{ name: "seed", t: h2d.Console.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(seed: Null<Int>): Void {
            Main.ME.options.debug.seed = seed;
            Main.ME.options.save();
            Main.ME.launchGame(LaunchMode.Debug(Main.ME.options.debug.resetUser == true, false, false), null, null);
        });
#end
        super.addCommand("resetBuild", "Reset tiers/itemLevels/affixes", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function() {
            var enumParam: String;
            var itemData: Rows.ItemRow2;
            var itemData2: Rows.ItemRow2;
            if (pr.Game.ME == null) {
                return;
            }
            var h: en.Hero = pr.Game.ME.hero;
            this.runCommand("/t 1");
            this.runCommand("/il 1");
            for (i in h.inventory.items) {
                if (i._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind: tool.InventItemKind = i.kind;
                    switch (iKind) {
                        case Weapon(enumParam107):
                            enumParam = enumParam107;
                        case Active(enumParam108):
                            enumParam = enumParam108;
                        case Talisman(enumParam109):
                            enumParam = enumParam109;
                        case BagItem(enumParam110):
                            enumParam = enumParam110;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam111):
                            enumParam = enumParam111;
                        case PreciousLoot(enumParam112):
                            enumParam = enumParam112;
                        case Meta(enumParam113):
                            enumParam = enumParam113;
                        case Perk(enumParam114):
                            enumParam = enumParam114;
                        case Skin(enumParam115):
                            enumParam = enumParam115;
                        case Head(enumParam116):
                            enumParam = enumParam116;
                        case Aspect(enumParam117):
                            enumParam = enumParam117;
                        case BossRushStatueUnlock(enumParam118):
                            enumParam = enumParam118;
                    }
                    i._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast i._itemData);
                var flag: Bool;
                if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
                    if (i._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind2: tool.InventItemKind = i.kind;
                        switch (iKind2) {
                            case Weapon(enumParam119):
                                enumParam = enumParam119;
                            case Active(enumParam120):
                                enumParam = enumParam120;
                            case Talisman(enumParam121):
                                enumParam = enumParam121;
                            case BagItem(enumParam122):
                                enumParam = enumParam122;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam123):
                                enumParam = enumParam123;
                            case PreciousLoot(enumParam124):
                                enumParam = enumParam124;
                            case Meta(enumParam125):
                                enumParam = enumParam125;
                            case Perk(enumParam126):
                                enumParam = enumParam126;
                            case Skin(enumParam127):
                                enumParam = enumParam127;
                            case Head(enumParam128):
                                enumParam = enumParam128;
                            case Aspect(enumParam129):
                                enumParam = enumParam129;
                            case BossRushStatueUnlock(enumParam130):
                                enumParam = enumParam130;
                        }
                        i._itemData = dataItem2.byId.get(enumParam);
                    }
                    itemData2 = (cast i._itemData);
                    flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
                } else {
                    flag = true;
                }
                var flag2: Bool;
                if (!flag) {
                    if (i._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind3: tool.InventItemKind = i.kind;
                        switch (iKind3) {
                            case Weapon(enumParam131):
                                enumParam = enumParam131;
                            case Active(enumParam132):
                                enumParam = enumParam132;
                            case Talisman(enumParam133):
                                enumParam = enumParam133;
                            case BagItem(enumParam134):
                                enumParam = enumParam134;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam135):
                                enumParam = enumParam135;
                            case PreciousLoot(enumParam136):
                                enumParam = enumParam136;
                            case Meta(enumParam137):
                                enumParam = enumParam137;
                            case Perk(enumParam138):
                                enumParam = enumParam138;
                            case Skin(enumParam139):
                                enumParam = enumParam139;
                            case Head(enumParam140):
                                enumParam = enumParam140;
                            case Aspect(enumParam141):
                                enumParam = enumParam141;
                            case BossRushStatueUnlock(enumParam142):
                                enumParam = enumParam142;
                        }
                        i._itemData = dataItem3.byId.get(enumParam);
                    }
                    flag2 = i._itemData.group == 7;
                } else {
                    flag2 = true;
                }
                if (flag2) {
                    i.clearAffixes();
                }
            }
            h.onEquipedItemsChange(true);
        });
        super.addAlias("rb", "resetBuild");
        super.addCommand("tiers", "Set hero tiers", ([{ name: "b", t: h2d.Console.ConsoleArg.AInt }, { name: "t", t: h2d.Console.ConsoleArg.AInt, opt: true }, { name: "s", t: h2d.Console.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(b: Int, t: Null<Int>, s: Null<Int>): Void {
            if (pr.Game.ME == null) {
                return;
            }
            var h: en.Hero = pr.Game.ME.hero;
            h.inventory.removeAll("BrutalityUp");
            var i: Int = 0;
            var n2: Int = b - 1;
            while (i < n2) {
                i++;
                h.inventory.add(tool.InventItem.fromItem("BrutalityUp", null));
            }
            if (s == null) {
                s = b;
            }
            h.inventory.removeAll("SurvivalUp");
            var i = 0;
            var n3: Int = cast(s, Int) - 1;
            while (i < n3) {
                i++;
                h.inventory.add(tool.InventItem.fromItem("SurvivalUp", null));
            }
            if (t == null) {
                t = b;
            }
            h.inventory.removeAll("TacticUp");
            var i = 0;
            var n4: Int = cast(t, Int) - 1;
            while (i < n4) {
                i++;
                h.inventory.add(tool.InventItem.fromItem("TacticUp", null));
            }
            h.computeTiers();
            HUD.ME.setBrutalityTier(b);
            HUD.ME.setTacticTier(cast(t, Int));
            HUD.ME.setSurvivalTier(cast(s, Int));
            h.onEquipedItemsChange();
        });
        super.addAlias("t", "tiers");
        super.addAlias("tier", "tiers");
        super.addCommand("chkTier", "Test tiers", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function() {
            var n: Int = Std.int(cast 75);
            var tid: String = "Brutality";
            this.log("--- " + tid + " ---------------------", null);
            var cache: Array<Float> = Const.SCALE_FACTORS_CACHES.get(tid);
            for (t in 1...n) {
                if (Const.hasLifeUpgradeAtTier(tid, t)) {
                    var cache2: Float = cache[t];
                    var value: Float;
                    var digits = 2; if (digits <= 0) {
                        value = Std.int((cache2 > 0.0 ? cache2 + 0.5 : (cache2 < 0.0 ? cache2 - 0.5 : 0.0)));
                    } else {
                        var value2: Float = Math.pow(10.0, digits);
                        var value3 = cache2 * value2;
                        value = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) / value2;
                    }
                    var value4: Float = (Const.getLifeScalingFromTier(tid, t) - Const.getLifeScalingFromTier(tid, t - 1)) / Const.getLifeScalingFromTier(tid, t - 1) * 100.0;
                    var msg = '->   T.$t => x$value / +${Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0)))}%'; var color = (cast Data.tier.byId.get(tid) : { var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).color; this.log(msg,color);
                }
            }
            var tid = "Tactic";
            this.log("--- " + tid + " ---------------------", null);
            var cache:Array<Float> = Const.SCALE_FACTORS_CACHES.get(tid);
            for (t in 1...n) {
                if (Const.hasLifeUpgradeAtTier(tid, t)) {
                    var cache3: Float = cache[t];
                    var value5: Float;
                    var digits = 2; if (digits <= 0) {
                        value5 = Std.int((cache3 > 0.0 ? cache3 + 0.5 : (cache3 < 0.0 ? cache3 - 0.5 : 0.0)));
                    } else {
                        var value6: Float = Math.pow(10.0, digits);
                        var value7: Float = cache3 * value6;
                        value5 = Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) / value6;
                    }
                    var value8: Float = (Const.getLifeScalingFromTier(tid, t) - Const.getLifeScalingFromTier(tid, t - 1)) / Const.getLifeScalingFromTier(tid, t - 1) * 100.0;
                    var msg = '->   T.$t => x$value5 / +${Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0)))}%'; var color = (cast Data.tier.byId.get(tid) : { var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).color; this.log(msg,color);
                }
            }
            var tid = "Survival";
            this.log("--- " + tid + " ---------------------", null);
            var cache:Array<Float> = Const.SCALE_FACTORS_CACHES.get(tid);
            for (t in 1...n) {
                if (Const.hasLifeUpgradeAtTier(tid, t)) {
                    var cache4: Float = cache[t];
                    var value9: Float;
                    var digits = 2; if (digits <= 0) {
                        value9 = Std.int((cache4 > 0.0 ? cache4 + 0.5 : (cache4 < 0.0 ? cache4 - 0.5 : 0.0)));
                    } else {
                        var value10: Float = Math.pow(10.0, digits);
                        var value11: Float = cache4 * value10;
                        value9 = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) / value10;
                    }
                    var value12: Float = (Const.getLifeScalingFromTier(tid, t) - Const.getLifeScalingFromTier(tid, t - 1)) / Const.getLifeScalingFromTier(tid, t - 1) * 100.0;
                    var msg = '->   T.$t => x$value9 / +${Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0)))}%'; var color = (cast Data.tier.byId.get(tid) : { var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).color; this.log(msg,color);
                }
            }
            var maxLife: Int = 100;
            var testTiers = function(brut: Int, best: Int, mid: Int): Void {
                this.log('T.$brut.$best.$mid (ups=${(brut + best + mid - 3)})', null);
                var str: String = "> B: avg~" + (Std.int(Const.scaleHeroLifeToTier(maxLife, null, brut, best, mid) + Const.scaleHeroLifeToTier(maxLife, null, brut, mid, best)) * 0.5) + " HP";
                var color2: Int = (cast Data.tier.byId.get("Brutality") : { var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).color;
                this.log(str, color2);
                var str2: String = "> T: avg~" + (Std.int(Const.scaleHeroLifeToTier(maxLife, null, best, brut, mid) + Const.scaleHeroLifeToTier(maxLife, null, mid, brut, best)) * 0.5) + " HP";
                var color3: Int = (cast Data.tier.byId.get("Tactic") : { var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).color;
                this.log(str2, color3);
                var value6: String = "> S: avg~" + (Std.int(Const.scaleHeroLifeToTier(maxLife, null, best, mid, brut) + Const.scaleHeroLifeToTier(maxLife, null, mid, best, brut)) * 0.5) + " HP";
                var color4: Int = (cast Data.tier.byId.get("Survival") : { var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).color;
                this.log(value6, color4);
            };
            testTiers(15, 9, 4);
            testTiers(13, 8, 7);
            testTiers(20, 5, 3);
        });
        super.addAlias("ct", "chkTier");
        super.addAlias("ctier", "chkTier");
        super.addCommand("perk", "Open perk menu", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(): Void {
            if (pr.Game.ME == null) {
                return;
            }
            new PerkSelect(pr.Game.ME.hero, pr.Game.ME.hero);
        });
        super.addAlias("perks", "perk");
        super.addAlias("p", "perk");
        super.addCommand("ilevel", "Set equipment levels", ([{ name: "v", t: h2d.Console.ConsoleArg.AInt }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(v: Int): Void {
            var h: en.Hero = pr.Game.ME.hero;
            for (e in h.inventory.items) {
                if (e.hasLevels()) {
                    e.setItemLevel(v);
                }
            }
            h.onEquipedItemsChange();
        });
        super.addAlias("il", "ilevel");
        super.addAlias("ilvl", "ilevel");
        super.addCommand("life", "Set hero life", ([{ name: "v", t: h2d.Console.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(v: Null<Float>): Void {
            if (v == null) {
                pr.Game.ME.hero.initLife(pr.Game.ME.hero.maxLife, null);
            } else {
                pr.Game.ME.hero.initLife(cast(v, Float), null);
            }
        });
        super.addCommand("curse", "Add curse to hero", ([{ name: "v", t: h2d.Console.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(v: Null<Int>) { if (v == null) v = 5; pr.Game.ME.hero.curse(cast(v, Int), null); });
        super.addCommand("tourist", "Hero cannot be target", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(): Void {
            var h: en.Hero = pr.Game.ME.hero;
            h.set_targetable(!h._targetable);
        });
        super.addCommand("btts", "back to title screen", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(): Void {
            for (p in Process.ALL) {
                Sys.println('=> ${Std.string(p)} ${Std.string(Type.typeof(p))}');
                if (Std.downcast(p, Confirmation) != null) {
                    p.destroyed = true;
                    Sys.println("Nuke " + Std.string(p));
                }
            }
            Main.ME.transition(null, () -> new TitleScreen(null), (null:Null<Float>), null);
        });
        super.addCommand("resetTutorial", "Resets the tutorial", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(): Void {
            if (Main.ME.user != null) {
                Main.ME.user.tutorial.reset();
            }
        });
        super.addCommand("testCooldown", "Test x numbers of cooldowns at the same time", ([{ name: "n", t: h2d.Console.ConsoleArg.AInt }, { name: "t", t: h2d.Console.ConsoleArg.AFloat }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(n: Int, t: Float): Void {
            for (i in 0...n) {
                var s: Float;
                s = t + i * 0.1;
                var name: String;
                name = "testCooldown" + i;
                var me: pr.Game;
                me = pr.Game.ME;
                var hero2: en.Hero;
                hero2 = me.hero;
                var heroCd: tool.Cooldown;
                heroCd = hero2.cd;
                var n5: Int;
                n5 = -1639972864 | (i & 2097151);
                var me2: pr.Game;
                me2 = pr.Game.ME;
                var hero3: en.Hero;
                hero3 = me2.hero;
                var heroCd2: tool.Cooldown;
                heroCd2 = hero3.cd;
                var baseFps: Float;
                baseFps = heroCd2.baseFps;
                var frames: Float;
                frames = Math.ffloor(s * baseFps * 1000.0) / 1000.0;
                var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                fastCheck = heroCd.fastCheck;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = fastCheck.get(n5);
                if (get2 != null && frames < get2.frames && false) {
                } else
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        heroCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        heroCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(n5, frames);
                        heroCd.fastCheck.set(n5, cdInst);
                        heroCd.cdList.push(cdInst);
                    }
                }
            }
        });
        super.addAlias("testCd", "testCooldown");
        super.addCommand("anim", "Play an hero animation", ([{ name: "n", t: h2d.Console.ConsoleArg.AString }, { name: "s", t: h2d.Console.ConsoleArg.AFloat, opt: true }, { name: "dur", t: h2d.Console.ConsoleArg.AFloat, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function(n: String, s: Null<Float>, dur: Null<Int>): Void {
            if (pr.Game.ME == null) {
                return;
            }
            var speed: Null<Float> = (s == null ? 1.0 : s);
            var play: AnimManager = pr.Game.ME.hero.spr.get_anim().play(n, dur, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(speed, Float);
            }
        });
        super.addCommand("toggleAllCursedLevels", "All next levels will be cursed", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.Console.ConsoleArg; }>), function() {
            if (this.flags.exists("allCursedLevels")) {
                this.flags.remove("allCursedLevels");
            } else {
                this.flags.set("allCursedLevels", true);
            }
        });
    }

    public override function onRemove(): Void {
        super.onRemove();
        if (ui.Console.ME == this) {
            ui.Console.ME = null;
        }
    }
}
