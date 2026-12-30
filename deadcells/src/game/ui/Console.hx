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
        super.addCommand("cls", "Clear log", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function(): Void { this.logTxt.set_text(""); });
        super.addCommand("gpu", "Show GPU infos", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function() {
        this.log("GL Version: " + Std.string(sdl.GL.getParameter(7938)), null);
        this.log("GLSL Version: " + Std.string(sdl.GL.getParameter(35724)), null);
        this.log("GL Renderer: " + Std.string(sdl.GL.getParameter(7937)), null);
        this.log("SDL Devices: " + sdl.Sdl.getDevices().join(" || "), null);
    });
        super.addCommand("pad", "Show controller infos", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function() {
        var var16: String;
        if (Boot.ME.controller.activeGamepads.length <= 0) {
            this.log("No game controller detected", null);
        } else {
            var controllerGc: GamePad = Boot.ME.controller.gc;
            if (controllerGc.device == null) {
                var16 = null;
            } else {
                var16 = controllerGc.device.get_name();
            }
            this.log("Controller used: " + var16, null);
        }
    });
        this.flags.set(ui.Console.HIDE_DEBUG, true);
        super.addCommand("memorydump", "Create memory dump file", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), () -> hl.Gc.dumpMemory(null));
        super.addCommand("toggleUI", "Toggle all UI", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function() {
        var var8: Null<Int>;
        var var1: String = ui.Console.HIDE_UI;
        if (this.flags.exists(var1)) {
            this.flags.remove(var1);
        } else {
            this.flags.set(var1, true);
        }
        this.updateUIVisibility();
        var var18: String = (this.flags.exists(ui.Console.HIDE_UI) ? "OFF" : "ON");
        if (this.flags.exists(ui.Console.HIDE_UI)) {
            var8 = 16711680;
        } else {
            var8 = 65280;
        }
        this.log("UI " + var18, var8);
    });
        super.addCommand("flags", "List flags", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function() {
        this.log("Current flags:", null);
        var k: { function hasNext(): Bool; function next(): String; } = this.flags.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            this.log("  " + k1, null);
        }
    });
        super.addCommand("inv", "Print inventory", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function() {
        var var22: String;
        var var58: Int;
        var tier12: { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; };
        var var25: Options;
        var var85: Options;
        if (pr.Game.ME == null) {
            return;
        }
        this.log(pr.Game.ME.hero.inventory.items.length + " item(s)", null);
        for (i in pr.Game.ME.hero.inventory.items) {
            var var40: String = " -> " + Std.string(i);
            if (i._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iKind: tool.InventItemKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam91):
                        var22 = enumParam91;
                    case Active(enumParam92):
                        var22 = enumParam92;
                    case Talisman(enumParam93):
                        var22 = enumParam93;
                    case BagItem(enumParam94):
                        var22 = enumParam94;
                    case __D_Passive:
                        var22 = null;
                    case Consumable(enumParam95):
                        var22 = enumParam95;
                    case PreciousLoot(enumParam96):
                        var22 = enumParam96;
                    case Meta(enumParam97):
                        var22 = enumParam97;
                    case Perk(enumParam98):
                        var22 = enumParam98;
                    case Skin(enumParam99):
                        var22 = enumParam99;
                    case Head(enumParam100):
                        var22 = enumParam100;
                    case Aspect(enumParam101):
                        var22 = enumParam101;
                    case BossRushStatueUnlock(enumParam102):
                        var22 = enumParam102;
                }
                i._itemData = dataItem.byId.get(var22);
            }
            if (i._itemData.tier1 == null) {
                var58 = 11648214;
            } else {
                if (i._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind2: tool.InventItemKind = i.kind;
                    switch (iKind2) {
                        case Weapon(enumParam103):
                            var22 = enumParam103;
                        case Active(enumParam104):
                            var22 = enumParam104;
                        case Talisman(enumParam105):
                            var22 = enumParam105;
                        case BagItem(enumParam106):
                            var22 = enumParam106;
                        case __D_Passive:
                            var22 = null;
                        case Consumable(enumParam107):
                            var22 = enumParam107;
                        case PreciousLoot(enumParam108):
                            var22 = enumParam108;
                        case Meta(enumParam109):
                            var22 = enumParam109;
                        case Perk(enumParam110):
                            var22 = enumParam110;
                        case Skin(enumParam111):
                            var22 = enumParam111;
                        case Head(enumParam112):
                            var22 = enumParam112;
                        case Aspect(enumParam113):
                            var22 = enumParam113;
                        case BossRushStatueUnlock(enumParam114):
                            var22 = enumParam114;
                    }
                    i._itemData = dataItem2.byId.get(var22);
                }
                tier12 = (i._itemData : Data.Item).tier1;
                if (Main.ME == null) {
                    var25 = null;
                } else {
                    var25 = Main.ME.options;
                }
                if (var25 != null) {
                    if (Main.ME == null) {
                        var85 = null;
                    } else {
                        var85 = Main.ME.options;
                    }
                    var58 = var85.getTierColor(tier12.id);
                } else {
                    var58 = tier12.color;
                }
            }
            this.log(var40, var58);
        }
    });
        super.addCommand("gif", "to set the game for the Gifs", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function() {
        var var8: Null<Int>;
        var v: Bool = !this.flags.exists(ui.Console.HIDE_UI);
        this.flags.set(ui.Console.VP, v);
        this.flags.set("nofx", v);
        this.flags.set(ui.Console.HIDE_DEBUG, v);
        this.flags.set(ui.Console.HIDE_UI, v);
        this.updateUIVisibility();
        var var28: String = (this.flags.exists(ui.Console.HIDE_UI) ? "OFF" : "ON");
        if (this.flags.exists(ui.Console.HIDE_UI)) {
            var8 = 16711680;
        } else {
            var8 = 65280;
        }
        this.log("UI " + var28, var8);
    });
        super.addCommand("market", "to set the game for market", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function() {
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
        super.addCommand("version", "Print library versions", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), () -> this.log("" + "Generated by Haxe 4.0.2" + " - HL " + "1.10.0" + " - castle " + "1.6.1" + " - heaps " + "1.5.0" + " - hxbit " + "1.5.0" + " - hlsdl " + "1.10.0" + " - hlopenal " + "1.5.0" + " - hlsteam " + "1.0.0", null));
        super.addCommand("rtprofile", "toggle realtime frame profiler", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), () -> tool.DebugScrollingGraph.toggle());
        super.addCommand("steam", "Show Steam User infos", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function() {
        var u: Pkg_steam_User = Api.getUser();
        this.log('Steam User: ${u.get_name()} (${(u.uid : UID).toString()})', null);
    });
        super.addCommand("lockItem", "lock one item away", [{ name: "id", t: h2d.ConsoleArg.AString, opt: false }], function(id: String) {
        var item: String = null;
        for (i in (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>)) {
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
        if (Main.ME.options.debug != null) {
            this.activateDebug();
        }
        var t1: ((Dynamic, ?haxe.PosInfos) -> Void) = haxe.Log.trace;
        Lib.redirectTracesToH2dConsole(this);
        var t2: ((Dynamic, ?haxe.PosInfos) -> Void) = haxe.Log.trace;
        haxe.Log.trace = (v, ?i) -> t1(v, i);
    }

    public override function onEvent(e: hxd.Event): Void {
        var var3: Int = Type.enumIndex(e.kind);
        switch (var3) {
            case 8:
                if (!this.bg.visible && e.keyCode == 112 && hxd.Key.isDown(17) && hxd.Key.isDown(16)) {
                    super.show();
                }
            case 11:
            default:
                super.onEvent(e);
        }
    }

    public override function log(color: String, logText: Null<Int>): Void {
    }

    public function logError(e: Dynamic): Void {
        var var3: String = (e == null ? null : Std.string(e));
        this.log(var3, 16711680);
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
        super.addCommand("save", "Save", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function():Void { Main.ME.writeSave(); });
        super.addCommand("load", "Load", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), () -> Main.ME.launchGame(LaunchMode.LoadSave, null, null));
        super.addCommand("goto", "Set Hero position", ([{ name: "cx", t: h2d.ConsoleArg.AInt }, { name: "cy", t: h2d.ConsoleArg.AInt }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), __anon_36571);
        super.addCommand("gold", "Add Hero money ", ([{ name: "n", t: h2d.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), __anon_36572);
        super.addCommand("debt", "Add Hero debt ", ([{ name: "n", t: h2d.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), __anon_36573);
        super.addCommand("cells", "Add cells", ([{ name: "n", t: h2d.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function(n: Null<Int>) {
            if (pr.Game.ME != null) {
                var hero2: en.Hero = pr.Game.ME.hero;
                hero2.addCells(n == null ? 500 : cast(n, Int), true);
                this.log(pr.Game.ME.hero.cells + " cells", 16757504);
            }
        });
        super.addAlias("c", "cells");
        super.addAlias("cell", "cells");
        super.addCommand("game", "Starts a game with a specific seed", ([{ name: "seed", t: h2d.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), __anon_36575);
        super.addCommand("resetBuild", "Reset tiers/itemLevels/affixes", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function() {
            var var18: String;
            var var46: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            var var73: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
                            var18 = enumParam107;
                        case Active(enumParam108):
                            var18 = enumParam108;
                        case Talisman(enumParam109):
                            var18 = enumParam109;
                        case BagItem(enumParam110):
                            var18 = enumParam110;
                        case __D_Passive:
                            var18 = null;
                        case Consumable(enumParam111):
                            var18 = enumParam111;
                        case PreciousLoot(enumParam112):
                            var18 = enumParam112;
                        case Meta(enumParam113):
                            var18 = enumParam113;
                        case Perk(enumParam114):
                            var18 = enumParam114;
                        case Skin(enumParam115):
                            var18 = enumParam115;
                        case Head(enumParam116):
                            var18 = enumParam116;
                        case Aspect(enumParam117):
                            var18 = enumParam117;
                        case BossRushStatueUnlock(enumParam118):
                            var18 = enumParam118;
                    }
                    i._itemData = dataItem.byId.get(var18);
                }
                var46 = (cast i._itemData);
                var var22: Bool;
                if (var46.group != 4 && var46.group != 5 && var46.group != 6) {
                    if (i._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind2: tool.InventItemKind = i.kind;
                        switch (iKind2) {
                            case Weapon(enumParam119):
                                var18 = enumParam119;
                            case Active(enumParam120):
                                var18 = enumParam120;
                            case Talisman(enumParam121):
                                var18 = enumParam121;
                            case BagItem(enumParam122):
                                var18 = enumParam122;
                            case __D_Passive:
                                var18 = null;
                            case Consumable(enumParam123):
                                var18 = enumParam123;
                            case PreciousLoot(enumParam124):
                                var18 = enumParam124;
                            case Meta(enumParam125):
                                var18 = enumParam125;
                            case Perk(enumParam126):
                                var18 = enumParam126;
                            case Skin(enumParam127):
                                var18 = enumParam127;
                            case Head(enumParam128):
                                var18 = enumParam128;
                            case Aspect(enumParam129):
                                var18 = enumParam129;
                            case BossRushStatueUnlock(enumParam130):
                                var18 = enumParam130;
                        }
                        i._itemData = dataItem2.byId.get(var18);
                    }
                    var73 = (cast i._itemData);
                    var22 = var73.group == 0 || var73.group == 1 || var73.group == 2 || var73.group == 3;
                } else {
                    var22 = true;
                }
                var var23: Bool;
                if (!var22) {
                    if (i._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind3: tool.InventItemKind = i.kind;
                        switch (iKind3) {
                            case Weapon(enumParam131):
                                var18 = enumParam131;
                            case Active(enumParam132):
                                var18 = enumParam132;
                            case Talisman(enumParam133):
                                var18 = enumParam133;
                            case BagItem(enumParam134):
                                var18 = enumParam134;
                            case __D_Passive:
                                var18 = null;
                            case Consumable(enumParam135):
                                var18 = enumParam135;
                            case PreciousLoot(enumParam136):
                                var18 = enumParam136;
                            case Meta(enumParam137):
                                var18 = enumParam137;
                            case Perk(enumParam138):
                                var18 = enumParam138;
                            case Skin(enumParam139):
                                var18 = enumParam139;
                            case Head(enumParam140):
                                var18 = enumParam140;
                            case Aspect(enumParam141):
                                var18 = enumParam141;
                            case BossRushStatueUnlock(enumParam142):
                                var18 = enumParam142;
                        }
                        i._itemData = dataItem3.byId.get(var18);
                    }
                    var23 = i._itemData.group == 7;
                } else {
                    var23 = true;
                }
                if (var23) {
                    i.clearAffixes();
                }
            }
            h.onEquipedItemsChange(true);
        });
        super.addAlias("rb", "resetBuild");
        super.addCommand("tiers", "Set hero tiers", ([{ name: "b", t: h2d.ConsoleArg.AInt }, { name: "t", t: h2d.ConsoleArg.AInt, opt: true }, { name: "s", t: h2d.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function(b: Int, t: Null<Int>, s: Null<Int>): Void {
            if (pr.Game.ME == null) {
                return;
            }
            var h: en.Hero = pr.Game.ME.hero;
            h.inventory.removeAll("BrutalityUp");
            var i: Int = 0;
            var var10: Int = b - 1;
            while (i < var10) {
                i++;
                h.inventory.add(tool.InventItem.fromItem("BrutalityUp", null));
            }
            if (s == null) {
                s = b;
            }
            h.inventory.removeAll("SurvivalUp");
            var i = 0;
            var var29: Int = cast(s, Int) - 1;
            while (i < var29) {
                i++;
                h.inventory.add(tool.InventItem.fromItem("SurvivalUp", null));
            }
            if (t == null) {
                t = b;
            }
            h.inventory.removeAll("TacticUp");
            var i = 0;
            var var40: Int = cast(t, Int) - 1;
            while (i < var40) {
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
        super.addCommand("chkTier", "Test tiers", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function() {
            var n: Int = Std.int(cast 75);
            var tid: String = "Brutality";
            this.log("--- " + tid + " ---------------------", null);
            var cache: Array<Float> = Const.SCALE_FACTORS_CACHES.get(tid);
            for (t in 1...n) {
                if (Const.hasLifeUpgradeAtTier(tid, t)) {
                    var var34: Float = cache[t];
                    var var20: Float;
                    var digits = 2; if (digits <= 0) {
                        var20 = Std.int((var34 > 0.0 ? var34 + 0.5 : (var34 < 0.0 ? var34 - 0.5 : 0.0)));
                    } else {
                        var var44: Float = Math.pow(10.0, digits);
                        var var45 = var34 * var44;
                        var20 = Std.int((var45 > 0.0 ? var45 + 0.5 : (var45 < 0.0 ? var45 - 0.5 : 0.0))) / var44;
                    }
                    var var62: Float = (Const.getLifeScalingFromTier(tid, t) - Const.getLifeScalingFromTier(tid, t - 1)) / Const.getLifeScalingFromTier(tid, t - 1) * 100.0;
                    var msg = '->   T.$t => x$var20 / +${Std.int((var62 > 0.0 ? var62 + 0.5 : (var62 < 0.0 ? var62 - 0.5 : 0.0)))}%'; var color = (cast Data.tier.byId.get(tid) : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).color; this.log(msg,color);
                }
            }
            var tid = "Tactic";
            this.log("--- " + tid + " ---------------------", null);
            var cache:Array<Float> = Const.SCALE_FACTORS_CACHES.get(tid);
            for (t in 1...n) {
                if (Const.hasLifeUpgradeAtTier(tid, t)) {
                    var var103: Float = cache[t];
                    var var116: Float;
                    var digits = 2; if (digits <= 0) {
                        var116 = Std.int((var103 > 0.0 ? var103 + 0.5 : (var103 < 0.0 ? var103 - 0.5 : 0.0)));
                    } else {
                        var var119: Float = Math.pow(10.0, digits);
                        var var120: Float = var103 * var119;
                        var116 = Std.int((var120 > 0.0 ? var120 + 0.5 : (var120 < 0.0 ? var120 - 0.5 : 0.0))) / var119;
                    }
                    var var139: Float = (Const.getLifeScalingFromTier(tid, t) - Const.getLifeScalingFromTier(tid, t - 1)) / Const.getLifeScalingFromTier(tid, t - 1) * 100.0;
                    var msg = '->   T.$t => x$var116 / +${Std.int((var139 > 0.0 ? var139 + 0.5 : (var139 < 0.0 ? var139 - 0.5 : 0.0)))}%'; var color = (cast Data.tier.byId.get(tid) : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).color; this.log(msg,color);
                }
            }
            var tid = "Survival";
            this.log("--- " + tid + " ---------------------", null);
            var cache:Array<Float> = Const.SCALE_FACTORS_CACHES.get(tid);
            for (t in 1...n) {
                if (Const.hasLifeUpgradeAtTier(tid, t)) {
                    var var185: Float = cache[t];
                    var var198: Float;
                    var digits = 2; if (digits <= 0) {
                        var198 = Std.int((var185 > 0.0 ? var185 + 0.5 : (var185 < 0.0 ? var185 - 0.5 : 0.0)));
                    } else {
                        var var201: Float = Math.pow(10.0, digits);
                        var var202: Float = var185 * var201;
                        var198 = Std.int((var202 > 0.0 ? var202 + 0.5 : (var202 < 0.0 ? var202 - 0.5 : 0.0))) / var201;
                    }
                    var var221: Float = (Const.getLifeScalingFromTier(tid, t) - Const.getLifeScalingFromTier(tid, t - 1)) / Const.getLifeScalingFromTier(tid, t - 1) * 100.0;
                    var msg = '->   T.$t => x$var198 / +${Std.int((var221 > 0.0 ? var221 + 0.5 : (var221 < 0.0 ? var221 - 0.5 : 0.0)))}%'; var color = (cast Data.tier.byId.get(tid) : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).color; this.log(msg,color);
                }
            }
            var maxLife: Int = 100;
            var testTiers = function(brut: Int, best: Int, mid: Int): Void {
                this.log('T.$brut.$best.$mid (ups=${(brut + best + mid - 3)})', null);
                var var70: String = "> B: avg~" + (Std.int(Const.scaleHeroLifeToTier(maxLife, null, brut, best, mid) + Const.scaleHeroLifeToTier(maxLife, null, brut, mid, best)) * 0.5) + " HP";
                var color2: Int = (cast Data.tier.byId.get("Brutality") : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).color;
                this.log(var70, color2);
                var var92: String = "> T: avg~" + (Std.int(Const.scaleHeroLifeToTier(maxLife, null, best, brut, mid) + Const.scaleHeroLifeToTier(maxLife, null, mid, brut, best)) * 0.5) + " HP";
                var color3: Int = (cast Data.tier.byId.get("Tactic") : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).color;
                this.log(var92, color3);
                var var119: String = "> S: avg~" + (Std.int(Const.scaleHeroLifeToTier(maxLife, null, best, mid, brut) + Const.scaleHeroLifeToTier(maxLife, null, mid, best, brut)) * 0.5) + " HP";
                var color4: Int = (cast Data.tier.byId.get("Survival") : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).color;
                this.log(var119, color4);
            };
            testTiers(15, 9, 4);
            testTiers(13, 8, 7);
            testTiers(20, 5, 3);
        });
        super.addAlias("ct", "chkTier");
        super.addAlias("ctier", "chkTier");
        super.addCommand("perk", "Open perk menu", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), __anon_36580);
        super.addAlias("perks", "perk");
        super.addAlias("p", "perk");
        super.addCommand("ilevel", "Set equipment levels", ([{ name: "v", t: h2d.ConsoleArg.AInt }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), __anon_36581);
        super.addAlias("il", "ilevel");
        super.addAlias("ilvl", "ilevel");
        super.addCommand("life", "Set hero life", ([{ name: "v", t: h2d.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), __anon_36582);
        super.addCommand("curse", "Add curse to hero", ([{ name: "v", t: h2d.ConsoleArg.AInt, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function(v: Null<Int>) { if (v == null) v = 5; pr.Game.ME.hero.curse(cast(v, Int), null); });
        super.addCommand("tourist", "Hero cannot be target", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), __anon_36584);
        super.addCommand("btts", "back to title screen", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function(): Void {
            for (p in Process.ALL) {
                Sys.println('=> ${Std.string(p)} ${Std.string(Type.typeof(p))}');
                if (Std.downcast(p, Confirmation) != null) {
                    p.destroyed = true;
                    Sys.println("Nuke " + Std.string(p));
                }
            }
            Main.ME.transition(null, () -> new TitleScreen(null), (null:Null<Float>), null);
        });
        super.addCommand("resetTutorial", "Resets the tutorial", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), __anon_36587);
        super.addCommand("testCooldown", "Test x numbers of cooldowns at the same time", ([{ name: "n", t: h2d.ConsoleArg.AInt }, { name: "t", t: h2d.ConsoleArg.AFloat }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function(n: Int, t: Float): Void {
            for (i in 0...n) {
                var s: Float;
                s = t + i * 0.1;
                var name: String;
                name = "testCooldown" + i;
                var var16: pr.Game;
                var16 = pr.Game.ME;
                var hero2: en.Hero;
                hero2 = var16.hero;
                var heroCd: tool.Cooldown;
                heroCd = hero2.cd;
                var var30: Int;
                var30 = -1639972864 | (i & 2097151);
                var var32: pr.Game;
                var32 = pr.Game.ME;
                var hero3: en.Hero;
                hero3 = var32.hero;
                var heroCd2: tool.Cooldown;
                heroCd2 = hero3.cd;
                var baseFps2: Float;
                baseFps2 = heroCd2.baseFps;
                var var39: Float;
                var39 = Math.ffloor(s * baseFps2 * 1000.0) / 1000.0;
                var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                fastCheck2 = heroCd.fastCheck;
                var get2: tool.Cooldown.CdInst;
                get2 = fastCheck2.get(var30);
                if (get2 != null && var39 < get2.frames && false) {
                } else
                if (var39 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        heroCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        heroCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var39;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(var30, var39);
                        heroCd.fastCheck.set(var30, cdInst);
                        heroCd.cdList.push(cdInst);
                    }
                }
            }
        });
        super.addAlias("testCd", "testCooldown");
        super.addCommand("anim", "Play an hero animation", ([{ name: "n", t: h2d.ConsoleArg.AString }, { name: "s", t: h2d.ConsoleArg.AFloat, opt: true }, { name: "dur", t: h2d.ConsoleArg.AFloat, opt: true }] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), __anon_36589);
        super.addCommand("toggleAllCursedLevels", "All next levels will be cursed", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function() {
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

    public static function __anon_36571(cx: Int, cy: Int): Void {
        if (pr.Game.ME != null && pr.Game.ME.hero.awake) {
            pr.Game.ME.hero.cx = cx;
            pr.Game.ME.hero.cy = cy;
        }
    }

    public static function __anon_36572(n: Null<Int>): Void {
        if (pr.Game.ME != null) {
            if (n == null) {
                pr.Game.ME.hero.addMoney(10000000, true);
            } else {
                pr.Game.ME.hero.addMoney(cast(n, Int), true);
            }
        }
    }

    public static function __anon_36573(n: Null<Int>): Void {
        if (pr.Game.ME != null) {
            if (n == null) {
                pr.Game.ME.hero.addDebt(10000000, true);
            } else {
                pr.Game.ME.hero.addDebt(cast(n, Int), true);
            }
        }
    }

    public static function __anon_36575(seed: Null<Int>): Void {
        Main.ME.options.debug.seed = seed;
        Main.ME.options.save();
        Main.ME.launchGame(LaunchMode.Debug(Main.ME.options.debug.resetUser == true, false, false), null, null);
    }

    public static function __anon_36577(b: Int, t: Null<Int>, s: Null<Int>): Void {
        if (pr.Game.ME == null) {
            return;
        }
        var h: en.Hero = pr.Game.ME.hero;
        h.inventory.removeAll("BrutalityUp");
        var i: Int = 0;
        var var10: Int = b - 1;
        while (i < var10) {
            i++;
            h.inventory.add(tool.InventItem.fromItem("BrutalityUp", null));
        }
        if (s == null) {
            s = b;
        }
        h.inventory.removeAll("SurvivalUp");
        i = 0;
        var var29: Int = cast(s, Int) - 1;
        while (i < var29) {
            i++;
            h.inventory.add(tool.InventItem.fromItem("SurvivalUp", null));
        }
        if (t == null) {
            t = b;
        }
        h.inventory.removeAll("TacticUp");
        i = 0;
        var var40: Int = cast(t, Int) - 1;
        while (i < var40) {
            i++;
            h.inventory.add(tool.InventItem.fromItem("TacticUp", null));
        }
        h.computeTiers();
        HUD.ME.setBrutalityTier(b);
        HUD.ME.setTacticTier(cast(t, Int));
        HUD.ME.setSurvivalTier(cast(s, Int));
        h.onEquipedItemsChange();
    }

    public static function __anon_36579(arg0: __ClosureCtx_23782, maxLife: Int, best: Int, mid: Int): Void {
        (switch (arg0) { case __ClosureCtx_23782.Ctx(__param, _): __param; }).log('T.$maxLife.$best.$mid (ups=${(maxLife + best + mid - 3)})', null);
        var var70: String = "> B: avg~" + (Std.int(Const.scaleHeroLifeToTier((switch (arg0) { case __ClosureCtx_23782.Ctx(_, __param): __param; }), null, maxLife, best, mid) + Const.scaleHeroLifeToTier((switch (arg0) { case __ClosureCtx_23782.Ctx(_, __param): __param; }), null, maxLife, mid, best)) * 0.5) + " HP";
        var color2: Int = (cast Data.tier.byId.get("Brutality") : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).color;
        (switch (arg0) { case __ClosureCtx_23782.Ctx(__param, _): __param; }).log(var70, color2);
        var var92: String = "> T: avg~" + (Std.int(Const.scaleHeroLifeToTier((switch (arg0) { case __ClosureCtx_23782.Ctx(_, __param): __param; }), null, best, maxLife, mid) + Const.scaleHeroLifeToTier((switch (arg0) { case __ClosureCtx_23782.Ctx(_, __param): __param; }), null, mid, maxLife, best)) * 0.5) + " HP";
        var color3: Int = (cast Data.tier.byId.get("Tactic") : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).color;
        (switch (arg0) { case __ClosureCtx_23782.Ctx(__param, _): __param; }).log(var92, color3);
        var var119: String = "> S: avg~" + (Std.int(Const.scaleHeroLifeToTier((switch (arg0) { case __ClosureCtx_23782.Ctx(_, __param): __param; }), null, best, mid, maxLife) + Const.scaleHeroLifeToTier((switch (arg0) { case __ClosureCtx_23782.Ctx(_, __param): __param; }), null, mid, best, maxLife)) * 0.5) + " HP";
        var color4: Int = (cast Data.tier.byId.get("Survival") : { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }).color;
        (switch (arg0) { case __ClosureCtx_23782.Ctx(__param, _): __param; }).log(var119, color4);
    }

    public static function __anon_36580(): Void {
        if (pr.Game.ME == null) {
            return;
        }
        new PerkSelect(pr.Game.ME.hero, pr.Game.ME.hero);
    }

    public static function __anon_36581(v: Int): Void {
        var h: en.Hero = pr.Game.ME.hero;
        for (e in h.inventory.items) {
            if (e.hasLevels()) {
                e.setItemLevel(v);
            }
        }
        h.onEquipedItemsChange();
    }

    public static function __anon_36582(v: Null<Float>): Void {
        if (v == null) {
            pr.Game.ME.hero.initLife(pr.Game.ME.hero.maxLife, null);
        } else {
            pr.Game.ME.hero.initLife(cast(v, Float), null);
        }
    }

    public static function __anon_36584(): Void {
        var h: en.Hero = pr.Game.ME.hero;
        h.set_targetable(!h._targetable);
    }

    public static function __anon_36585(): Void {
        for (p in Process.ALL) {
            Sys.println('=> ${Std.string(p)} ${Std.string(Type.typeof(p))}');
            if (Std.downcast(p, Confirmation) != null) {
                p.destroyed = true;
                Sys.println("Nuke " + Std.string(p));
            }
        }
        Main.ME.transition(null, () -> new TitleScreen(null), true, null, null);
    }

    public static function __anon_36587(): Void {
        if (Main.ME.user != null) {
            Main.ME.user.tutorial.reset();
        }
    }

    public static function __anon_36588(n: Int, t: Float): Void {
        for (i in 0...n) {
            var s: Float;
            s = t + i * 0.1;
            var name: String;
            name = "testCooldown" + i;
            var var16: pr.Game;
            var16 = pr.Game.ME;
            var hero2: en.Hero;
            hero2 = var16.hero;
            var heroCd: tool.Cooldown;
            heroCd = var16.hero.cd;
            var var30: Int;
            var30 = -1639972864 | (i & 2097151);
            var var32: pr.Game;
            var32 = pr.Game.ME;
            var hero3: en.Hero;
            hero3 = var32.hero;
            var heroCd2: tool.Cooldown;
            heroCd2 = var32.hero.cd;
            var baseFps2: Float;
            baseFps2 = heroCd2.baseFps;
            var var39: Float;
            var39 = Math.ffloor(s * heroCd2.baseFps * 1000.0) / 1000.0;
            var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
            fastCheck2 = heroCd.fastCheck;
            var get2: tool.Cooldown.CdInst;
            get2 = heroCd.fastCheck.get(var30);
            if (get2 != null && var39 < get2.frames && false) {
                continue;
            }
            if (var39 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var39;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(var30, var39);
                    heroCd.fastCheck.set(var30, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
    }

    public static function __anon_36589(n: String, s: Null<Float>, dur: Null<Int>): Void {
        if (pr.Game.ME == null) {
            return;
        }
        var speed: Null<Float> = (s == null ? 1.0 : s);
        var play2: AnimManager = pr.Game.ME.hero.spr.get_anim().play(n, dur, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(speed, Float);
        }
    }
}
