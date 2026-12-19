// This file has been completely decompiled.
package ui;

import ui.CustomGame as Pkg_libs_Cooldown_CustomGame;
import libs.Process as Pkg_libs_Process;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

import level.GameplayMod;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.BG;
import ui.CGPage;
import ui.ControlLabel;
import ui.CustomGame.CGWidget as Pkg_ui_CustomGame_CGWidget;
import ui.CustomItemChooser;
import ui.CustomItemManager;
import ui.OptionsSection;
import ui.Process;
import ui.Text;
import ui.UIBox;
import ui.hud.Skill;
import ui.icon.Icon;
import libs.Cooldown;
import pr.TitleScreen;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_23812;
import libs.Cooldown.__ClosureCtx_23816;
import libs.Cooldown.__ClosureCtx_23828;
import libs.Cooldown.__ClosureCtx_23835;
import libs.Cooldown.__ClosureCtx_23843;
import libs.Cooldown.__ClosureCtx_23859;
import libs.Cooldown.__ClosureCtx_23870;
import libs.Cooldown.__ClosureCtx_23873;
class CGWidget extends h2d.Flow {
    public var cg: Pkg_libs_Cooldown_CustomGame;
    public var isEnable: Bool;
    public var onValidate: (Void -> Void);
    public var onUpdate: (Void -> Void);
    public var onToggleEnable: (Void -> Void);
    public var isItem: Bool;
    public var hasAlt: Bool;
    public var isSlider: Bool;
    public var achiev: HSprite;

    public function new(cg: Pkg_libs_Cooldown_CustomGame, isEnable: Bool, parent: h2d.Object<Dynamic>) {
        var var41: Int;
        super(parent);
        this.cg = cg;
        this.set_isEnable(isEnable);
        this.isItem = false;
        this.hasAlt = false;
        this.isSlider = false;
        super.set_horizontalSpacing(Std.int(8.0 * Main.ME.pixelScale));
        var v02: Null<Float> = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
        }
        var var38: Float = cast(v02, Float) * 0.01;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var41 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var41 = hxd.Window.getInstance().get_width();
        }
        super.set_paddingLeft(Std.int(var38 * var41 * 1.5));
        super.set_verticalAlign(h2d.FlowAlign.Top);
        super.set_enableInteractive(true);
        this.interactive.onMove = (this_) -> {
        var mainFlow2: h2d.Flow;
        var var62: Float;
        var var64: Float;
        var var25: Float;
        var mainFlow3: h2d.Flow;
        var var80: Float;
        var controller2: tool.Controller.ControllerAccess = cg.controller;
        if (controller2.parent.exclusiveId != controller2.id) {
            return;
        }
        var curWidgetId2: Int = cg.curWidgetId;
        if (curWidgetId2 != cg.widgets.indexOf(this, null) && !cg.waitingForSeed) {
            var indexOf2: Int = cg.widgets.indexOf(this, null);
            cg.select(indexOf2, true);
            var curY: Float = cg.mask.globalToLocal(this.localToGlobal(null)).y;
            var var18: Float = curY + this.get_outerHeight();
            var maskHeight: Float = cg.mask.height;
            if (maskHeight < var18) {
                mainFlow2 = cg.mainFlow;
                var62 = cg.mainFlow.globalToLocal(this.localToGlobal(null)).y + this.get_outerHeight() - cg.mask.height;
                var64 = (this.isItem ? 10.0 : 5.0);
                var25 = var62 + Std.int(cg.get_pixelScale() * var64);
                mainFlow2.posChanged = true;
                mainFlow2.y = -var25;
            } else {
                if (curY < 0.0) {
                    mainFlow3 = cg.mainFlow;
                    var80 = -cg.mainFlow.globalToLocal(this.localToGlobal(null)).y;
                    mainFlow3.posChanged = true;
                    mainFlow3.y = var80;
                }
            }
            cg.updateSelectionPos();
        }
        return;
    };
        this.interactive.onClick = (this_) -> {
        var controller2: tool.Controller.ControllerAccess = cg.controller;
        if (controller2.parent.exclusiveId != controller2.id) {
            return;
        }
        if (cg.waitingForSeed) {
            return;
        }
        var indexOf2: Int = cg.widgets.indexOf(this, null);
        cg.select(indexOf2, true);
        if (this.onValidate != null) {
            this.onValidate();
        }
        return;
    };
    }

    public function disableAchievement(): Void {
        var var2: Null<Int> = 0;
        var var5: Null<Float> = cast 1;
        var var6: Null<Float> = cast 0;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var2 == null) {
            var2 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "metaLock", var2, null);
        super.addChild(hSprite);
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.achiev = hSprite;
        super.getProperties(this.achiev).set_isAbsolute(true);
        this.reflow();
    }

    public override function reflow(): Void {
        var var37: Int;
        super.reflow();
        if (this.achiev != null) {
            var achiev2: HSprite = this.achiev;
            var pixelScale2: Float = Main.ME.pixelScale;
            achiev2.posChanged = true;
            achiev2.scaleX = pixelScale2;
            achiev2.posChanged = true;
            achiev2.scaleY = pixelScale2;
            var achiev3: HSprite = this.achiev;
            var var20: Float = 10.0 * Main.ME.pixelScale;
            var paddingLeft2: Int = this.paddingLeft;
            var var9: Int = Std.int(var20);
            achiev3.posChanged = true;
            achiev3.x = paddingLeft2 - var9;
            var achiev4: HSprite = this.achiev;
            var var30: Int = Std.int(3.0 * Main.ME.pixelScale);
            achiev4.posChanged = true;
            achiev4.y = -var30;
        }
        if (this.interactive != null) {
            var cg2: Pkg_libs_Cooldown_CustomGame = this.cg;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var37 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var37 = hxd.Window.getInstance().get_width();
            }
            this.interactive.width = var37;
        }
    }

    public function set_isEnable(b: Bool): Bool {
        this.isEnable = b;
        if (this.onToggleEnable != null) {
            this.onToggleEnable();
        }
        return this.isEnable;
    }

    public dynamic function getGlobalX(from: h2d.Object<Dynamic>): Float {
        return from.globalToLocal(super.localToGlobal(null)).x + this.paddingLeft;
    }

    public dynamic function getGlobalY(from: h2d.Object<Dynamic>): Float {
        return from.globalToLocal(super.localToGlobal(null)).y;
    }
}

class CustomGame extends Process {
    public var isForMod: Bool;
    public var curPage: CGPage;
    public var bg: BG;
    public var title: Text;
    public var achievWarning: Text;
    public var controller: tool.Controller.ControllerAccess;
    public var mask: h2d.Mask;
    public var inter: h2d.Interactive;
    public var mainFlow: h2d.Flow;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;
    public var ts: TitleScreen;
    public var user: User;
    public var cgData: CustomGameData;
    public var customPresetNameCache: Array<String>;
    public var widgets: Array<Pkg_ui_CustomGame_CGWidget>;
    public var curWidgetId: Int;
    public var curWidgetIdMain: Int;
    public var waitingForSeed: Bool;
    public var selection: HSprite;
    public var selectionSG: h2d.TileGroup.ScaleGrid;
    public var arItemGroups: Array<Int>;

    public function new(ts: TitleScreen, isForMod: Bool) {
        this.arItemGroups = [4, 5, 6, 0, 1, 3, 12];
        super(Main.ME);
        this.ts = ts;
        this.user = ts.user;
        this.isForMod = isForMod;
        if (isForMod) {
            this.user = null;
        } else {
            if (this.user == null) {
                throw "No null user in Custom Game";
            }
        }
        for (s in Reflect.fields(haxe.rtti.Meta.getFields(CustomGameData))) {
            switch (s) {
                case "authorizeDoublons":
                    Lang.t.get("Autoriser le maniement de deux armes ou actifs de même type", null);
                case "carriedInfection", "hasInfection":
                    Lang.t.get("Désactiver le malaise", null);
                case "colorless":
                    Lang.t.get("Toutes les armes et les compétences incolores", null);
                case "curseHitOnePercent":
                    Lang.t.get("Curses left you at 1hp instead of killing you", null);
                case "cursedChestNumCurse":
                    Lang.t.get("Nombre de malédiction d'un coffre maudit", null);
                case "forcedLeftSkill":
                    Lang.t.get("Compétence de départ gauche", null);
                case "forcedLeftWeapon":
                    Lang.t.get("Arme de départ gauche", null);
                case "forcedRightSkill":
                    Lang.t.get("Compétence de départ droite", null);
                case "forcedRightWeapon":
                    Lang.t.get("Arme de départ droite", null);
                case "hasInfectionForEasyDifficulties":
                    Lang.t.get("Enable malaise", null);
                case "legendary":
                    Lang.t.get("U30_CUSTOM_MODE_LEGENDARY_OPTION", null);
                case "mutationLimit":
                    Lang.t.get("Augmenter le Nombre de mutations maximum", null);
                case "oldShopCategories":
                    Lang.t.get("Utiliser les anciennes catégories pour les magasins.", null);
                case "potionHealInfectionDisabled":
                    Lang.t.get("La potion ne soigne plus l'infection", null);
                case "prctOfInfectedFood":
                    Lang.t.get("Pourcentage de chances que la nourriture soit infecté", null);
                case "randomHead":
                    Lang.t.get("U35_CUSTOMGAME_RANDOM_HEAD_RUN_NAME", null);
                case "randomHeadEveryLevel":
                    Lang.t.get("U35_CUSTOMGAME_RANDOM_HEAD_LEVEL_NAME", null);
                case "randomSkin":
                    Lang.t.get("Enable random skin", null);
                case "randomSkinEveryLevel":
                    Lang.t.get("Randomize skin on every level", null);
                case "startingMoney":
                    Lang.t.get("Nombre d'or au départ", null);
                case "unlimitedAmmo":
                    Lang.t.get("Munitions illimitées", null);
                case "unlockFountain":
                    Lang.t.get("Fontaine de soin permanente", null);
                case "useCustomBindings":
                    Lang.t.get("Use alternate binding profile || Alt binding custom", null);
                default:
                    throw s + " field has no label";
            }
        }
        this.curPage = CGPage.CGMain;
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        this.controller = Boot.ME.controller.createAccess("CustomGame", true);
        this.bg = new BG(this, true);
        this.root.addChildAt(this.bg, 0);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "PARTIE PERSONNALISÉE", null), null, null, null);
        this.root.addChildAt(this.title, 0);
        this.mask = new h2d.Mask(0, 0, null);
        this.root.addChildAt(this.mask, 2);
        this.mainFlow = new h2d.Flow(null);
        this.mask.addChildAt(this.mainFlow, 1);
        this.mainFlow.set_isVertical(true);
        this.inter = new h2d.Interactive(this.mask.width, this.mask.height, this.mask, null);
        this.inter.propagateEvents = true;
        this.inter.onWheel = function(e: hxd.Event) {
        var arg0MainFlow2: h2d.Flow;
        var var35: Float;
        var var39: Float;
        if (this.controller == null) {
            return;
        }
        var arg0Controller: tool.Controller.ControllerAccess = this.controller;
        if (arg0Controller.parent.exclusiveId != arg0Controller.id) {
            return;
        }
        if (e.wheelDelta < 0.0) {
            var arg0MainFlow: h2d.Flow = this.mainFlow;
            var var26: Float = this.get_pixelScale() * 30.0;
            var var28: Float = arg0MainFlow.y + Std.int(var26);
            arg0MainFlow.posChanged = true;
            arg0MainFlow.y = var28;
        } else {
            if (e.wheelDelta > 0.0) {
                arg0MainFlow2 = this.mainFlow;
                var35 = this.get_pixelScale() * 30.0;
                var39 = arg0MainFlow2.y - Std.int(var35);
                arg0MainFlow2.posChanged = true;
                arg0MainFlow2.y = var39;
            }
        }
        var mainFlowY: Float = this.mainFlow.y;
        if (Std.int(this.get_pixelScale() * 5.0) < mainFlowY) {
            var arg0MainFlow3: h2d.Flow = this.mainFlow;
            var var53: Int = Std.int(this.get_pixelScale() * 5.0);
            arg0MainFlow3.posChanged = true;
            arg0MainFlow3.y = var53;
        }
        var mainFlowY2: Float = this.mainFlow.y;
        if (mainFlowY2 < this.mask.height - this.mainFlow.get_outerHeight() - Std.int(this.get_pixelScale() * 5.0)) {
            var arg0MainFlow4: h2d.Flow = this.mainFlow;
            var var69: Int = this.mask.height - this.mainFlow.get_outerHeight();
            var var21: Int = Std.int(this.get_pixelScale() * 5.0);
            arg0MainFlow4.posChanged = true;
            arg0MainFlow4.y = var69 - var21;
        }
        this.select(this.curWidgetId, true);
    };
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.mask.addChild(this.boxScroller);
        var var51: Null<Float> = 0.5;
        var var52: Null<Float> = 0.5;
        var mask2: h2d.Mask = this.mask;
        if (var52 == null) {
            var52 = 0.0;
        }
        if (var51 == null) {
            var51 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
        if (mask2 != null) {
            mask2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var51, Float);
        pivot2.centerFactorY = cast(var52, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite;
        var hSprite2: HSprite = new HSprite(Assets.ui, "selectLeftRight", 0, null);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite2.smooth = zzSmooth2;
        }
        this.selection = hSprite2;
        this.mask.addChildAt(this.selection, 0);
        this.selectionSG = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, null);
        this.mask.addChildAt(this.selectionSG, 0);
        this.cgData = CustomGameData.load(false, null);
        this.widgets = ([] : Array<Pkg_ui_CustomGame_CGWidget>);
        this.waitingForSeed = false;
        this.customPresetNameCache = ([] : Array<String>);
        for (i in 1...11) {
            this.cacheCustomPresetName(i);
        }
        this.onResize();
    }

    public function setAchievWarning(): Void {
        var langT: GetText;
        var var222: String;
        var var364: Int;
        var var373: Int;
        var var383: Int;
        if (this.achievWarning == null) {
            this.achievWarning = new Text(null, null, null);
            this.achievWarning.set_textAlign(h2d.Align.Right);
            this.achievWarning.set_textColor(16711680);
            this.root.addChildAt(this.achievWarning, 5);
        }
        var t: String = GetText.inlineL113(Lang.t, "Les modifications suivantes désactiveront l'obtention de hauts faits :", null);
        this.cgData.computeLockedItemsStatus(this.user);
        if (this.cgData.hasLockedTooManyItems) {
            t = (t : LocaleString).add(Lang.t.untranslated("\n" + GetText.inlineL113(Lang.t, "Moins de 20 armes ou actifs déverrouillés", null) + " - "));
        }
        for (dfa in this.cgData.disablingFieldAchievements()) {
            langT = Lang.t;
            switch (dfa) {
                case "authorizeDoublons":
                    var222 = Lang.t.get("Autoriser le maniement de deux armes ou actifs de même type", null);
                case "carriedInfection", "hasInfection":
                    var222 = Lang.t.get("Désactiver le malaise", null);
                case "colorless":
                    var222 = Lang.t.get("Toutes les armes et les compétences incolores", null);
                case "curseHitOnePercent":
                    var222 = Lang.t.get("Curses left you at 1hp instead of killing you", null);
                case "cursedChestNumCurse":
                    var222 = Lang.t.get("Nombre de malédiction d'un coffre maudit", null);
                case "forcedLeftSkill":
                    var222 = Lang.t.get("Compétence de départ gauche", null);
                case "forcedLeftWeapon":
                    var222 = Lang.t.get("Arme de départ gauche", null);
                case "forcedRightSkill":
                    var222 = Lang.t.get("Compétence de départ droite", null);
                case "forcedRightWeapon":
                    var222 = Lang.t.get("Arme de départ droite", null);
                case "hasInfectionForEasyDifficulties":
                    var222 = Lang.t.get("Enable malaise", null);
                case "legendary":
                    var222 = Lang.t.get("U30_CUSTOM_MODE_LEGENDARY_OPTION", null);
                case "mutationLimit":
                    var222 = Lang.t.get("Augmenter le Nombre de mutations maximum", null);
                case "oldShopCategories":
                    var222 = Lang.t.get("Utiliser les anciennes catégories pour les magasins.", null);
                case "potionHealInfectionDisabled":
                    var222 = Lang.t.get("La potion ne soigne plus l'infection", null);
                case "prctOfInfectedFood":
                    var222 = Lang.t.get("Pourcentage de chances que la nourriture soit infecté", null);
                case "randomHead":
                    var222 = Lang.t.get("U35_CUSTOMGAME_RANDOM_HEAD_RUN_NAME", null);
                case "randomHeadEveryLevel":
                    var222 = Lang.t.get("U35_CUSTOMGAME_RANDOM_HEAD_LEVEL_NAME", null);
                case "randomSkin":
                    var222 = Lang.t.get("Enable random skin", null);
                case "randomSkinEveryLevel":
                    var222 = Lang.t.get("Randomize skin on every level", null);
                case "startingMoney":
                    var222 = Lang.t.get("Nombre d'or au départ", null);
                case "unlimitedAmmo":
                    var222 = Lang.t.get("Munitions illimitées", null);
                case "unlockFountain":
                    var222 = Lang.t.get("Fontaine de soin permanente", null);
                case "useCustomBindings":
                    var222 = Lang.t.get("Use alternate binding profile || Alt binding custom", null);
                default:
                    throw dfa + " field has no label";
            }
            t = (t : LocaleString).add(langT.untranslated("\n" + var222 + " - "));
        }
        if (this.cgData.hasGPModsEnabled()) {
            t = (t : LocaleString).add(Lang.t.untranslated("\n" + GetText.inlineL113(Lang.t, "Présence de modificateur gameplay", null) + " - "));
        }
        this.achievWarning.set_text(t);
        this.achievWarning.set_visible(!this.cgData.allowAchievements(this.user) && this.curPage == CGPage.CGMain);
        var achievWarning2: Text = this.achievWarning;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var364 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var364 = hxd.Window.getInstance().get_width();
        }
        var var368: Float = var364 - Std.int(this.get_pixelScale() * 10.0);
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var373 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var373 = hxd.Window.getInstance().get_height();
        }
        var bg2: BG = this.bg;
        var var376: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v02: Null<Float> = (cast Data.gui.byId.get(var376) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + var376;
        }
        var process2: Process = bg2.process;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var383 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var383 = hxd.Window.getInstance().get_height();
        }
        var var386: Float = this.get_pixelScale() * 10.0;
        var var397: Float = var373 - cast(v02, Float) * 0.01 * var383 - Std.int(var386) - this.achievWarning.get_textHeight();
        achievWarning2.posChanged = true;
        achievWarning2.x = var368;
        achievWarning2.posChanged = true;
        achievWarning2.y = var397;
    }

    public function redraw(): Void {
        var var118: String;
        var length2: Int;
        var i1: CGPreset;
        var user2: User;
        var presetOnlyTier2: ((String) -> Void);
        var var164: (Void -> Void);
        var presetOnlyTier3: ((String) -> Void);
        var var174: (Void -> Void);
        var presetOnlyTier4: ((String) -> Void);
        var var184: (Void -> Void);
        var user3: User;
        var user4: User;
        var langT: GetText;
        var var249: String;
        var langT2: GetText;
        var var257: String;
        var get2: Dynamic;
        var presetCustom2: ((Int) -> Void);
        var var265: (Void -> Void);
        var customPresetNameCache2: Array<String>;
        var var37: Int;
        var var269: String;
        var var280: String;
        var presetCustom3: ((Int) -> Void);
        var var296: (Void -> Void);
        var customPresetNameCache3: Array<String>;
        var var301: String;
        var var312: String;
        var presetCustom4: ((Int) -> Void);
        var var328: (Void -> Void);
        var customPresetNameCache4: Array<String>;
        var var333: String;
        var var344: String;
        var presetCustom5: ((Int) -> Void);
        var var360: (Void -> Void);
        var customPresetNameCache5: Array<String>;
        var var365: String;
        var var376: String;
        var presetCustom6: ((Int) -> Void);
        var var392: (Void -> Void);
        var customPresetNameCache6: Array<String>;
        var var397: String;
        var var408: String;
        var presetCustom7: ((Int) -> Void);
        var var424: (Void -> Void);
        var customPresetNameCache7: Array<String>;
        var var429: String;
        var var440: String;
        var presetCustom8: ((Int) -> Void);
        var var456: (Void -> Void);
        var customPresetNameCache8: Array<String>;
        var var461: String;
        var var472: String;
        var presetCustom9: ((Int) -> Void);
        var var488: (Void -> Void);
        var customPresetNameCache9: Array<String>;
        var var493: String;
        var var504: String;
        var presetCustom10: ((Int) -> Void);
        var var520: (Void -> Void);
        var customPresetNameCache10: Array<String>;
        var var525: String;
        var var536: String;
        var presetCustom11: ((Int) -> Void);
        var var552: (Void -> Void);
        var customPresetNameCache11: Array<String>;
        var var557: String;
        var var568: String;
        var get3: String;
        var var643: String;
        var cgDataRandomSkin: Bool;
        var var48: ((Bool) -> Bool);
        var var49: ((Bool) -> Void);
        var get4: String;
        var var656: String;
        var cgDataRandomSkinEveryLevel: Bool;
        var var659: ((Bool) -> Bool);
        var var660: ((Bool) -> Void);
        var get5: String;
        var var683: String;
        var cgDataRandomHead: Bool;
        var var686: ((Bool) -> Bool);
        var var687: ((Bool) -> Void);
        var get6: String;
        var var698: String;
        var cgDataRandomHeadEveryLevel: Bool;
        var var701: ((Bool) -> Bool);
        var var702: ((Bool) -> Void);
        var var751: String;
        var var762: Array<h2d.Tile>;
        var var764: Bool;
        var var45: Int;
        var var47: Int;
        var var51: ((Int) -> Int);
        var var767: ((Int) -> Void);
        var var773: String;
        var var786: Array<h2d.Tile>;
        var var788: Bool;
        var var792: ((Int) -> Int);
        var var793: ((Int) -> Void);
        var var799: String;
        var var806: Array<h2d.Tile>;
        var var808: Bool;
        var var812: ((Int) -> Int);
        var var813: ((Int) -> Void);
        var var819: String;
        var var824: Array<h2d.Tile>;
        var var826: Bool;
        var var830: ((Int) -> Int);
        var var831: ((Int) -> Void);
        var var861: String;
        var var866: String;
        var cgDataFixedSeed: Int;
        var var870: ((Int) -> Int);
        var var871: ((Int) -> Void);
        var cgw: Pkg_ui_CustomGame_CGWidget;
        var v02: Null<Float>;
        var var888: Float;
        var var898: String;
        var var903: String;
        var var62: (Void -> Int);
        var var904: (Void -> Void);
        var var912: String;
        var var917: String;
        var var918: (Void -> Int);
        var var919: (Void -> Void);
        var var927: String;
        var var932: String;
        var var933: (Void -> Int);
        var var934: (Void -> Void);
        var var942: String;
        var var955: Array<h2d.Tile>;
        var var957: Bool;
        var var960: ((Int) -> Int);
        var var961: ((Int) -> Void);
        var get7: String;
        var cgDataCursedChestNumCurse: Int;
        var var976: ((Int) -> Int);
        var var977: ((Int) -> Void);
        var get8: String;
        var var986: Bool;
        var var990: ((Int) -> Int);
        var var991: ((Int) -> Void);
        var get9: String;
        var var1000: Bool;
        var var1004: ((Int) -> Int);
        var var1005: ((Int) -> Void);
        var get10: String;
        var cgDataColorless: Bool;
        var var1015: ((Bool) -> Bool);
        var var1016: ((Bool) -> Void);
        var get11: String;
        var cgDataLegendary: Bool;
        var var1026: ((Bool) -> Bool);
        var var1027: ((Bool) -> Void);
        var get12: String;
        var cgDataAuthorizeDoublons: Bool;
        var var1037: ((Bool) -> Bool);
        var var1038: ((Bool) -> Void);
        var get13: String;
        var var1053: String;
        var cgDataOldShopCategories: Bool;
        var var1056: ((Bool) -> Bool);
        var var1057: ((Bool) -> Void);
        var v03: Null<Float>;
        var var1088: Float;
        var user5: User;
        var langT3: GetText;
        var rawItemUpgradeSuffix: String;
        var var1105: String;
        var langT4: GetText;
        var var1110: String;
        var cgData2: CustomGameData;
        var var1119: Bool;
        var cgData3: CustomGameData;
        var cgDataPrctForge: Array<Float>;
        var var1123: Int;
        var cgData4: CustomGameData;
        var var1140: Float;
        var user6: User;
        var var1145: Int;
        var user7: User;
        var f_getUnlockedLootRatio2: Float;
        var var72: Int;
        var var75: __ClosureCtx_23812;
        var var74: ((Int) -> Float);
        var var1150: ((Int) -> Void);
        var var1157: String;
        var cgDataLegendariesDisabled: Bool;
        var var1161: ((Bool) -> Bool);
        var var1162: ((Bool) -> Void);
        var var1168: String;
        var cgDataForgeUndergroundDisabled: Bool;
        var var1172: ((Bool) -> Bool);
        var var1173: ((Bool) -> Void);
        var get14: String;
        var var1184: String;
        var cgDataUnlockFountain: Bool;
        var var1187: ((Bool) -> Bool);
        var var1188: ((Bool) -> Void);
        var v04: Null<Float>;
        var var1212: Float;
        var v05: Null<Float>;
        var var1242: Float;
        var v06: Null<Float>;
        var var1272: Float;
        var var1285: String;
        var var1290: String;
        var cgDataCurseHitOnePercent: Bool;
        var var1293: ((Bool) -> Bool);
        var var1294: ((Bool) -> Void);
        var get15: String;
        var cgDataUnlimitedAmmo: Bool;
        var var1304: ((Bool) -> Bool);
        var var1305: ((Bool) -> Void);
        var var1311: String;
        var var1316: String;
        var cgDataChargedObjectDisabled: Bool;
        var var1319: ((Bool) -> Bool);
        var var1320: ((Bool) -> Void);
        var var1326: String;
        var var1331: String;
        var cgDataFreeObjectDisabled: Bool;
        var var1334: ((Bool) -> Bool);
        var var1335: ((Bool) -> Void);
        var v07: Null<Float>;
        var var1359: Float;
        var v08: Null<Float>;
        var var1389: Float;
        var v09: Null<Float>;
        var var1419: Float;
        var v010: Null<Float>;
        var var1449: Float;
        var var1462: String;
        var cgDataAffixesDisabled: Bool;
        var var1466: ((Bool) -> Bool);
        var var1467: ((Bool) -> Void);
        var var1473: String;
        var cgDataOneShotProtectionDisabled: Bool;
        var var1477: ((Bool) -> Bool);
        var var1478: ((Bool) -> Void);
        var var1484: String;
        var cgDataPerkDisabled: Bool;
        var var1488: ((Bool) -> Bool);
        var var1489: ((Bool) -> Void);
        var v011: Null<Float>;
        var var1513: Float;
        var v012: Null<Float>;
        var var1543: Float;
        var v013: Null<Float>;
        var var1573: Float;
        var get16: String;
        var var1598: String;
        var cgDataHasInfectionForEasyDifficulties: Bool;
        var var1601: ((Bool) -> Bool);
        var var1602: ((Bool) -> Void);
        var get17: String;
        var var1613: String;
        var cgDataHasInfection: Bool;
        var var1617: ((Bool) -> Bool);
        var var1618: ((Bool) -> Void);
        var get18: String;
        var cgDataPotionHealInfectionDisabled: Bool;
        var var1628: ((Bool) -> Bool);
        var var1629: ((Bool) -> Void);
        var get19: String;
        var cgDataPrctOfInfectedFood: Float;
        var cgDataPrctOfInfectedFood2: Float;
        var var1645: ((Int) -> Float);
        var var1646: ((Int) -> Void);
        var allGP: Array<String>;
        var createEnum2: Dynamic;
        var e: GameplayMod;
        var gpCanBeUsedInCustom2: Bool;
        var gPModeDesc: String;
        var cgData5: CustomGameData;
        var get20: String;
        var cgDataUseCustomBindings: Bool;
        var var1712: ((Bool) -> Bool);
        var var1713: ((Bool) -> Void);
        var get21: String;
        var var1721: (Void -> Void);
        var var1727: String;
        var var1730: (Void -> Void);
        var var1753: String;
        var var1797: String;
        var var1833: String;
        var var1905: String;
        this.mainFlow.removeChildren();
        this.widgets = ([] : Array<Pkg_ui_CustomGame_CGWidget>);
        if (this.curPage == CGPage.CGMain) {
            this.createButtonWidget(GetText.inlineL113(Lang.t, "Présélection de configuration", null), null, function() {
        var var3: Int;
        var var1: CGPage = CGPage.CGPresets;
        this.curPage = var1;
        if (var1 == CGPage.CGMain) {
            var3 = this.curWidgetIdMain;
        } else {
            var3 = 0;
        }
        this.curWidgetId = var3;
        this.onResize();
    });
            this.createButtonWidget(GetText.inlineL113(Lang.t, "Équipement", null), null, function() {
        var var3: Int;
        var var1: CGPage = CGPage.CGItems;
        this.curPage = var1;
        if (var1 == CGPage.CGMain) {
            var3 = this.curWidgetIdMain;
        } else {
            var3 = 0;
        }
        this.curWidgetId = var3;
        this.onResize();
    });
            this.createButtonWidget(GetText.inlineL113(Lang.t, "Options avancées", null), null, function() {
        var var3: Int;
        var var1: CGPage = CGPage.CGDetails;
        this.curPage = var1;
        if (var1 == CGPage.CGMain) {
            var3 = this.curWidgetIdMain;
        } else {
            var3 = 0;
        }
        this.curWidgetId = var3;
        this.onResize();
    });
            this.createButtonWidget(GetText.inlineL113(Lang.t, "Alternate binding profile || Alt binding", null), null, function() {
        var var3: Int;
        var var1: CGPage = CGPage.CGBindings;
        this.curPage = var1;
        if (var1 == CGPage.CGMain) {
            var3 = this.curWidgetIdMain;
        } else {
            var3 = 0;
        }
        this.curWidgetId = var3;
        this.onResize();
    });
            this.mainFlow.addSpacing(25);
            var preset: CGPreset = this.cgData.getPreset();
            var var114: String = GetText.inlineL113(Lang.t, "Lancer la partie personnalisée", null);
            if (preset != null) {
                var118 = GetText.inlineL113(Lang.t, "(Présélection : {::name::@ST})", { _name: Lang.getCustomPresetName(preset) });
            } else {
                var118 = null;
            }
            this.createButtonWidget(var114, var118, () -> this.close(true));
        }
        if (this.curPage == CGPage.CGPresets) {
            this.createSimpleText(null, GetText.inlineL113(Lang.t, "Présélection de configuration", null));
            this.createSimpleText(null, GetText.inlineL113(Lang.t, "Les présélections appliqueront une configuration par défaut, mais vous pourrez tout à fait personnaliser d'autres options dans les onglets suivants.", null), Text.COLORS.get("ST"));
            this.createPresetRadioWidget(null, GetText.inlineL113(Lang.t, "Reset", null), GetText.inlineL113(Lang.t, "Remise à 0", null), this.presetReset, null);
            var var27: Int = 0;
            var allEnums2: Array<CGPreset> = Type.allEnums(CGPreset);
            while (var27 < allEnums2.length) {
                length2 = allEnums2.length;
                i1 = allEnums2[var27];
                var27++;
                switch (i1) {
                    case SpeedRun:
                        user2 = this.user;
                        if (!this.cgData.canUseSpeedRunPreset(this.user)) {
                            continue;
                        }
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Timer permanent, tous les éléments débloqués... Ferez vous le meilleur temps ?", null), this.presetSpeedRun, null);
                    case FullBrut:
                        presetOnlyTier2 = this.presetOnlyTier;
                        var164 = (__anon_36599).bind(this.presetOnlyTier);
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Que des armes et des compétences de type Brutalité", null), var164, null);
                    case FullTact:
                        presetOnlyTier3 = this.presetOnlyTier;
                        var174 = (__anon_36600).bind(this.presetOnlyTier);
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Que des armes et des compétences de type Tactique", null), var174, null);
                    case FullSurv:
                        presetOnlyTier4 = this.presetOnlyTier;
                        var184 = (__anon_36601).bind(this.presetOnlyTier);
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Que des armes et des compétences de type Survie", null), var184, null);
                    case FullCaC:
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Que des armes et des compétences au corps à corps", null), this.presetFullCloseCombat, null);
                    case FullDistance:
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Que des armes et des compétences à distance, sans limite de munitions !", null), this.presetFullDistance, null);
                    case GlassNinja:
                        user3 = this.user;
                        if (!this.cgData.canUseGlassNinjaPreset(this.user)) {
                            continue;
                        }
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Soyez un ninja surpuissant, mais terriblement fragile !", null), this.presetGlassNinja, null);
                    case Megafection:
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Tout est fait pour vous octroyer une mort rapide : pas de potion, infection décuplée, monstres et portes explosives...", null), this.presetMegafection, null);
                    case FireAndFlame:
                        user4 = this.user;
                        if (!this.cgData.canUseFireAndFlame(this.user)) {
                            continue;
                        }
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Seul le feu les purifieras tous !", null), this.presetFireAndFlame, null);
                    case CustomPreset1:
                        langT = Lang.t;
                        var249 = GetText.inlineL113(langT, "Présélections personnalisées", null);
                        this.createSimpleText(null, var249);
                        langT2 = Lang.t;
                        var257 = GetText.inlineL113(langT2, "Tout changement de paramètres s'enregistrera automatiquement dans la présélection personnalisée sélectionnée.", null);
                        get2 = Text.COLORS.get("ST");
                        this.createSimpleText(null, var257, get2);
                        presetCustom2 = this.presetCustom;
                        var265 = (__anon_36602).bind(this.presetCustom);
                        customPresetNameCache2 = cast this.customPresetNameCache;
                        var37 = customPresetNameCache2.length;
                        if (customPresetNameCache2[0] == null) {
                            var269 = null;
                        } else {
                            var269 = Lang.t.untranslated(this.customPresetNameCache[0]);
                        }
                        if (var269 != null) {
                            if (this.customPresetNameCache[0] == null) {
                                var280 = null;
                            } else {
                                var280 = Lang.t.untranslated(this.customPresetNameCache[0]);
                            }
                        } else {
                            var280 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, var280, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), var265, 1).hasAlt = true;
                    case CustomPreset2:
                        presetCustom3 = this.presetCustom;
                        var296 = (__anon_36603).bind(this.presetCustom);
                        customPresetNameCache3 = cast this.customPresetNameCache;
                        var37 = customPresetNameCache3.length;
                        if (customPresetNameCache3[1] == null) {
                            var301 = null;
                        } else {
                            var301 = Lang.t.untranslated(this.customPresetNameCache[1]);
                        }
                        if (var301 != null) {
                            if (this.customPresetNameCache[1] == null) {
                                var312 = null;
                            } else {
                                var312 = Lang.t.untranslated(this.customPresetNameCache[1]);
                            }
                        } else {
                            var312 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, var312, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), var296, 2).hasAlt = true;
                    case CustomPreset3:
                        presetCustom4 = this.presetCustom;
                        var328 = (__anon_36604).bind(this.presetCustom);
                        customPresetNameCache4 = cast this.customPresetNameCache;
                        var37 = customPresetNameCache4.length;
                        if (customPresetNameCache4[2] == null) {
                            var333 = null;
                        } else {
                            var333 = Lang.t.untranslated(this.customPresetNameCache[2]);
                        }
                        if (var333 != null) {
                            if (this.customPresetNameCache[2] == null) {
                                var344 = null;
                            } else {
                                var344 = Lang.t.untranslated(this.customPresetNameCache[2]);
                            }
                        } else {
                            var344 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, var344, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), var328, 3).hasAlt = true;
                    case CustomPreset4:
                        presetCustom5 = this.presetCustom;
                        var360 = (__anon_36605).bind(this.presetCustom);
                        customPresetNameCache5 = cast this.customPresetNameCache;
                        var37 = customPresetNameCache5.length;
                        if (customPresetNameCache5[3] == null) {
                            var365 = null;
                        } else {
                            var365 = Lang.t.untranslated(this.customPresetNameCache[3]);
                        }
                        if (var365 != null) {
                            if (this.customPresetNameCache[3] == null) {
                                var376 = null;
                            } else {
                                var376 = Lang.t.untranslated(this.customPresetNameCache[3]);
                            }
                        } else {
                            var376 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, var376, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), var360, 4).hasAlt = true;
                    case CustomPreset5:
                        presetCustom6 = this.presetCustom;
                        var392 = (__anon_36606).bind(this.presetCustom);
                        customPresetNameCache6 = cast this.customPresetNameCache;
                        var37 = customPresetNameCache6.length;
                        if (customPresetNameCache6[4] == null) {
                            var397 = null;
                        } else {
                            var397 = Lang.t.untranslated(this.customPresetNameCache[4]);
                        }
                        if (var397 != null) {
                            if (this.customPresetNameCache[4] == null) {
                                var408 = null;
                            } else {
                                var408 = Lang.t.untranslated(this.customPresetNameCache[4]);
                            }
                        } else {
                            var408 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, var408, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), var392, 5).hasAlt = true;
                    case CustomPreset6:
                        presetCustom7 = this.presetCustom;
                        var424 = (__anon_36607).bind(this.presetCustom);
                        customPresetNameCache7 = cast this.customPresetNameCache;
                        var37 = customPresetNameCache7.length;
                        if (customPresetNameCache7[5] == null) {
                            var429 = null;
                        } else {
                            var429 = Lang.t.untranslated(this.customPresetNameCache[5]);
                        }
                        if (var429 != null) {
                            if (this.customPresetNameCache[5] == null) {
                                var440 = null;
                            } else {
                                var440 = Lang.t.untranslated(this.customPresetNameCache[5]);
                            }
                        } else {
                            var440 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, var440, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), var424, 6).hasAlt = true;
                    case CustomPreset7:
                        presetCustom8 = this.presetCustom;
                        var456 = (__anon_36608).bind(this.presetCustom);
                        customPresetNameCache8 = cast this.customPresetNameCache;
                        var37 = customPresetNameCache8.length;
                        if (customPresetNameCache8[6] == null) {
                            var461 = null;
                        } else {
                            var461 = Lang.t.untranslated(this.customPresetNameCache[6]);
                        }
                        if (var461 != null) {
                            if (this.customPresetNameCache[6] == null) {
                                var472 = null;
                            } else {
                                var472 = Lang.t.untranslated(this.customPresetNameCache[6]);
                            }
                        } else {
                            var472 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, var472, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), var456, 7).hasAlt = true;
                    case CustomPreset8:
                        presetCustom9 = this.presetCustom;
                        var488 = (__anon_36609).bind(this.presetCustom);
                        customPresetNameCache9 = cast this.customPresetNameCache;
                        var37 = customPresetNameCache9.length;
                        if (customPresetNameCache9[7] == null) {
                            var493 = null;
                        } else {
                            var493 = Lang.t.untranslated(this.customPresetNameCache[7]);
                        }
                        if (var493 != null) {
                            if (this.customPresetNameCache[7] == null) {
                                var504 = null;
                            } else {
                                var504 = Lang.t.untranslated(this.customPresetNameCache[7]);
                            }
                        } else {
                            var504 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, var504, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), var488, 8).hasAlt = true;
                    case CustomPreset9:
                        presetCustom10 = this.presetCustom;
                        var520 = (__anon_36610).bind(this.presetCustom);
                        customPresetNameCache10 = cast this.customPresetNameCache;
                        var37 = customPresetNameCache10.length;
                        if (customPresetNameCache10[8] == null) {
                            var525 = null;
                        } else {
                            var525 = Lang.t.untranslated(this.customPresetNameCache[8]);
                        }
                        if (var525 != null) {
                            if (this.customPresetNameCache[8] == null) {
                                var536 = null;
                            } else {
                                var536 = Lang.t.untranslated(this.customPresetNameCache[8]);
                            }
                        } else {
                            var536 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, var536, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), var520, 9).hasAlt = true;
                    case CustomPreset10:
                        presetCustom11 = this.presetCustom;
                        var552 = (__anon_36611).bind(this.presetCustom);
                        customPresetNameCache11 = cast this.customPresetNameCache;
                        var37 = customPresetNameCache11.length;
                        if (customPresetNameCache11[9] == null) {
                            var557 = null;
                        } else {
                            var557 = Lang.t.untranslated(this.customPresetNameCache[9]);
                        }
                        if (var557 != null) {
                            if (this.customPresetNameCache[9] == null) {
                                var568 = null;
                            } else {
                                var568 = Lang.t.untranslated(this.customPresetNameCache[9]);
                            }
                        } else {
                            var568 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, var568, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), var552, 10).hasAlt = true;
                }
            }
        } else {
            if (this.curPage == CGPage.CGItems) {
                this.createSimpleText(null, GetText.inlineL113(Lang.t, "Enlever trop d'objets peut entrainer des cas étranges tel que l'absence de coffres, ou des étals vides chez vos marchands préférés !", null), Text.COLORS.get("ST"));
                this.createSimpleText(Assets.gameElements.getTile("metaLock", 0, (null : libs.heaps.slib.TileFlipMode)), GetText.inlineL113(Lang.t, "= Désactivera l'obtention de Haut Fait", null), Text.COLORS.get("ST"));
                this.createSimpleText(null, GetText.inlineL113(Lang.t, "Équipement de départ", null));
                this.createBaseEquipmentWidget().disableAchievement();
                for (g in this.arItemGroups) {
                    if (g != 13) {
                        this.createItemWrapper(g);
                    }
                }
                if (this.user != null && this.cgData.canRandomizeSkin(this.user)) {
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Random Skin", null));
                    get3 = Lang.t.get("Enable random skin", null);
                    var643 = GetText.inlineL113(Lang.t, "Start every run with a randomly picked outfit.", null);
                    cgDataRandomSkin = this.cgData.randomSkin;
                    var48 = function(b: Bool): Bool {
        this.cgData.randomSkin = b;
        return b;
    };
                    var49 = var48;
                    this.createToggleWidget(get3, var643, cgDataRandomSkin, var49);
                    get4 = Lang.t.get("Randomize skin on every level", null);
                    var656 = GetText.inlineL113(Lang.t, "Start every level with a outfit picked randomly", null);
                    cgDataRandomSkinEveryLevel = this.cgData.randomSkinEveryLevel;
                    var659 = function(b: Bool): Bool {
        this.cgData.randomSkinEveryLevel = b;
        return b;
    };
                    var660 = var659;
                    this.createToggleWidget(get4, var656, cgDataRandomSkinEveryLevel, var660);
                    this.createItemsGroupWidget(13);
                }
                if (this.user != null && this.cgData.canRandomizeHead(this.user)) {
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "U35_CUSTOMGAME_RANDOM_HEAD_CATEGORY", null));
                    get5 = Lang.t.get("U35_CUSTOMGAME_RANDOM_HEAD_RUN_NAME", null);
                    var683 = GetText.inlineL113(Lang.t, "U35_CUSTOMGAME_RANDOM_HEAD_RUN_DESC", null);
                    cgDataRandomHead = this.cgData.randomHead;
                    var686 = function(b: Bool): Bool {
        this.cgData.randomHead = b;
        return b;
    };
                    var687 = var686;
                    this.createToggleWidget(get5, var683, cgDataRandomHead, var687);
                    get6 = Lang.t.get("U35_CUSTOMGAME_RANDOM_HEAD_LEVEL_NAME", null);
                    var698 = GetText.inlineL113(Lang.t, "U35_CUSTOMGAME_RANDOM_HEAD_LEVEL_DESC", null);
                    cgDataRandomHeadEveryLevel = this.cgData.randomHeadEveryLevel;
                    var701 = function(b: Bool): Bool {
        this.cgData.randomHeadEveryLevel = b;
        return b;
    };
                    var702 = var701;
                    this.createToggleWidget(get6, var698, cgDataRandomHeadEveryLevel, var702);
                    this.createItemsGroupWidget(14);
                }
            } else {
                if (this.curPage == CGPage.CGDetails) {
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Si une option est décoché, le jeu se basera sur la progression de la sauvegarde en cours.", null), Text.COLORS.get("ST"));
                    this.createSimpleText(Assets.gameElements.getTile("metaLock", 0, (null : libs.heaps.slib.TileFlipMode)), GetText.inlineL113(Lang.t, "= Désactivera l'obtention de Haut Fait", null), Text.COLORS.get("ST"));
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Modifications Méta", null));
                    var751 = GetText.inlineL113(Lang.t, "Nombre de potions maximum", null);
                    var762 = [Assets.getItem("Flask1"), Assets.getItem("Flask2"), Assets.getItem("Flask3"), Assets.getItem("Flask4")];
                    var764 = this.cgData.numMaxPotions >= 0;
                    var45 = this.cgData.numMaxPotions;
                    var47 = this.user.itemMeta.getHealingsCount();
                    var51 = function(v: Int): Int {
        this.cgData.numMaxPotions = v;
        return v;
    };
                    var767 = var51;
                    this.createCustomSlider(var751, var762, var764, var45, var47, var767);
                    var773 = GetText.inlineL113(Lang.t, "Niveau du Sauvetage de l'or", null);
                    var786 = [Assets.getItem("Money1"), Assets.getItem("Money2"), Assets.getItem("Money3"), Assets.getItem("Money4"), Assets.getItem("Money5")];
                    var788 = this.cgData.numSaveMoney >= 0;
                    var45 = this.cgData.numSaveMoney;
                    var47 = this.user.itemMeta.getMetaMoneyCount();
                    var792 = function(v: Int): Int {
        this.cgData.numSaveMoney = v;
        return v;
    };
                    var793 = var792;
                    this.createCustomSlider(var773, var786, var788, var45, var47, var793);
                    var799 = GetText.inlineL113(Lang.t, "Niveau du Recyclage", null);
                    var806 = [Assets.getItem("Recycling1"), Assets.getItem("Recycling2")];
                    var808 = this.cgData.numRecycling >= 0;
                    var45 = this.cgData.numRecycling;
                    var47 = this.user.itemMeta.getRecycleCount();
                    var812 = function(v: Int): Int {
        this.cgData.numRecycling = v;
        return v;
    };
                    var813 = var812;
                    this.createCustomSlider(var799, var806, var808, var45, var47, var813);
                    var819 = GetText.inlineL113(Lang.t, "Niveau de la Forge Avancée", null);
                    var824 = [Assets.getItem("ForgeRefine1")];
                    var826 = this.cgData.numForgeRefine >= 0;
                    var45 = this.cgData.numForgeRefine;
                    var47 = this.user.itemMeta.getForgeRefineProgress();
                    var830 = function(v: Int): Int {
        this.cgData.numForgeRefine = v;
        return v;
    };
                    var831 = var830;
                    this.createCustomSlider(var819, var824, var826, var45, var47, var831);
                    this.createVariousMetaWidget();
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Modifications diverses", null));
                    if (this.user.itemMeta.hasPermanentItem("LadderKey") && this.user.itemMeta.hasPermanentItem("TeleportKey") && this.user.itemMeta.hasPermanentItem("BreakableGroundKey") && this.user.itemMeta.hasPermanentItem("WallJumpKey")) {
                        var861 = GetText.inlineL113(Lang.t, "Seed fixe", null);
                        var866 = GetText.inlineL113(Lang.t, "La génération des niveaux ne sera plus aléatoire.\nLes salles de lore seront désactivés.", null);
                        var45 = this.cgData.fixedSeed;
                        cgDataFixedSeed = this.cgData.fixedSeed;
                        var870 = function(v: Int): Int {
        this.cgData.fixedSeed = v;
        return v;
    };
                        var871 = var870;
                        this.createNumberWidget(var861, var866, var45, 6, cgDataFixedSeed != -1, var871);
                    } else {
                        cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en obtenant les 4 Runes.", null), __anon_36623);
                        v02 = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v02 == null) {
                            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
                        }
                        var888 = cast(v02, Float) * 0.01;
                        var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        if (var45 > 0) {
                            var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var45 = hxd.Window.getInstance().get_width();
                        }
                        cgw.set_paddingLeft(Std.int(var888 * var45 * 1.5));
                    }
                    var898 = GetText.inlineL113(Lang.t, "Timer par défaut", null);
                    var903 = GetText.inlineL113(Lang.t, "Le timer s'arrêtera dans les salles spéciales et quand les interfaces sont ouvertes.", null);
                    var62 = function(): Int {
        this.cgData.timerPermanent = 0;
        return 0;
    };
                    var904 = var62;
                    this.createRadioWidget(var898, var903, var904, this.cgData.timerPermanent == 0);
                    var912 = GetText.inlineL113(Lang.t, "Timer semi-permanent", null);
                    var917 = GetText.inlineL113(Lang.t, "Le timer ne s'arrêtera plus dans les salles spéciales.", null);
                    var918 = function(): Int {
        this.cgData.timerPermanent = 1;
        return 1;
    };
                    var919 = var918;
                    this.createRadioWidget(var912, var917, var919, this.cgData.timerPermanent == 1);
                    var927 = GetText.inlineL113(Lang.t, "Timer permanent", null);
                    var932 = GetText.inlineL113(Lang.t, "Le timer ne s'arrêtera plus dans les salles spéciales et quand les interfaces seront ouvertes.", null);
                    var933 = function(): Int {
        this.cgData.timerPermanent = 2;
        return 2;
    };
                    var934 = var933;
                    this.createRadioWidget(var927, var932, var934, this.cgData.timerPermanent == 2);
                    var942 = GetText.inlineL113(Lang.t, "Nombre de Cellules de Boss activés", null);
                    var955 = [Assets.getItem("BossRune1"), Assets.getItem("BossRune2"), Assets.getItem("BossRune3"), Assets.getItem("BossRune4"), Assets.getItem("BossRune5")];
                    var957 = this.cgData.numBossCells >= 0;
                    var45 = this.cgData.numBossCells;
                    var47 = this.user.br_numGot();
                    var960 = function(v: Int): Int {
        this.cgData.numBossCells = v;
        return v;
    };
                    var961 = var960;
                    this.createCustomSlider(var942, var955, var957, var45, var47, var961);
                    get7 = Lang.t.get("Nombre de malédiction d'un coffre maudit", null);
                    var45 = this.cgData.cursedChestNumCurse;
                    if (var45 != 1) {
                        var45 = this.cgData.cursedChestNumCurse;
                    } else {
                        var45 = Std.int(cast 10);
                    }
                    cgDataCursedChestNumCurse = this.cgData.cursedChestNumCurse;
                    var976 = function(v: Int): Int {
        this.cgData.cursedChestNumCurse = v;
        return v;
    };
                    var977 = var976;
                    this.createNumberWidget(get7, null, var45, 3, cgDataCursedChestNumCurse != -1, var977).disableAchievement();
                    get8 = Lang.t.get("Nombre d'or au départ", null);
                    var986 = this.cgData.startingMoney >= 0;
                    var45 = this.cgData.startingMoney;
                    var990 = function(v: Int): Int {
        this.cgData.startingMoney = v;
        return v;
    };
                    var991 = var990;
                    this.createSliderWidget(get8, null, var986, var45, 0, 50000, 1000, var991).disableAchievement();
                    get9 = Lang.t.get("Augmenter le Nombre de mutations maximum", null);
                    var1000 = this.cgData.mutationLimit >= 0;
                    var45 = this.cgData.mutationLimit;
                    var1004 = function(v: Int): Int {
        this.cgData.mutationLimit = v;
        return v;
    };
                    var1005 = var1004;
                    this.createSliderWidget(get9, null, var1000, var45, 4, 11, 1, var1005).disableAchievement();
                    get10 = Lang.t.get("Toutes les armes et les compétences incolores", null);
                    cgDataColorless = this.cgData.colorless;
                    var1015 = function(b: Bool): Bool {
        this.cgData.colorless = b;
        return b;
    };
                    var1016 = var1015;
                    this.createToggleWidget(get10, null, cgDataColorless, var1016).disableAchievement();
                    get11 = Lang.t.get("U30_CUSTOM_MODE_LEGENDARY_OPTION", null);
                    cgDataLegendary = this.cgData.legendary;
                    var1026 = function(b: Bool): Bool {
        this.cgData.legendary = b;
        return b;
    };
                    var1027 = var1026;
                    this.createToggleWidget(get11, null, cgDataLegendary, var1027).disableAchievement();
                    get12 = Lang.t.get("Autoriser le maniement de deux armes ou actifs de même type", null);
                    cgDataAuthorizeDoublons = this.cgData.authorizeDoublons;
                    var1037 = function(b: Bool): Bool {
        this.cgData.authorizeDoublons = b;
        return b;
    };
                    var1038 = var1037;
                    this.createToggleWidget(get12, null, cgDataAuthorizeDoublons, var1038).disableAchievement();
                    if (this.user.itemMeta.hasUnlockedItem("ShopCategories")) {
                        get13 = Lang.t.get("Utiliser les anciennes catégories pour les magasins.", null);
                        var1053 = GetText.inlineL113(Lang.t, "Les magasins vous laisserons choisir le type d'objet à vendre plutôt que leur couleur.", null);
                        cgDataOldShopCategories = this.cgData.oldShopCategories;
                        var1056 = function(b: Bool): Bool {
        this.cgData.oldShopCategories = b;
        return b;
    };
                        var1057 = var1056;
                        this.createToggleWidget(get13, var1053, cgDataOldShopCategories, var1057);
                    } else {
                        cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en terminant la recherche \"::researchName::\".", { _researchName: Lang.t.get((cast Data.item.byId.get("ShopCategories") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).name, null) }), __anon_36635);
                        v03 = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v03 == null) {
                            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
                        }
                        var1088 = cast(v03, Float) * 0.01;
                        var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        if (var45 > 0) {
                            var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var45 = hxd.Window.getInstance().get_width();
                        }
                        cgw.set_paddingLeft(Std.int(var1088 * var45 * 1.5));
                    }
                    for (i in 1...4) {
                        user5 = this.user;
                        if (this.user.itemMeta.f_getUnlockedLootRatio(i) > 0.0) {
                            langT3 = Lang.t;
                            rawItemUpgradeSuffix = Lang.getRawItemUpgradeSuffix(i, false);
                            var1105 = GetText.inlineL113(langT3, "Pourcentage des objets trouvés de qualité ::q::", { _q: rawItemUpgradeSuffix });
                            langT4 = Lang.t;
                            var1110 = GetText.inlineL113(langT4, "Maximum basé sur votre sauvegarde actuelle", null);
                            cgData2 = this.cgData;
                            var1119 = this.cgData.prctForge[i - 1] >= 0.0;
                            cgData3 = this.cgData;
                            cgDataPrctForge = this.cgData.prctForge;
                            var1123 = i - 1;
                            if (cgDataPrctForge[var1123] >= 0.0) {
                                cgData4 = this.cgData;
                                var1140 = this.cgData.prctForge[i - 1] * 100.0;
                            } else {
                                user6 = this.user;
                                var1140 = this.user.itemMeta.f_getUnlockedLootRatio(i) * 100.0;
                            }
                            var1145 = Std.int(var1140);
                            user7 = this.user;
                            f_getUnlockedLootRatio2 = this.user.itemMeta.f_getUnlockedLootRatio(i);
                            var72 = Std.int(f_getUnlockedLootRatio2 * 100.0);
                            var75 = __ClosureCtx_23812.Ctx(this, i);
                            var74 = (__anon_36636).bind(var75, _);
                            var1150 = var74;
                            this.createSliderWidget(var1105, var1110, var1119, var1145, 0, var72, 5, var1150);
                        }
                    }
                    var45 = this.user.br_numGot();
                    if (var45 >= 1) {
                        var1157 = GetText.inlineL113(Lang.t, "Désactiver les Armes Légendaires", null);
                        cgDataLegendariesDisabled = this.cgData.legendariesDisabled;
                        var1161 = function(b: Bool): Bool {
        this.cgData.legendariesDisabled = b;
        return b;
    };
                        var1162 = var1161;
                        this.createToggleWidget(var1157, null, cgDataLegendariesDisabled, var1162);
                        var1168 = GetText.inlineL113(Lang.t, "Désactiver la Forge Mineure", null);
                        cgDataForgeUndergroundDisabled = this.cgData.forgeUndergroundDisabled;
                        var1172 = function(b: Bool): Bool {
        this.cgData.forgeUndergroundDisabled = b;
        return b;
    };
                        var1173 = var1172;
                        this.createToggleWidget(var1168, null, cgDataForgeUndergroundDisabled, var1173);
                        get14 = Lang.t.get("Fontaine de soin permanente", null);
                        var1184 = GetText.inlineL113(Lang.t, "La fontaine de soin sera toujours disponible dans les parties de difficulté \"::diff::\" et plus.", { _diff: Lang.getDifficultyName(1) });
                        cgDataUnlockFountain = this.cgData.unlockFountain;
                        var1187 = function(b: Bool): Bool {
        this.cgData.unlockFountain = b;
        return b;
    };
                        var1188 = var1187;
                        this.createToggleWidget(get14, var1184, cgDataUnlockFountain, var1188).disableAchievement();
                    } else {
                        cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(0) }), __anon_36641);
                        v04 = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v04 == null) {
                            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
                        }
                        var1212 = cast(v04, Float) * 0.01;
                        var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        if (var45 > 0) {
                            var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var45 = hxd.Window.getInstance().get_width();
                        }
                        cgw.set_paddingLeft(Std.int(var1212 * var45 * 1.5));
                        cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(0) }), __anon_36642);
                        v05 = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v05 == null) {
                            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
                        }
                        var1242 = cast(v05, Float) * 0.01;
                        var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        if (var45 > 0) {
                            var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var45 = hxd.Window.getInstance().get_width();
                        }
                        cgw.set_paddingLeft(Std.int(var1242 * var45 * 1.5));
                        cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(0) }), __anon_36643);
                        v06 = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v06 == null) {
                            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
                        }
                        var1272 = cast(v06, Float) * 0.01;
                        var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        if (var45 > 0) {
                            var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var45 = hxd.Window.getInstance().get_width();
                        }
                        cgw.set_paddingLeft(Std.int(var1272 * var45 * 1.5));
                    }
                    var45 = this.user.br_numGot();
                    if (var45 >= 2) {
                        var1285 = GetText.inlineL113(Lang.t, "Curses left you at 1hp instead of killing you", null);
                        var1290 = GetText.inlineL113(Lang.t, "Curses won't kill you in a single hit", null);
                        cgDataCurseHitOnePercent = this.cgData.curseHitOnePercent;
                        var1293 = function(b: Bool): Bool {
        this.cgData.curseHitOnePercent = b;
        return b;
    };
                        var1294 = var1293;
                        this.createToggleWidget(var1285, var1290, cgDataCurseHitOnePercent, var1294).disableAchievement();
                        get15 = Lang.t.get("Munitions illimitées", null);
                        cgDataUnlimitedAmmo = this.cgData.unlimitedAmmo;
                        var1304 = function(b: Bool): Bool {
        this.cgData.unlimitedAmmo = b;
        return b;
    };
                        var1305 = var1304;
                        this.createToggleWidget(get15, null, cgDataUnlimitedAmmo, var1305).disableAchievement();
                        var1311 = GetText.inlineL113(Lang.t, "Désactiver les Équipements Payants", null);
                        var1316 = GetText.inlineL113(Lang.t, "Magasins, objets derrière portes dorées.", null);
                        cgDataChargedObjectDisabled = this.cgData.chargedObjectDisabled;
                        var1319 = function(b: Bool): Bool {
        this.cgData.chargedObjectDisabled = b;
        return b;
    };
                        var1320 = var1319;
                        this.createToggleWidget(var1311, var1316, cgDataChargedObjectDisabled, var1320);
                        var1326 = GetText.inlineL113(Lang.t, "Désactiver les Équipements Gratuits", null);
                        var1331 = GetText.inlineL113(Lang.t, "Objets au sol, coffres normaux et maudits, salle de lore, et autels.", null);
                        cgDataFreeObjectDisabled = this.cgData.freeObjectDisabled;
                        var1334 = function(b: Bool): Bool {
        this.cgData.freeObjectDisabled = b;
        return b;
    };
                        var1335 = var1334;
                        this.createToggleWidget(var1326, var1331, cgDataFreeObjectDisabled, var1335);
                    } else {
                        cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(1) }), __anon_36648);
                        v07 = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v07 == null) {
                            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
                        }
                        var1359 = cast(v07, Float) * 0.01;
                        var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        if (var45 > 0) {
                            var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var45 = hxd.Window.getInstance().get_width();
                        }
                        cgw.set_paddingLeft(Std.int(var1359 * var45 * 1.5));
                        cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(1) }), __anon_36649);
                        v08 = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v08 == null) {
                            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
                        }
                        var1389 = cast(v08, Float) * 0.01;
                        var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        if (var45 > 0) {
                            var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var45 = hxd.Window.getInstance().get_width();
                        }
                        cgw.set_paddingLeft(Std.int(var1389 * var45 * 1.5));
                        cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(1) }), __anon_36650);
                        v09 = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v09 == null) {
                            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
                        }
                        var1419 = cast(v09, Float) * 0.01;
                        var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        if (var45 > 0) {
                            var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var45 = hxd.Window.getInstance().get_width();
                        }
                        cgw.set_paddingLeft(Std.int(var1419 * var45 * 1.5));
                        cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(1) }), __anon_36651);
                        v010 = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v010 == null) {
                            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
                        }
                        var1449 = cast(v010, Float) * 0.01;
                        var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        if (var45 > 0) {
                            var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var45 = hxd.Window.getInstance().get_width();
                        }
                        cgw.set_paddingLeft(Std.int(var1449 * var45 * 1.5));
                    }
                    var45 = this.user.br_numGot();
                    if (var45 >= 3) {
                        var1462 = GetText.inlineL113(Lang.t, "Désactiver les Modificateurs", null);
                        cgDataAffixesDisabled = this.cgData.affixesDisabled;
                        var1466 = function(b: Bool): Bool {
        this.cgData.affixesDisabled = b;
        return b;
    };
                        var1467 = var1466;
                        this.createToggleWidget(var1462, null, cgDataAffixesDisabled, var1467);
                        var1473 = GetText.inlineL113(Lang.t, "Désactiver Protection Anti-OneShot", null);
                        cgDataOneShotProtectionDisabled = this.cgData.oneShotProtectionDisabled;
                        var1477 = function(b: Bool): Bool {
        this.cgData.oneShotProtectionDisabled = b;
        return b;
    };
                        var1478 = var1477;
                        this.createToggleWidget(var1473, null, cgDataOneShotProtectionDisabled, var1478);
                        var1484 = GetText.inlineL113(Lang.t, "Désactiver Mutations", null);
                        cgDataPerkDisabled = this.cgData.perkDisabled;
                        var1488 = function(b: Bool): Bool {
        this.cgData.perkDisabled = b;
        return b;
    };
                        var1489 = var1488;
                        this.createToggleWidget(var1484, null, cgDataPerkDisabled, var1489);
                    } else {
                        cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(2) }), __anon_36655);
                        v011 = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v011 == null) {
                            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
                        }
                        var1513 = cast(v011, Float) * 0.01;
                        var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        if (var45 > 0) {
                            var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var45 = hxd.Window.getInstance().get_width();
                        }
                        cgw.set_paddingLeft(Std.int(var1513 * var45 * 1.5));
                        cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(2) }), __anon_36656);
                        v012 = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v012 == null) {
                            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
                        }
                        var1543 = cast(v012, Float) * 0.01;
                        var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        if (var45 > 0) {
                            var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var45 = hxd.Window.getInstance().get_width();
                        }
                        cgw.set_paddingLeft(Std.int(var1543 * var45 * 1.5));
                        cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(2) }), __anon_36657);
                        v013 = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v013 == null) {
                            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
                        }
                        var1573 = cast(v013, Float) * 0.01;
                        var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        if (var45 > 0) {
                            var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var45 = hxd.Window.getInstance().get_width();
                        }
                        cgw.set_paddingLeft(Std.int(var1573 * var45 * 1.5));
                    }
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Modificateurs de l'Infection", null));
                    get16 = Lang.t.get("Enable malaise", null);
                    var1598 = GetText.inlineL113(Lang.t, "This impacts all difficulties except \"Hell\".", null);
                    cgDataHasInfectionForEasyDifficulties = this.cgData.hasInfectionForEasyDifficulties;
                    var1601 = function(b: Bool): Bool {
        this.cgData.hasInfectionForEasyDifficulties = b;
        return b;
    };
                    var1602 = var1601;
                    this.createToggleWidget(get16, var1598, cgDataHasInfectionForEasyDifficulties, var1602);
                    get17 = Lang.t.get("Désactiver le malaise", null);
                    var1613 = GetText.inlineL113(Lang.t, "This only impacts \"Hell\" difficulty.", null);
                    cgDataHasInfection = this.cgData.hasInfection;
                    var1617 = function(b: Bool): Bool {
        this.cgData.hasInfection = !b;
        return !b;
    };
                    var1618 = var1617;
                    this.createToggleWidget(get17, var1613, !cgDataHasInfection, var1618).disableAchievement();
                    get18 = Lang.t.get("La potion ne soigne plus l'infection", null);
                    cgDataPotionHealInfectionDisabled = this.cgData.potionHealInfectionDisabled;
                    var1628 = function(b: Bool): Bool {
        this.cgData.potionHealInfectionDisabled = b;
        return b;
    };
                    var1629 = var1628;
                    this.createToggleWidget(get18, null, cgDataPotionHealInfectionDisabled, var1629).disableAchievement();
                    get19 = Lang.t.get("Pourcentage de chances que la nourriture soit infecté", null);
                    cgDataPrctOfInfectedFood = this.cgData.prctOfInfectedFood;
                    cgDataPrctOfInfectedFood2 = this.cgData.prctOfInfectedFood;
                    var45 = Std.int(cgDataPrctOfInfectedFood) * 100;
                    var1645 = function(v: Int): Float {
        var var3: Float;
        var arg0CgData: CustomGameData = this.cgData;
        if (v == -1) {
            var3 = v;
        } else {
            var3 = v / 100.0;
        }
        arg0CgData.prctOfInfectedFood = var3;
        return var3;
    };
                    var1646 = var1645;
                    this.createSliderWidget(get19, null, cgDataPrctOfInfectedFood2 >= 0.0, var45, 0, 100, 5, var1646).disableAchievement();
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Modificateurs de Gameplay", null));
                    allGP = cast Type.getEnumConstructs(GameplayMod);
                    for (gp in allGP) {
                        createEnum2 = Type.createEnum(GameplayMod, gp, null);
                        e = createEnum2;
                        gpCanBeUsedInCustom2 = CustomGameData.gpCanBeUsedInCustom(e);
                        if (!gpCanBeUsedInCustom2) {
                            continue;
                        }
                        gPModeDesc = Lang.getGPModeDesc(e);
                        cgData5 = this.cgData;
                        this.createToggleWidget(gPModeDesc, null, this.cgData.gpIsEnabled(e), (__lam0: Bool) -> __anon_36662(__ClosureCtx_23816.Ctx(this, e), __lam0)).disableAchievement();
                    }
                } else {
                    if (this.curPage == CGPage.CGBindings) {
                        this.createSimpleText(null, GetText.inlineL113(Lang.t, "Alternate binding profile can only be used in Custom Mode, if the corresponding option is active. It enables binding multiple actions on the same button. || Alt binding desc", null), Text.COLORS.get("ST"));
                        this.createSimpleText(Assets.gameElements.getTile("metaLock", 0, (null : libs.heaps.slib.TileFlipMode)), GetText.inlineL113(Lang.t, "= Désactivera l'obtention de Haut Fait", null), Text.COLORS.get("ST"));
                        get20 = Lang.t.get("Use alternate binding profile || Alt binding custom", null);
                        cgDataUseCustomBindings = this.cgData.useCustomBindings;
                        var1712 = function(b: Bool): Bool {
        this.cgData.useCustomBindings = b;
        return b;
    };
                        var1713 = var1712;
                        this.createToggleWidget(get20, null, cgDataUseCustomBindings, var1713).disableAchievement();
                        get21 = Lang.t.get("Manette", null);
                        if ((() -> new Options(null, OptionsSection.S_Gamepad, true)) == null) {
                            var1721 = null;
                        } else {
                            var1721 = () -> new Options(null, OptionsSection.S_Gamepad, true);
                        }
                        this.createButtonWidget(get21, null, var1721);
                        var1727 = GetText.inlineL113(Lang.t, "Clavier - Souris", null);
                        if ((() -> new Options(null, OptionsSection.S_Keyboard, true)) == null) {
                            var1730 = null;
                        } else {
                            var1730 = () -> new Options(null, OptionsSection.S_Keyboard, true);
                        }
                        this.createButtonWidget(var1727, null, var1730);
                    }
                }
            }
        }
        this.setAchievWarning();
        var var1734: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(9);
        var var81: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = cast {};
        var81.acts = [11, 13];
        if (this.waitingForSeed) {
            var1753 = Lang.t.get("Choisir", null);
        } else {
            var1753 = Lang.t.get("Modifier", null);
        }
        var81.label = var1753;
        var81.cond = function(): Bool {
        if (!this.waitingForSeed) {
            if (this.widgets[this.curWidgetId] != null) {
                if (this.widgets[this.curWidgetId].isSlider) {
                    return this.widgets[this.curWidgetId].isEnable;
                }
            }
        }
        return false;
    };
        var1734[0] = cast var81;
        var1734[1] = cast { acts: [10, 12], label: Lang.t.get("Modifier", null), cond: () -> this.waitingForSeed };
        var var1781: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = cast {};
        var1781.acts = [22];
        if (this.curPage == CGPage.CGPresets) {
            var1797 = Lang.t.get("Alternate binding profile || Alt binding label", null);
        } else {
            if (this.curPage == CGPage.CGItems) {
                var1797 = Lang.t.get("Présélection", null);
            } else {
                if (this.curPage == CGPage.CGDetails) {
                    var1797 = Lang.t.get("Équipement", null);
                } else {
                    var1797 = Lang.t.get("Options avancées", null);
                }
            }
        }
        var1781.label = var1797;
        var1781.cond = () -> !this.waitingForSeed && this.curPage != CGPage.CGMain;
        var1734[2] = cast var1781;
        var var1817: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = cast {};
        var1817.acts = [23];
        if (this.curPage == CGPage.CGPresets) {
            var1833 = Lang.t.get("Équipement", null);
        } else {
            if (this.curPage == CGPage.CGItems) {
                var1833 = Lang.t.get("Options avancées", null);
            } else {
                if (this.curPage == CGPage.CGDetails) {
                    var1833 = Lang.t.get("Alternate binding profile || Alt binding label 2", null);
                } else {
                    var1833 = Lang.t.get("Présélection", null);
                }
            }
        }
        var1817.label = var1833;
        var1817.cond = () -> !this.waitingForSeed && this.curPage != CGPage.CGMain;
        var1734[3] = cast var1817;
        var1734[4] = cast { acts: [14], label: Lang.t.get("Activer", null), cond: () -> !this.waitingForSeed && this.curPage != CGPage.CGMain };
        var1734[5] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: () -> this.curPage == CGPage.CGMain };
        var var1889: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = cast {};
        var1889.acts = [20];
        if (this.curPage == CGPage.CGPresets) {
            var1905 = Lang.t.get("Enregistrer", null);
        } else {
            var1905 = Lang.t.get("Modifier", null);
        }
        var1889.label = var1905;
        var1889.cond = function(): Bool {
        if (!this.waitingForSeed) {
            if (this.widgets[this.curWidgetId] != null) {
                if (this.widgets[this.curWidgetId].isEnable) {
                    return this.widgets[this.curWidgetId].hasAlt;
                }
            }
        }
        return false;
    };
        var1734[6] = cast var1889;
        var1734[7] = cast { acts: [21], label: Lang.t.get("Renommer", null), cond: function(): Bool {
        if (this.curPage == CGPage.CGPresets && !this.waitingForSeed) {
            if (this.widgets[this.curWidgetId] != null) {
                if (this.widgets[this.curWidgetId].isEnable) {
                    return this.widgets[this.curWidgetId].hasAlt;
                }
            }
        }
        return false;
    } };
        var1734[8] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var1734));
    }

    public function cacheCustomPresetName(slot: Int): Void {
        var cgd: CustomGameData = CustomGameData.load(slot);
        var customPresetNameCache2: Array<String> = cast this.customPresetNameCache;
        customPresetNameCache2[slot - 1] = cgd == null ? null : cgd.customName;
    }

    public function openNextGroup(curGroup: Int): Void {
        var id: Int = this.arItemGroups.indexOf(curGroup, null);
        new CustomItemManager(this, this.arItemGroups[(id < this.arItemGroups.length - 1 ? id + 1 : 0)], null);
    }

    public function openPrevGroup(curGroup: Int): Void {
        var id: Int = this.arItemGroups.indexOf(curGroup, null);
        new CustomItemManager(this, this.arItemGroups[id > 0 ? id - 1 : this.arItemGroups.length - 1], null);
    }

    public function createPresetRadioWidget(pr_: CGPreset, str: String, subStr: String, onValidate: (Void -> Void), slotCustom: Null<Int>): Pkg_ui_CustomGame_CGWidget {
        var var69: Int;
        var var79: Int;
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        this.widgets.push(cgw);
        if (pr_ != null) {
            var bmp: HSprite = new HSprite(Assets.ui, (this.cgData.getPreset() == pr_ ? "radioButtonOn" : "radioButtonOff"), 0, null);
            if (cgw != null) {
                cgw.addChild(bmp);
            }
            var bmpPivot: SpritePivot = bmp.pivot;
            bmpPivot.centerFactorX = 0.0;
            bmpPivot.centerFactorY = 0.0;
            bmpPivot.usingFactor = true;
            bmpPivot.isUndefined = false;
            var zzSmooth3: Null<Bool> = null;
            if (zzSmooth3 != null) {
                bmp.smooth = zzSmooth3;
            }
            var pixelScale: Float = this.get_pixelScale();
            bmp.posChanged = true;
            bmp.scaleX = pixelScale;
            bmp.posChanged = true;
            bmp.scaleY = pixelScale;
        }
        var subFlow: h2d.Flow = new h2d.Flow(cgw);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        if (pr_ == null) {
            subFlow.set_paddingLeft(Std.int(this.get_pixelScale() * 24.0));
        }
        var text: Text = Assets.makeText(str, null, true, subFlow);
        text.set_textColor(16777215);
        var subText: Text = Assets.makeText(subStr, null, false, subFlow);
        subText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var69 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var69 = hxd.Window.getInstance().get_width();
        }
        text.maxWidthWanted = Std.int(var69 * 0.6);
        text.onResize();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var79 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var79 = hxd.Window.getInstance().get_width();
        }
        subText.maxWidthWanted = Std.int(var79 * 0.6);
        subText.onResize();
        cgw.onValidate = () -> {
        onValidate();
        this.cgData.setPreset(pr_);
        this.redraw();
        this.flash();
        return;
    };
        if (pr_ != null && this.cgData.getPreset() == pr_) {
            this.curWidgetId = this.widgets.indexOf(cgw, null);
        }
        if (slotCustom != null) {
            cgw.onUpdate = () -> __anon_36689(__ClosureCtx_23828.Ctx(pr_, slotCustom, this));
        }
        return cgw;
    }

    public function createSimpleText(bTile: h2d.Tile, str: String, textColor: Int = -1): Text {
        var var44: Int;
        var var56: Int;
        var flow: h2d.Flow = new h2d.Flow(this.mainFlow);
        flow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
        flow.set_verticalAlign(h2d.FlowAlign.Middle);
        var v02: Null<Float> = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
        }
        var var41: Float = cast(v02, Float) * 0.01;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var44 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var44 = hxd.Window.getInstance().get_width();
        }
        var var45: Float = var44;
        var var47: Int = Std.int(var41 * var45);
        this.mainFlow.getProperties(flow).paddingLeft = var47;
        if (bTile != null) {
            var bmp: h2d.Bitmap = new h2d.Bitmap(bTile, flow);
            var pixelScale: Float = this.get_pixelScale();
            bmp.posChanged = true;
            bmp.scaleX = pixelScale;
            bmp.posChanged = true;
            bmp.scaleY = pixelScale;
        }
        var text: Text = new Text(flow, true, null);
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var56 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var56 = hxd.Window.getInstance().get_width();
        }
        text.maxWidthWanted = Std.int(var56 * 0.75);
        text.onResize();
        if (textColor != -1) {
            text.set_textColor(textColor);
        }
        text.set_text(str);
        return text;
    }

    public function createButtonWidget(str: String, subStr: String, onVal: (Void -> Void)): Pkg_ui_CustomGame_CGWidget {
        var var36: Int;
        var var60: Int;
        var var75: Int;
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        var v02: Null<Float> = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
        }
        var var34: Float = cast(v02, Float) * 0.01;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var36 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var36 = hxd.Window.getInstance().get_width();
        }
        cgw.set_paddingLeft(Std.int(var34 * var36));
        var subFlow: h2d.Flow = new h2d.Flow(cgw);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        subFlow.set_paddingLeft(Std.int(this.get_pixelScale() * 24.0));
        var text: Text = Assets.makeText(str, null, true, subFlow);
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var60 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var60 = hxd.Window.getInstance().get_width();
        }
        text.maxWidthWanted = Std.int(var60 * 0.75);
        text.onResize();
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), false, subFlow);
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var75 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var75 = hxd.Window.getInstance().get_width();
            }
            st.maxWidthWanted = Std.int(var75 * 0.75);
            st.onResize();
        }
        cgw.onValidate = onVal;
        this.widgets.push(cgw);
        return cgw;
    }

    public function createCustomSlider(str: String, tiles: Array<h2d.Tile>, isEnable: Bool, value: Int, userMetaValue: Int, onUpdateValue: ((Int) -> Void)): Pkg_ui_CustomGame_CGWidget {
        var var9: Int;
        var bitmap: h2d.Bitmap;
        var pixelScale4: Float;
        var tile2: h2d.Tile;
        var tileWidth: Float;
        var tile3: h2d.Tile;
        var inter: h2d.Interactive;
        var statusIcon: HSprite;
        var statusIconPivot: SpritePivot;
        var pixelScale5: Float;
        var x2: Float;
        var y2: Float;
        if (value == -1 && userMetaValue != -1) {
            var9 = userMetaValue;
        } else {
            var9 = value;
        }
        value = var9;
        tiles.unshift(Assets.gameElements.getTile("forbidden", 0, (null : libs.heaps.slib.TileFlipMode)));
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, isEnable, this.mainFlow);
        cgw.isSlider = true;
        cgw.set_verticalAlign(h2d.FlowAlign.Middle);
        cgw.set_minHeight(Std.int(this.get_pixelScale() * 24.0));
        this.widgets.push(cgw);
        var hSprite: HSprite = new HSprite(Assets.ui, (isEnable ? "checkOn" : "checkOff"), 0, null);
        if (cgw != null) {
            cgw.addChild(hSprite);
        }
        var pivot4: SpritePivot = hSprite.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            hSprite.smooth = zzSmooth4;
        }
        var bmp: HSprite = hSprite;
        var pixelScale: Float = this.get_pixelScale();
        bmp.posChanged = true;
        bmp.scaleX = pixelScale;
        bmp.posChanged = true;
        bmp.scaleY = pixelScale;
        var text: Text = Assets.makeText(str, null, true, cgw);
        var var38: Int = Std.int(this.get_pixelScale() * 200.0);
        cgw.getProperties(text).minWidth = var38;
        cgw.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        var iconFlow: h2d.Flow = new h2d.Flow(cgw);
        iconFlow.set_verticalAlign(h2d.FlowAlign.Top);
        iconFlow.set_minWidth(Std.int(this.get_pixelScale() * 24.0) * 6);
        cgw.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        var var47: Null<Float> = 0.5;
        var var48: Null<Float> = 0.5;
        if (var48 == null) {
            var48 = 0.0;
        }
        if (var47 == null) {
            var47 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrowLight", 0, null);
        var zzParent1: h2d.Object<Dynamic> = null;
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite2);
        }
        var pivot5: SpritePivot = hSprite2.pivot;
        pivot5.centerFactorX = cast(var47, Float);
        pivot5.centerFactorY = cast(var48, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth5: Null<Bool> = null;
        if (zzSmooth5 != null) {
            hSprite2.smooth = zzSmooth5;
        }
        var leftArrow: HSprite = hSprite2;
        var pixelScale2: Float = this.get_pixelScale();
        leftArrow.posChanged = true;
        leftArrow.scaleX = pixelScale2;
        leftArrow.posChanged = true;
        leftArrow.scaleY = pixelScale2;
        iconFlow.addChild(leftArrow);
        iconFlow.getProperties(leftArrow).set_isAbsolute(true);
        leftArrow.set_visible(false);
        var var148: Null<Float> = 0.5;
        var var55: Null<Float> = 0.5;
        if (var55 == null) {
            var55 = 0.0;
        }
        if (var148 == null) {
            var148 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowLight", 0, null);
        var zzParent2: h2d.Object<Dynamic> = null;
        if (zzParent2 != null) {
            zzParent2.addChild(hSprite3);
        }
        var pivot6: SpritePivot = hSprite3.pivot;
        pivot6.centerFactorX = cast(var148, Float);
        pivot6.centerFactorY = cast(var55, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        var zzSmooth6: Null<Bool> = null;
        if (zzSmooth6 != null) {
            hSprite3.smooth = zzSmooth6;
        }
        var rightArrow: HSprite = hSprite3;
        rightArrow.posChanged = true;
        rightArrow.rotation = Math.PI;
        var pixelScale3: Float = this.get_pixelScale();
        rightArrow.posChanged = true;
        rightArrow.scaleX = pixelScale3;
        rightArrow.posChanged = true;
        rightArrow.scaleY = pixelScale3;
        iconFlow.addChild(rightArrow);
        iconFlow.getProperties(rightArrow).set_isAbsolute(true);
        rightArrow.set_visible(false);
        var curNum: Array<Int> = [value];
        var nums: Array<h2d.Bitmap> = ([] : Array<h2d.Bitmap>);
        iconFlow.set_visible(isEnable);
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        var tilesLength: Int = tiles.length;
        for (i in 0...tilesLength) {
            bitmap = new h2d.Bitmap(tiles[i], iconFlow);
            pixelScale4 = this.get_pixelScale();
            bitmap.posChanged = true;
            bitmap.scaleX = pixelScale4;
            bitmap.posChanged = true;
            bitmap.scaleY = pixelScale4;
            nums.push(bitmap);
            tile2 = bitmap.tile;
            tileWidth = bitmap.tile.width;
            tile3 = bitmap.tile;
            inter = new h2d.Interactive(tileWidth, bitmap.tile.height, bitmap, null);
            inter.onClick = (__lam0: hxd.Event) -> __anon_36698(__ClosureCtx_23835.Ctx(userMetaValue, onUpdateValue, cgw, curNum, nums, bitmap, this), __lam0);
            if (i == 0) {
                iconFlow.addSpacing(Std.int(this.get_pixelScale() * 10.0));
            }
        }
        iconFlow.reflow();
        var numsLength: Int = nums.length;
        for (i in 0...numsLength) {
            if (i == 0) {
                nums[i].alpha = (curNum[0] == 0 ? 1.0 : 0.15);
            } else {
                nums[i].alpha = (curNum[0] >= i ? 1.0 : 0.25);
            }
            if (userMetaValue < i && i > 0) {
                statusIcon = new HSprite(Assets.ui, "locked", 0, null);
                if (iconFlow != null) {
                    iconFlow.addChild(statusIcon);
                }
                statusIconPivot = statusIcon.pivot;
                statusIconPivot.centerFactorX = 0.0;
                statusIconPivot.centerFactorY = 0.0;
                statusIconPivot.usingFactor = true;
                statusIconPivot.isUndefined = false;
                var zzSmooth7: Null<Bool> = null;
                if (zzSmooth7 != null) {
                    statusIcon.smooth = zzSmooth7;
                }
                pixelScale5 = this.get_pixelScale();
                statusIcon.posChanged = true;
                statusIcon.scaleX = pixelScale5;
                statusIcon.posChanged = true;
                statusIcon.scaleY = pixelScale5;
                iconFlow.getProperties(statusIcon).set_isAbsolute(true);
                x2 = nums[i].x;
                y2 = nums[i].y;
                statusIcon.posChanged = true;
                statusIcon.x = x2;
                statusIcon.posChanged = true;
                statusIcon.y = y2;
            }
        }
        cgw.onToggleEnable = () -> {
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var80: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var23: LibGroup;
        var var87: HSprite;
        var var88: FrameData;
        var lastPage2: Int;
        var frameData2: FrameData;
        var var3: String = (cgw.isEnable ? "checkOn" : "checkOff");
        var zzLib0: Dynamic = null;
        if (zzLib0 != null) {
            if (zzLib0.pages == null || zzLib0.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var3 == null) {
                bmp.groupName = null;
                bmp.group = null;
                bmp.frameData = null;
            }
            if (bmp.allocated && bmp.lib != null) {
                bmp.lib.removeChild(bmp);
            }
            bmp.lib = zzLib0;
            if (bmp.allocated) {
                bmp.lib.addChild(bmp);
            }
            var pivot2: SpritePivot = bmp.pivot;
            if (pivot2.isUndefined) {
                libDefaultCenterY = bmp.lib.defaultCenterY;
                pivot3 = bmp.pivot;
                pivot3.centerFactorX = bmp.lib.defaultCenterX;
                pivot3.centerFactorY = libDefaultCenterY;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
            }
        }
        if (var3 != null && var3 != bmp.groupName) {
            bmp.groupName = var3;
        }
        if (!bmp.destroyed) {
            if (bmp.lib != null) {
                if (bmp.groupName != null) {
                    lib3 = bmp.lib;
                    groupName2 = bmp.groupName;
                    if (groupName2 == null) {
                        var80 = lib3.currentGroup;
                    } else {
                        var80 = lib3.groups.get(groupName2);
                    }
                    bmp.group = var80;
                    lib2 = bmp.lib;
                    groupName3 = bmp.groupName;
                    if (groupName3 == null) {
                        var23 = lib2.currentGroup;
                    } else {
                        var23 = lib2.groups.get(groupName3);
                    }
                    var87 = bmp;
                    if (var23 == null) {
                        var88 = null;
                    } else {
                        var88 = var23.frames[0];
                    }
                    var87.frameData = var88;
                    if (bmp.frameData == null) {
                        throw 'Unknown frame: ${bmp.groupName}(${0})';
                    }
                    if (bmp.rawTile == null) {
                        bmp.rawTile = bmp.lib.pages[bmp.frameData.page].clone();
                    } else {
                        bmp.rawTile.setTexture(bmp.lib.pages[bmp.frameData.page].innerTex);
                    }
                    lastPage2 = bmp.lastPage;
                    frameData2 = bmp.frameData;
                    if (lastPage2 != frameData2.page && bmp.onPageChange != null) {
                        bmp.onPageChange();
                    }
                    bmp.lastPage = bmp.frameData.page;
                    bmp.setFrame(0);
                } else {
                    bmp.setEmptyTexture();
                }
            } else {
                bmp.setEmptyTexture();
            }
        } else {
            bmp.setEmptyTexture();
        }
        iconFlow.set_visible(cgw.isEnable);
        var visible: Bool = rightArrow.set_visible(cgw.isEnable);
        leftArrow.set_visible(visible);
        if (!cgw.isEnable) {
            onUpdateValue(-1);
        } else {
            onUpdateValue(curNum[0]);
        }
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        this.updatePreset();
        return;
    };
        cgw.onUpdate = () -> {
        var var77: Int;
        var var85: Bool;
        var var89: Int;
        var var19: Bool;
        var var101: Int;
        var var21: Bool;
        var var111: Bool;
        var var131: Bool;
        var var140: Int;
        var var147: Array<Int>;
        var var216: Int;
        var statusIconPivot: Bool;
        var var230: Int;
        var var239: Bool;
        var var243: Int;
        var var36: Bool;
        var var253: Bool;
        var var273: Bool;
        var var283: Int;
        var var291: Int;
        var var309: Array<Int>;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[11]) && !parent2.padIsPressed(parent2.get_bindings().padB[11]) && !parent2.padIsPressed(parent2.get_bindings().padC[11])) {
                var77 = parent2.get_bindings().primary[11];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var77 >= 0) {
                    var85 = hxd.Key.isPressed(var77);
                } else {
                    var85 = false;
                }
                if (!var85) {
                    var89 = parent2.get_bindings().secondary[11];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var89 >= 0) {
                        var19 = hxd.Key.isPressed(var89);
                    } else {
                        var19 = false;
                    }
                } else {
                    var19 = true;
                }
                if (!var19) {
                    var101 = parent2.get_bindings().third[11];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var101 >= 0) {
                        var21 = hxd.Key.isPressed(var101);
                    } else {
                        var21 = false;
                    }
                    var111 = var21;
                } else {
                    var111 = true;
                }
            } else {
                var111 = true;
            }
            var131 = var111 || parent2.padIsPressed(parent2.defaultInputsForDir(11)[0]) || parent2.padIsPressed(parent2.defaultInputsForDir(11)[1]);
        } else {
            var131 = false;
        }
        if (var131) {
            if (!cgw.isEnable) {
                cgw.set_isEnable(true);
            } else {
                var140 = curNum[0];
                if (var140 > 0) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                    var147 = curNum;
                    var147[0]--;
                } else {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), null);
                }
            }
            onUpdateValue(curNum[0]);
            var indexOf2: Int = this.widgets.indexOf(cgw, null);
            this.select(indexOf2);
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
            var parent3: tool.Controller = controller3.parent;
            if (!parent3.padIsPressed(parent3.get_bindings().padA[13]) && !parent3.padIsPressed(parent3.get_bindings().padB[13]) && !parent3.padIsPressed(parent3.get_bindings().padC[13])) {
                var216 = parent3.get_bindings().primary[13];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var216 >= 0) {
                    statusIconPivot = hxd.Key.isPressed(var216);
                } else {
                    statusIconPivot = false;
                }
                if (!statusIconPivot) {
                    var230 = parent3.get_bindings().secondary[13];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var230 >= 0) {
                        var239 = hxd.Key.isPressed(var230);
                    } else {
                        var239 = false;
                    }
                } else {
                    var239 = true;
                }
                if (!var239) {
                    var243 = parent3.get_bindings().third[13];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var243 >= 0) {
                        var36 = hxd.Key.isPressed(var243);
                    } else {
                        var36 = false;
                    }
                    var253 = var36;
                } else {
                    var253 = true;
                }
            } else {
                var253 = true;
            }
            var273 = var253 || parent3.padIsPressed(parent3.defaultInputsForDir(13)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(13)[1]);
        } else {
            var273 = false;
        }
        if (var273) {
            if (!cgw.isEnable) {
                cgw.set_isEnable(true);
            } else {
                var283 = curNum[0];
                if (var283 < userMetaValue) {
                    var291 = curNum[0];
                    if (nums.length - 1 >= var291) {
                        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                        var309 = curNum;
                        var309[0]++;
                    } else {
                        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    }
                } else {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), null);
                }
            }
            onUpdateValue(curNum[0]);
            var indexOf3: Int = this.widgets.indexOf(cgw, null);
            this.select(indexOf3);
        }
        var length2: Int = nums.length;
        for (i in 0...length2) {
            if (i == 0) {
                nums[i].alpha = (curNum[0] == 0 ? 1.0 : 0.15);
            } else {
                nums[i].alpha = (curNum[0] >= i ? 1.0 : 0.25);
            }
        }
        var var371: Int = Std.int(this.get_pixelScale() * 18.0);
        var var376: Float = Math.cos(this.ftime / 10.0);
        var var379: Float = -var371 + var376 * 3.0;
        var var382: Int = iconFlow.get_outerHeight() >> 1;
        leftArrow.posChanged = true;
        leftArrow.x = var379;
        leftArrow.posChanged = true;
        leftArrow.y = var382;
        var var397: Int = tiles.length * Std.int(this.get_pixelScale() * 24.0);
        var var403: Int = Std.int(this.get_pixelScale() * 24.0);
        var var409: Float = Math.cos(this.ftime / 10.0);
        var var412: Float = var397 + var403 - var409 * 3.0;
        var var416: Int = iconFlow.get_outerHeight() >> 1;
        rightArrow.posChanged = true;
        rightArrow.x = var412;
        rightArrow.posChanged = true;
        rightArrow.y = var416;
        var visible: Bool = rightArrow.set_visible(cgw.isEnable && this.widgets[this.curWidgetId] == cgw);
        leftArrow.set_visible(visible);
        return;
    };
        cgw.onValidate = () -> {
        cgw.set_isEnable(!cgw.isEnable);
        var indexOf2: Int = this.widgets.indexOf(cgw, null);
        this.select(indexOf2);
        return;
    };
        cgw.getGlobalY = (__lam0: h2d.Object<Dynamic>) -> __anon_36702(__ClosureCtx_23843.Ctx(cgw, bmp), __lam0);
        return cgw;
    }

    public function createToggleWidget(str: String, subStr: String, isEnable: Bool, onUpdateValue: ((Bool) -> Void)): Pkg_ui_CustomGame_CGWidget {
        var var55: Int;
        var var67: Int;
        var var79: (Void -> Void);
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, isEnable, this.mainFlow);
        var bmp: HSprite = new HSprite(Assets.ui, (isEnable ? "checkOn" : "checkOff"), 0, null);
        if (cgw != null) {
            cgw.addChild(bmp);
        }
        var bmpPivot: SpritePivot = bmp.pivot;
        bmpPivot.centerFactorX = 0.0;
        bmpPivot.centerFactorY = 0.0;
        bmpPivot.usingFactor = true;
        bmpPivot.isUndefined = false;
        var zzSmooth8: Null<Bool> = null;
        if (zzSmooth8 != null) {
            bmp.smooth = zzSmooth8;
        }
        var pixelScale: Float = this.get_pixelScale();
        bmp.posChanged = true;
        bmp.scaleX = pixelScale;
        bmp.posChanged = true;
        bmp.scaleY = pixelScale;
        var subFlow: h2d.Flow = new h2d.Flow(cgw);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var text: Text = Assets.makeText(str, null, true, subFlow);
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var55 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var55 = hxd.Window.getInstance().get_width();
        }
        text.maxWidthWanted = Std.int(var55 * 0.75);
        text.onResize();
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), false, subFlow);
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var67 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var67 = hxd.Window.getInstance().get_width();
            }
            st.maxWidthWanted = Std.int(var67 * 0.75);
            st.onResize();
        }
        cgw.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        cgw.onToggleEnable = () -> {
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var77: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var23: LibGroup;
        var var84: HSprite;
        var var85: FrameData;
        var lastPage2: Int;
        var frameData2: FrameData;
        var var3: String = (cgw.isEnable ? "checkOn" : "checkOff");
        var zzLib1: Dynamic = null;
        if (zzLib1 != null) {
            if (zzLib1.pages == null || zzLib1.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var3 == null) {
                bmp.groupName = null;
                bmp.group = null;
                bmp.frameData = null;
            }
            if (bmp.allocated && bmp.lib != null) {
                bmp.lib.removeChild(bmp);
            }
            bmp.lib = zzLib1;
            if (bmp.allocated) {
                bmp.lib.addChild(bmp);
            }
            var pivot2: SpritePivot = bmp.pivot;
            if (pivot2.isUndefined) {
                libDefaultCenterY = bmp.lib.defaultCenterY;
                pivot3 = bmp.pivot;
                pivot3.centerFactorX = bmp.lib.defaultCenterX;
                pivot3.centerFactorY = libDefaultCenterY;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
            }
        }
        if (var3 != null && var3 != bmp.groupName) {
            bmp.groupName = var3;
        }
        if (!bmp.destroyed) {
            if (bmp.lib != null) {
                if (bmp.groupName != null) {
                    lib3 = bmp.lib;
                    groupName2 = bmp.groupName;
                    if (groupName2 == null) {
                        var77 = lib3.currentGroup;
                    } else {
                        var77 = lib3.groups.get(groupName2);
                    }
                    bmp.group = var77;
                    lib2 = bmp.lib;
                    groupName3 = bmp.groupName;
                    if (groupName3 == null) {
                        var23 = lib2.currentGroup;
                    } else {
                        var23 = lib2.groups.get(groupName3);
                    }
                    var84 = bmp;
                    if (var23 == null) {
                        var85 = null;
                    } else {
                        var85 = var23.frames[0];
                    }
                    var84.frameData = var85;
                    if (bmp.frameData == null) {
                        throw 'Unknown frame: ${bmp.groupName}(${0})';
                    }
                    if (bmp.rawTile == null) {
                        bmp.rawTile = bmp.lib.pages[bmp.frameData.page].clone();
                    } else {
                        bmp.rawTile.setTexture(bmp.lib.pages[bmp.frameData.page].innerTex);
                    }
                    lastPage2 = bmp.lastPage;
                    frameData2 = bmp.frameData;
                    if (lastPage2 != frameData2.page && bmp.onPageChange != null) {
                        bmp.onPageChange();
                    }
                    bmp.lastPage = bmp.frameData.page;
                    bmp.setFrame(0);
                } else {
                    bmp.setEmptyTexture();
                }
            } else {
                bmp.setEmptyTexture();
            }
        } else {
            bmp.setEmptyTexture();
        }
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        onUpdateValue(cgw.isEnable);
        this.updatePreset();
        return;
    };
        var var36: (Void -> Bool) = () -> cgw.set_isEnable(!cgw.isEnable);
        var79 = var36;
        cgw.onValidate = var79;
        this.widgets.push(cgw);
        return cgw;
    }

    public function createRadioWidget(str: String, subStr: String, onValidate: (Void -> Void), isEnable: Bool): Pkg_ui_CustomGame_CGWidget {
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        this.widgets.push(cgw);
        var bmp: HSprite = new HSprite(Assets.ui, (isEnable ? "radioButtonOn" : "radioButtonOff"), 0, null);
        if (cgw != null) {
            cgw.addChild(bmp);
        }
        var bmpPivot: SpritePivot = bmp.pivot;
        bmpPivot.centerFactorX = 0.0;
        bmpPivot.centerFactorY = 0.0;
        bmpPivot.usingFactor = true;
        bmpPivot.isUndefined = false;
        var zzSmooth9: Null<Bool> = null;
        if (zzSmooth9 != null) {
            bmp.smooth = zzSmooth9;
        }
        var pixelScale: Float = this.get_pixelScale();
        bmp.posChanged = true;
        bmp.scaleX = pixelScale;
        bmp.posChanged = true;
        bmp.scaleY = pixelScale;
        var subFlow: h2d.Flow = new h2d.Flow(cgw);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var text: Text = Assets.makeText(str, null, true, subFlow);
        text.set_textColor(16777215);
        var subText: Text = Assets.makeText(subStr, null, false, subFlow);
        subText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        cgw.onValidate = () -> {
        onValidate();
        this.redraw();
        return;
    };
        return cgw;
    }

    public function createSliderWidget(str: String, subStr: String, isEnable: Bool, value: Int, min: Int, max: Int, step: Int, onUpdateValue: ((Int) -> Void)): Pkg_ui_CustomGame_CGWidget {
        var var89: Int;
        var var100: Int;
        var v: Array<Int> = [value];
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, isEnable, this.mainFlow);
        var bmp: HSprite = new HSprite(Assets.ui, (isEnable ? "checkOn" : "checkOff"), 0, null);
        if (cgw != null) {
            cgw.addChild(bmp);
        }
        var bmpPivot: SpritePivot = bmp.pivot;
        bmpPivot.centerFactorX = 0.0;
        bmpPivot.centerFactorY = 0.0;
        bmpPivot.usingFactor = true;
        bmpPivot.isUndefined = false;
        var zzSmooth10: Null<Bool> = null;
        if (zzSmooth10 != null) {
            bmp.smooth = zzSmooth10;
        }
        var pixelScale: Float = this.get_pixelScale();
        bmp.posChanged = true;
        bmp.scaleX = pixelScale;
        bmp.posChanged = true;
        bmp.scaleY = pixelScale;
        var subFlow: h2d.Flow = new h2d.Flow(cgw);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var text: Text = Assets.makeText(str, null, true, subFlow);
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var89 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var89 = hxd.Window.getInstance().get_width();
        }
        var var91: Float = var89 * 0.4;
        var var92: Int = Std.int(var91);
        subFlow.getProperties(text).minWidth = var92;
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), false, subFlow);
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var100 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var100 = hxd.Window.getInstance().get_width();
            }
            var var103: Float = var100 * 0.4;
            var var104: Int = Std.int(var103);
            subFlow.getProperties(st).minWidth = var104;
            var var42: Int = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            if (var42 > 0) {
                var42 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var42 = hxd.Window.getInstance().get_width();
            }
            st.maxWidthWanted = Std.int(var42 * 0.75);
            st.onResize();
        }
        cgw.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        var box: UIBox = UIBox.drawBoxMain(50.0 * this.get_pixelScale(), 10.0 * this.get_pixelScale(), 0, 0, 856613, null);
        cgw.addChild(box);
        var var127: Null<Int> = 0;
        var var50: Null<Float> = 0.5;
        var var51: Null<Float> = 0.5;
        if (var51 == null) {
            var51 = 0.0;
        }
        if (var50 == null) {
            var50 = 0.0;
        }
        if (var127 == null) {
            var127 = 0;
        }
        var slider: HSprite = new HSprite(Assets.ui, "sliderButtonOff", var127, null);
        if (cgw != null) {
            cgw.addChild(slider);
        }
        var sliderPivot: SpritePivot = slider.pivot;
        sliderPivot.centerFactorX = cast(var50, Float);
        sliderPivot.centerFactorY = cast(var51, Float);
        sliderPivot.usingFactor = true;
        sliderPivot.isUndefined = false;
        var zzSmooth11: Null<Bool> = null;
        if (zzSmooth11 != null) {
            slider.smooth = zzSmooth11;
        }
        var pixelScale2: Float = this.get_pixelScale();
        slider.posChanged = true;
        slider.scaleX = pixelScale2;
        slider.posChanged = true;
        slider.scaleY = pixelScale2;
        cgw.getProperties(slider).set_isAbsolute(true);
        var inter: h2d.Interactive = new h2d.Interactive(60.0, 10.0, box, null);
        inter.posChanged = true;
        inter.x = -5.0;
        cgw.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        var valueText: Text = Assets.makeText(Lang.t.untranslated(value), null, true, cgw);
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        box.set_visible(slider.set_visible(valueText.set_visible(cgw.isEnable)));
        valueText.set_text(Std.string(v[0]));
        var updatePos: (Void -> Void) = () -> {
        var var29: Int;
        var var1: Array<Int> = v;
        var bmpPivot: Int = v[0];
        if (bmpPivot < min) {
            var29 = min;
        } else {
            var var33: Int = v[0];
            if (max < var33) {
                var29 = max;
            } else {
                var29 = v[0];
            }
        }
        var1[0] = var29;
        if (cgw.isEnable) {
            onUpdateValue(v[0]);
        } else {
            onUpdateValue(-1);
        }
        var string2: String = Std.string(v[0]);
        valueText.set_text(string2);
        var var83: Float = box.x + (box.wid + Std.int(box.padH * box.get_pixelScale()) * 2) * (v[0] / max);
        slider.posChanged = true;
        slider.x = var83;
        var var104: Float = box.y + (box.hei + Std.int(box.padV * box.get_pixelScale()) * 2 >> 1);
        slider.posChanged = true;
        slider.y = var104;
        return;
    };
        cgw.onValidate = () -> {
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var86: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var24: LibGroup;
        var var93: HSprite;
        var var94: FrameData;
        var lastPage2: Int;
        var frameData2: FrameData;
        cgw.set_isEnable(!cgw.isEnable);
        var var6: String = (cgw.isEnable ? "checkOn" : "checkOff");
        var zzLib2: Dynamic = null;
        if (zzLib2 != null) {
            if (zzLib2.pages == null || zzLib2.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var6 == null) {
                bmp.groupName = null;
                bmp.group = null;
                bmp.frameData = null;
            }
            if (bmp.allocated && bmp.lib != null) {
                bmp.lib.removeChild(bmp);
            }
            bmp.lib = zzLib2;
            if (bmp.allocated) {
                bmp.lib.addChild(bmp);
            }
            var pivot2: SpritePivot = bmp.pivot;
            if (pivot2.isUndefined) {
                libDefaultCenterY = bmp.lib.defaultCenterY;
                pivot3 = bmp.pivot;
                pivot3.centerFactorX = bmp.lib.defaultCenterX;
                pivot3.centerFactorY = libDefaultCenterY;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
            }
        }
        if (var6 != null && var6 != bmp.groupName) {
            bmp.groupName = var6;
        }
        if (!bmp.destroyed) {
            if (bmp.lib != null) {
                if (bmp.groupName != null) {
                    lib3 = bmp.lib;
                    groupName2 = bmp.groupName;
                    if (groupName2 == null) {
                        var86 = lib3.currentGroup;
                    } else {
                        var86 = lib3.groups.get(groupName2);
                    }
                    bmp.group = var86;
                    lib2 = bmp.lib;
                    groupName3 = bmp.groupName;
                    if (groupName3 == null) {
                        var24 = lib2.currentGroup;
                    } else {
                        var24 = lib2.groups.get(groupName3);
                    }
                    var93 = bmp;
                    if (var24 == null) {
                        var94 = null;
                    } else {
                        var94 = var24.frames[0];
                    }
                    var93.frameData = var94;
                    if (bmp.frameData == null) {
                        throw 'Unknown frame: ${bmp.groupName}(${0})';
                    }
                    if (bmp.rawTile == null) {
                        bmp.rawTile = bmp.lib.pages[bmp.frameData.page].clone();
                    } else {
                        bmp.rawTile.setTexture(bmp.lib.pages[bmp.frameData.page].innerTex);
                    }
                    lastPage2 = bmp.lastPage;
                    frameData2 = bmp.frameData;
                    if (lastPage2 != frameData2.page && bmp.onPageChange != null) {
                        bmp.onPageChange();
                    }
                    bmp.lastPage = bmp.frameData.page;
                    bmp.setFrame(0);
                } else {
                    bmp.setEmptyTexture();
                }
            } else {
                bmp.setEmptyTexture();
            }
        } else {
            bmp.setEmptyTexture();
        }
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        var visible2: Bool = valueText.set_visible(cgw.isEnable);
        var visible: Bool = slider.set_visible(visible2);
        box.set_visible(visible);
        cgw.reflow();
        updatePos();
        if (cgw.isEnable) {
            onUpdateValue(v[0]);
        } else {
            onUpdateValue(-1);
        }
        this.updatePreset();
        return;
    };
        cgw.onUpdate = () -> {
        var parent2: tool.Controller;
        var var78: Int;
        var var86: Bool;
        var var90: Int;
        var var21: Bool;
        var var102: Int;
        var var23: Bool;
        var var112: Bool;
        var var132: Bool;
        var var138: Bool;
        var parent3: tool.Controller;
        var var181: Int;
        var var191: Bool;
        var var195: Int;
        var var205: Bool;
        var var209: Int;
        var var26: Bool;
        var var219: Bool;
        var var281: CdInst;
        var var332: CdInst;
        var parent4: tool.Controller;
        var var399: Int;
        var var409: Bool;
        var var413: Int;
        var var423: Bool;
        var var427: Int;
        var var437: Bool;
        var var438: Bool;
        var var458: Bool;
        var var466: Bool;
        var parent5: tool.Controller;
        var var509: Int;
        var var519: Bool;
        var var523: Int;
        var var533: Bool;
        var var537: Int;
        var var36: Bool;
        var var547: Bool;
        var var618: CdInst;
        var var670: CdInst;
        var var729: Int;
        var var739: Bool;
        var var743: Int;
        var var753: Bool;
        var var757: Int;
        var var767: Bool;
        var var768: Bool;
        var var788: Bool;
        var parent7: tool.Controller;
        var var831: Int;
        var var841: Bool;
        var var845: Int;
        var var854: Bool;
        var var858: Int;
        var var38: Bool;
        var var868: Bool;
        var var888: Bool;
        var var891: Bool;
        if (!cgw.isEnable) {
            return;
        }
        var var41: Int = v[0];
        if (var41 < max) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent2 = controller2.parent;
                if (!parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13]) && !parent2.padIsDown(parent2.get_bindings().padC[13])) {
                    var78 = parent2.get_bindings().primary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var78 >= 0) {
                        var86 = hxd.Key.isDown(var78);
                    } else {
                        var86 = false;
                    }
                    if (!var86) {
                        var90 = parent2.get_bindings().secondary[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var90 >= 0) {
                            var21 = hxd.Key.isDown(var90);
                        } else {
                            var21 = false;
                        }
                    } else {
                        var21 = true;
                    }
                    if (!var21) {
                        var102 = parent2.get_bindings().third[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var102 >= 0) {
                            var23 = hxd.Key.isDown(var102);
                        } else {
                            var23 = false;
                        }
                        var112 = var23;
                    } else {
                        var112 = true;
                    }
                } else {
                    var112 = true;
                }
                var132 = var112 || parent2.padIsDown(parent2.defaultInputsForDir(13)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(13)[1]);
            } else {
                var132 = false;
            }
            var138 = var132 && !this.cd.fastCheck.exists(272629760);
        } else {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                parent3 = controller4.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[13]) && !parent3.padIsPressed(parent3.get_bindings().padB[13]) && !parent3.padIsPressed(parent3.get_bindings().padC[13])) {
                    var181 = parent3.get_bindings().primary[13];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var181 >= 0) {
                        var191 = hxd.Key.isPressed(var181);
                    } else {
                        var191 = false;
                    }
                    if (!var191) {
                        var195 = parent3.get_bindings().secondary[13];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var195 >= 0) {
                            var205 = hxd.Key.isPressed(var195);
                        } else {
                            var205 = false;
                        }
                    } else {
                        var205 = true;
                    }
                    if (!var205) {
                        var209 = parent3.get_bindings().third[13];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var209 >= 0) {
                            var26 = hxd.Key.isPressed(var209);
                        } else {
                            var26 = false;
                        }
                        var219 = var26;
                    } else {
                        var219 = true;
                    }
                } else {
                    var219 = true;
                }
                var138 = var219 || parent3.padIsPressed(parent3.defaultInputsForDir(13)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(13)[1]);
            } else {
                var138 = false;
            }
        }
        if (var138) {
            var var240: Array<Int> = v;
            var240[0] = var240[0] + step;
            var cd3: Cooldown = this.cd;
            var cd2: Cooldown = this.cd;
            var var262: Float = Math.ffloor((this.cd.fastCheck.exists(276824064) ? 0.06 : 0.2) * cd2.baseFps * 1000.0) / 1000.0;
            var var31: CdInst = cd3._getCdObject(272629760);
            if (var31 == null || !(var262 < var31.frames) || !false) {
                if (var262 <= 0.0) {
                    if (var31 != null) {
                        cd3.cdList.remove(var31);
                        var31.frames = 0.0;
                        var31.cb = null;
                        cd3.fastCheck.remove(var31.k);
                    }
                } else {
                    cd3.fastCheck.set(272629760, true);
                    if (var31 != null) {
                        var31.frames = var262;
                    } else {
                        cd3.cdList.push(new CdInst(272629760, var262));
                    }
                }
                var zzCb0: (Void -> Dynamic) = null;
                if (zzCb0 != null) {
                    if (var262 <= 0.0) {
                        (zzCb0 : () -> Dynamic)();
                    } else {
                        var281 = cd3._getCdObject(272629760);
                        if (var281 == null) {
                            throw 'cannot bind onComplete(${272629760}): cooldown ${272629760} isn\'t running';
                        }
                        var281.cb = null;
                    }
                }
            }
            var cd4: Cooldown = this.cd;
            var var308: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var var311: CdInst = cd4._getCdObject(276824064);
            if (var311 == null || !(var308 < var311.frames) || !false) {
                if (var308 <= 0.0) {
                    if (var311 != null) {
                        cd4.cdList.remove(var311);
                        var311.frames = 0.0;
                        var311.cb = null;
                        cd4.fastCheck.remove(var311.k);
                    }
                } else {
                    cd4.fastCheck.set(276824064, true);
                    if (var311 != null) {
                        var311.frames = var308;
                    } else {
                        cd4.cdList.push(new CdInst(276824064, var308));
                    }
                }
                var zzCb1: (Void -> Dynamic) = null;
                if (zzCb1 != null) {
                    if (var308 <= 0.0) {
                        (zzCb1 : () -> Dynamic)();
                    } else {
                        var332 = cd4._getCdObject(276824064);
                        if (var332 == null) {
                            throw 'cannot bind onComplete(${276824064}): cooldown ${276824064} isn\'t running';
                        }
                        var332.cb = null;
                    }
                }
            }
            updatePos();
        }
        var var352: Int = v[0];
        if (min < var352) {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                parent4 = controller5.parent;
                if (!parent4.padIsDown(parent4.get_bindings().padA[11]) && !parent4.padIsDown(parent4.get_bindings().padB[11]) && !parent4.padIsDown(parent4.get_bindings().padC[11])) {
                    var399 = parent4.get_bindings().primary[11];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var399 >= 0) {
                        var409 = hxd.Key.isDown(var399);
                    } else {
                        var409 = false;
                    }
                    if (!var409) {
                        var413 = parent4.get_bindings().secondary[11];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var413 >= 0) {
                            var423 = hxd.Key.isDown(var413);
                        } else {
                            var423 = false;
                        }
                    } else {
                        var423 = true;
                    }
                    if (!var423) {
                        var427 = parent4.get_bindings().third[11];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var427 >= 0) {
                            var437 = hxd.Key.isDown(var427);
                        } else {
                            var437 = false;
                        }
                        var438 = var437;
                    } else {
                        var438 = true;
                    }
                } else {
                    var438 = true;
                }
                var458 = var438 || parent4.padIsDown(parent4.defaultInputsForDir(11)[0]) || parent4.padIsDown(parent4.defaultInputsForDir(11)[1]);
            } else {
                var458 = false;
            }
            var466 = var458 && !this.cd.fastCheck.exists(272629760);
        } else {
            var controller6: tool.Controller.ControllerAccess = this.controller;
            if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                parent5 = controller6.parent;
                if (!parent5.padIsPressed(parent5.get_bindings().padA[11]) && !parent5.padIsPressed(parent5.get_bindings().padB[11]) && !parent5.padIsPressed(parent5.get_bindings().padC[11])) {
                    var509 = parent5.get_bindings().primary[11];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var509 >= 0) {
                        var519 = hxd.Key.isPressed(var509);
                    } else {
                        var519 = false;
                    }
                    if (!var519) {
                        var523 = parent5.get_bindings().secondary[11];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var523 >= 0) {
                            var533 = hxd.Key.isPressed(var523);
                        } else {
                            var533 = false;
                        }
                    } else {
                        var533 = true;
                    }
                    if (!var533) {
                        var537 = parent5.get_bindings().third[11];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var537 >= 0) {
                            var36 = hxd.Key.isPressed(var537);
                        } else {
                            var36 = false;
                        }
                        var547 = var36;
                    } else {
                        var547 = true;
                    }
                } else {
                    var547 = true;
                }
                var466 = var547 || parent5.padIsPressed(parent5.defaultInputsForDir(11)[0]) || parent5.padIsPressed(parent5.defaultInputsForDir(11)[1]);
            } else {
                var466 = false;
            }
        }
        if (var466) {
            var var568: Array<Int> = v;
            var568[0] = var568[0] - step;
            var cd5: Cooldown = this.cd;
            var cd6: Cooldown = this.cd;
            var var594: Float = Math.ffloor((this.cd.fastCheck.exists(276824064) ? 0.06 : 0.2) * cd6.baseFps * 1000.0) / 1000.0;
            var var597: CdInst = cd5._getCdObject(272629760);
            if (var597 == null || !(var594 < var597.frames) || !false) {
                if (var594 <= 0.0) {
                    if (var597 != null) {
                        cd5.cdList.remove(var597);
                        var597.frames = 0.0;
                        var597.cb = null;
                        cd5.fastCheck.remove(var597.k);
                    }
                } else {
                    cd5.fastCheck.set(272629760, true);
                    if (var597 != null) {
                        var597.frames = var594;
                    } else {
                        cd5.cdList.push(new CdInst(272629760, var594));
                    }
                }
                var zzCb2: (Void -> Dynamic) = null;
                if (zzCb2 != null) {
                    if (var594 <= 0.0) {
                        (zzCb2 : () -> Dynamic)();
                    } else {
                        var618 = cd5._getCdObject(272629760);
                        if (var618 == null) {
                            throw 'cannot bind onComplete(${272629760}): cooldown ${272629760} isn\'t running';
                        }
                        var618.cb = null;
                    }
                }
            }
            var cd7: Cooldown = this.cd;
            var var646: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var var649: CdInst = cd7._getCdObject(276824064);
            if (var649 == null || !(var646 < var649.frames) || !false) {
                if (var646 <= 0.0) {
                    if (var649 != null) {
                        cd7.cdList.remove(var649);
                        var649.frames = 0.0;
                        var649.cb = null;
                        cd7.fastCheck.remove(var649.k);
                    }
                } else {
                    cd7.fastCheck.set(276824064, true);
                    if (var649 != null) {
                        var649.frames = var646;
                    } else {
                        cd7.cdList.push(new CdInst(276824064, var646));
                    }
                }
                var zzCb3: (Void -> Dynamic) = null;
                if (zzCb3 != null) {
                    if (var646 <= 0.0) {
                        (zzCb3 : () -> Dynamic)();
                    } else {
                        var670 = cd7._getCdObject(276824064);
                        if (var670 == null) {
                            throw 'cannot bind onComplete(${276824064}): cooldown ${276824064} isn\'t running';
                        }
                        var670.cb = null;
                    }
                }
            }
            updatePos();
        }
        var controller7: tool.Controller.ControllerAccess = this.controller;
        if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
            var parent6: tool.Controller = controller7.parent;
            if (!parent6.padIsDown(parent6.get_bindings().padA[13]) && !parent6.padIsDown(parent6.get_bindings().padB[13]) && !parent6.padIsDown(parent6.get_bindings().padC[13])) {
                var729 = parent6.get_bindings().primary[13];
                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var729 >= 0) {
                    var739 = hxd.Key.isDown(var729);
                } else {
                    var739 = false;
                }
                if (!var739) {
                    var743 = parent6.get_bindings().secondary[13];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var743 >= 0) {
                        var753 = hxd.Key.isDown(var743);
                    } else {
                        var753 = false;
                    }
                } else {
                    var753 = true;
                }
                if (!var753) {
                    var757 = parent6.get_bindings().third[13];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var757 >= 0) {
                        var767 = hxd.Key.isDown(var757);
                    } else {
                        var767 = false;
                    }
                    var768 = var767;
                } else {
                    var768 = true;
                }
            } else {
                var768 = true;
            }
            var788 = var768 || parent6.padIsDown(parent6.defaultInputsForDir(13)[0]) || parent6.padIsDown(parent6.defaultInputsForDir(13)[1]);
        } else {
            var788 = false;
        }
        if (!var788) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent7 = controller3.parent;
                if (!parent7.padIsDown(parent7.get_bindings().padA[11]) && !parent7.padIsDown(parent7.get_bindings().padB[11]) && !parent7.padIsDown(parent7.get_bindings().padC[11])) {
                    var831 = parent7.get_bindings().primary[11];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var831 >= 0) {
                        var841 = hxd.Key.isDown(var831);
                    } else {
                        var841 = false;
                    }
                    if (!var841) {
                        var845 = parent7.get_bindings().secondary[11];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var845 >= 0) {
                            var854 = hxd.Key.isDown(var845);
                        } else {
                            var854 = false;
                        }
                    } else {
                        var854 = true;
                    }
                    if (!var854) {
                        var858 = parent7.get_bindings().third[11];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var858 >= 0) {
                            var38 = hxd.Key.isDown(var858);
                        } else {
                            var38 = false;
                        }
                        var868 = var38;
                    } else {
                        var868 = true;
                    }
                } else {
                    var868 = true;
                }
                var888 = var868 || parent7.padIsDown(parent7.defaultInputsForDir(11)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(11)[1]);
            } else {
                var888 = false;
            }
            var891 = !var888;
        } else {
            var891 = false;
        }
        if (var891) {
            var cd8: Cooldown = this.cd;
            for (var899 in cd8.cdList) {
                if (var899.k == 276824064) {
                    cd8.cdList.remove(var899);
                    var899.frames = 0.0;
                    var899.cb = null;
                    cd8.fastCheck.remove(var899.k);
                    break;
                }
            }
        }
        return;
    };
        var mouseIsDown: Array<Dynamic> = [false];
        inter.onMove = (__lam0: hxd.Event) -> __anon_36709(__ClosureCtx_23859.Ctx(min, max, step, v, updatePos, mouseIsDown), __lam0);
        inter.onPush = (__lam0: hxd.Event) -> __anon_36710(__ClosureCtx_23859.Ctx(min, max, step, v, updatePos, mouseIsDown), __lam0);
        inter.onRelease = inter.onOut = (e) -> mouseIsDown[0] = false;
        cgw.reflow();
        updatePos();
        this.widgets.push(cgw);
        return cgw;
    }

    public function createBaseEquipmentWidget(): Pkg_ui_CustomGame_CGWidget {
        var var34: Int;
        var ii: tool.InventItem;
        var i: Int;
        var wrapper: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        wrapper.set_multiline(true);
        wrapper.set_horizontalSpacing(wrapper.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0)));
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var34 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var34 = hxd.Window.getInstance().get_width();
        }
        wrapper.set_maxWidth(var34);
        wrapper.isItem = true;
        this.widgets.push(wrapper);
        if (this.cgData.forcedLeftWeapon != null) {
            ii = tool.InventItem.fromItem(this.cgData.forcedLeftWeapon.id, null);
        } else {
            ii = null;
        }
        if (ii != null) {
            i = 0;
            var forcedLeftWeaponForgeLevel: Int = this.cgData.forcedLeftWeapon.forgeLevel;
            while (i < forcedLeftWeaponForgeLevel) {
                i++;
                ii.addAffix("QualityUp");
            }
        }
        (new Skill(2, wrapper)).useItem(ii);
        if (this.cgData.forcedRightWeapon != null) {
            ii = tool.InventItem.fromItem(this.cgData.forcedRightWeapon.id, null);
        } else {
            ii = null;
        }
        if (ii != null) {
            i = 0;
            var forcedRightWeaponForgeLevel: Int = this.cgData.forcedRightWeapon.forgeLevel;
            while (i < forcedRightWeaponForgeLevel) {
                i++;
                ii.addAffix("QualityUp");
            }
        }
        (new Skill(3, wrapper)).useItem(ii);
        if (this.cgData.forcedLeftSkill != null) {
            ii = tool.InventItem.fromItem(this.cgData.forcedLeftSkill.id, null);
        } else {
            ii = null;
        }
        if (ii != null) {
            i = 0;
            var forcedLeftSkillForgeLevel: Int = this.cgData.forcedLeftSkill.forgeLevel;
            while (i < forcedLeftSkillForgeLevel) {
                i++;
                ii.addAffix("QualityUp");
            }
        }
        (new Skill(5, wrapper)).useItem(ii);
        if (this.cgData.forcedRightSkill != null) {
            ii = tool.InventItem.fromItem(this.cgData.forcedRightSkill.id, null);
        } else {
            ii = null;
        }
        if (ii != null) {
            i = 0;
            var forcedRightSkillForgeLevel: Int = this.cgData.forcedRightSkill.forgeLevel;
            while (i < forcedRightSkillForgeLevel) {
                i++;
                ii.addAffix("QualityUp");
            }
        }
        (new Skill(4, wrapper)).useItem(ii);
        wrapper.reflow();
        wrapper.onValidate = () -> new CustomItemChooser(this);
        return wrapper;
    }

    public function createVariousMetaWidget(): Void {
        var var37: Int;
        var var21: ((Dynamic, Dynamic) -> Int);
        var iw: Pkg_ui_CustomGame_CGWidget;
        var items: Array<Pkg_ui_CustomGame_CGWidget> = ([] : Array<Pkg_ui_CustomGame_CGWidget>);
        var wrapper: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        wrapper.set_multiline(true);
        wrapper.set_horizontalSpacing(wrapper.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0)));
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var37 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var37 = hxd.Window.getInstance().get_width();
        }
        wrapper.set_maxWidth(var37);
        wrapper.isItem = true;
        this.widgets.push(wrapper);
        var metas: Array<String> = ["RandomCC", "RandomBow", "RandomShield", "ShopRerolls", "ShopCategories", "PokebombUnlock", "ArmoryUnlock", "ExploKey"];
        var var20: ((String, String) -> Int) = (a, b) -> (this.user.itemMeta.hasUnlockedItem(a) && !this.user.itemMeta.hasUnlockedItem(b) ? -1 : 1);
        if (var20 == null) {
            var21 = null;
        } else {
            var21 = (__anon_6724).bind(var20, _, _);
        }
        metas.sort(var21);
        for (s in metas) {
            if (!this.user.itemMeta.hasUnlockedItem(s) && this.cgData.itemIsLocked(s)) {
                this.cgData.unlockItem(s);
            }
            iw = this.createItemWidget(s, wrapper);
            items.push(iw);
        }
        wrapper.reflow();
        wrapper.onValidate = () -> new CustomItemManager(this, null, cast metas);
    }

    public function createItemsGroupWidget(group: Int): Void {
        var var50: Int;
        var var26: Array<{ var tag: String; }>;
        var var34: Bool;
        var var36: ((Dynamic, Dynamic) -> Int);
        var iw: Pkg_ui_CustomGame_CGWidget;
        var items: Array<Pkg_ui_CustomGame_CGWidget> = ([] : Array<Pkg_ui_CustomGame_CGWidget>);
        var wrapper: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        wrapper.set_multiline(true);
        wrapper.set_horizontalSpacing(wrapper.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0)));
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var50 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var50 = hxd.Window.getInstance().get_width();
        }
        wrapper.set_maxWidth(var50);
        wrapper.isItem = true;
        this.widgets.push(wrapper);
        var groupItems: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }> = cast (cast (Data.item.all)).copy();
        var var23: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }> = ([] : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>);
        for (var27 in groupItems) {
            if (var27.group == group) {
                var26 = ([] : Array<{ var tag: String; }>);
                for (var31 in var27.tags) {
                    if (var31.tag == "NotRealItem") {
                        var26.push(var31);
                    }
                }
                var34 = var26.length == 0;
            } else {
                var34 = false;
            }
            if (var34) {
                var23.push(var27);
            }
        }
        groupItems = var23;
        var var35: (({ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }, { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }) -> Int) = (a, b) -> (this.user.itemMeta.hasUnlockedItem(a.id) && !this.user.itemMeta.hasUnlockedItem(b.id) ? -1 : 1);
        var36 = var35;
        groupItems.sort(var36);
        for (groupItem in groupItems) {
            if (tool.DLC.itemIsPressHidden(groupItem.id)) {
                continue;
            }
            if (!this.user.itemMeta.hasUnlockedItem(groupItem.id) && this.cgData.itemIsLocked(groupItem.id)) {
                this.cgData.unlockItem(groupItem.id);
            }
            iw = this.createItemWidget(groupItem.id, wrapper);
            items.push(iw);
        }
        wrapper.reflow();
        wrapper.onValidate = () -> {
        var var1: Array<String> = ([] : Array<String>);
        for (var9 in groupItems) {
            var1.push(var9.id);
        }
        new CustomItemManager(this, null, var1);
        return;
    };
    }

    public function createItemWrapper(group: Int): Void {
        var var49: Int;
        var var30: ((Dynamic, Dynamic) -> Int);
        var iw: Pkg_ui_CustomGame_CGWidget;
        var var71: Int;
        var groupName: Text = this.createSimpleText(null, Lang.getGroupName(group, true));
        var items: Array<Pkg_ui_CustomGame_CGWidget> = ([] : Array<Pkg_ui_CustomGame_CGWidget>);
        var wrapper: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        wrapper.set_multiline(true);
        wrapper.set_horizontalSpacing(wrapper.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0)));
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var49 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var49 = hxd.Window.getInstance().get_width();
        }
        wrapper.set_maxWidth(var49);
        wrapper.isItem = true;
        this.widgets.push(wrapper);
        var all: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }> = cast (cast (Data.item.all)).copy();
        var var29: (({ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }, { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }) -> Int) = function(a, b): Int {
        if (this.user.itemMeta.hasUnlockedItem(a.id) == this.user.itemMeta.hasUnlockedItem(b.id)) {
            return -Reflect.compare((a : Data.Item).tier1, (b : Data.Item).tier1);
        }
        return (this.user.itemMeta.hasUnlockedItem(a.id) ? -1 : 1);
    };
        var30 = var29;
        all.sort(var30);
        for (s in all) {
            if (s.group == group && s.droppable && !tool.DLC.itemIsPressHidden(s.id)) {
                if (!this.user.itemMeta.hasUnlockedItem(s.id) && this.cgData.itemIsLocked(s.id)) {
                    this.cgData.unlockItem(s.id);
                }
                iw = this.createItemWidget(s.id, wrapper);
                var71 = Std.int(this.get_pixelScale() * 24.0);
                wrapper.getProperties(iw).minWidth = var71;
                items.push(iw);
            }
        }
        wrapper.reflow();
        wrapper.onValidate = () -> new CustomItemManager(this, group, null);
    }

    public function createItemWidget(id: String, parent: h2d.Object<Dynamic>): Pkg_ui_CustomGame_CGWidget {
        var bmp: h2d.Drawable;
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, parent);
        cgw.set_paddingLeft(0);
        cgw.isItem = true;
        var isLocked: Bool = !this.user.itemMeta.hasUnlockedItem(id);
        if (isLocked) {
            var hSprite: HSprite = new HSprite(Assets.ui, "locked", 0, null);
            if (cgw != null) {
                cgw.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            var zzSmooth12: Null<Bool> = null;
            if (zzSmooth12 != null) {
                hSprite.smooth = zzSmooth12;
            }
            bmp = hSprite;
        } else {
            bmp = Icon.createItemIcon(id, cgw);
        }
        var pixelScale: Float = this.get_pixelScale();
        bmp.posChanged = true;
        bmp.scaleX = pixelScale;
        bmp.posChanged = true;
        bmp.scaleY = pixelScale;
        cgw.onBeforeReflow = () -> __anon_36731(__ClosureCtx_23870.Ctx(id, isLocked, bmp, this));
        cgw.set_enableInteractive(false);
        cgw.reflow();
        return cgw;
    }

    public function createNumberWidget(str: String, subStr: String, value: Int, numDigit: Int, isEnable: Bool, onUpdateValue: ((Int) -> Void)): Pkg_ui_CustomGame_CGWidget {
        var var114: Int;
        var nText: Text;
        var var76: Int;
        var inter: h2d.Interactive;
        var var250: String;
        var var255: (Void -> Void);
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, isEnable, this.mainFlow);
        cgw.set_verticalAlign(h2d.FlowAlign.Top);
        cgw.hasAlt = true;
        this.widgets.push(cgw);
        var hSprite: HSprite = new HSprite(Assets.ui, (isEnable ? "checkOn" : "checkOff"), 0, null);
        if (cgw != null) {
            cgw.addChild(hSprite);
        }
        var pivot4: SpritePivot = hSprite.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth13: Null<Bool> = null;
        if (zzSmooth13 != null) {
            hSprite.smooth = zzSmooth13;
        }
        var bmp: HSprite = hSprite;
        var pixelScale: Float = this.get_pixelScale();
        bmp.posChanged = true;
        bmp.scaleX = pixelScale;
        bmp.posChanged = true;
        bmp.scaleY = pixelScale;
        var mainFlow: h2d.Flow = new h2d.Flow(cgw);
        mainFlow.set_isVertical(true);
        mainFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var114 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var114 = hxd.Window.getInstance().get_width();
        }
        mainFlow.set_minWidth(mainFlow.set_maxWidth(Std.int(var114 * 0.33)));
        var text: Text = Assets.makeText(str, null, true, mainFlow);
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        text.maxWidthWanted = cast(mainFlow.minWidth, Int);
        text.onResize();
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), false, mainFlow);
            st.maxWidthWanted = cast(mainFlow.minWidth, Int);
            st.onResize();
        }
        var numFlow: h2d.Flow = new h2d.Flow(cgw);
        numFlow.set_visible(isEnable);
        numFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var nums: Array<Text> = ([] : Array<Text>);
        var curNum: Array<Int> = [0];
        var sel: h2d.TileGroup.ScaleGrid = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, null);
        numFlow.addChild(sel);
        numFlow.getProperties(sel).set_isAbsolute(true);
        sel.set_width(Std.int(this.get_pixelScale() * 12.0));
        sel.set_height(Std.int(this.get_pixelScale() * 19.0));
        sel.set_visible(false);
        var var57: Null<Float> = 0.5;
        var var58: Null<Float> = 0.5;
        if (var58 == null) {
            var58 = 0.0;
        }
        if (var57 == null) {
            var57 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrowLight", 0, null);
        var zzParent3: h2d.Object<Dynamic> = null;
        if (zzParent3 != null) {
            zzParent3.addChild(hSprite2);
        }
        var pivot5: SpritePivot = hSprite2.pivot;
        pivot5.centerFactorX = cast(var57, Float);
        pivot5.centerFactorY = cast(var58, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth14: Null<Bool> = null;
        if (zzSmooth14 != null) {
            hSprite2.smooth = zzSmooth14;
        }
        var upArrow: HSprite = hSprite2;
        upArrow.posChanged = true;
        upArrow.rotation = Math.PI * 0.5;
        var var187: Float = this.get_pixelScale() * 0.5;
        upArrow.posChanged = true;
        upArrow.scaleX = var187;
        upArrow.posChanged = true;
        upArrow.scaleY = var187;
        numFlow.addChild(upArrow);
        numFlow.getProperties(upArrow).set_isAbsolute(true);
        upArrow.set_visible(false);
        var var196: Null<Float> = 0.5;
        var var66: Null<Float> = 0.5;
        if (var66 == null) {
            var66 = 0.0;
        }
        if (var196 == null) {
            var196 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowLight", 0, null);
        var zzParent4: h2d.Object<Dynamic> = null;
        if (zzParent4 != null) {
            zzParent4.addChild(hSprite3);
        }
        var pivot6: SpritePivot = hSprite3.pivot;
        pivot6.centerFactorX = cast(var196, Float);
        pivot6.centerFactorY = cast(var66, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        var zzSmooth15: Null<Bool> = null;
        if (zzSmooth15 != null) {
            hSprite3.smooth = zzSmooth15;
        }
        var downArrow: HSprite = hSprite3;
        downArrow.posChanged = true;
        downArrow.rotation = -Math.PI * 0.5;
        var var220: Float = this.get_pixelScale() * 0.5;
        downArrow.posChanged = true;
        downArrow.scaleX = var220;
        downArrow.posChanged = true;
        downArrow.scaleY = var220;
        numFlow.addChild(downArrow);
        numFlow.getProperties(downArrow).set_isAbsolute(true);
        downArrow.set_visible(false);
        cgw.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        if (value < 0) {
            value = 0;
        }
        var valueText: String = StringTools.lpad(Std.string(value), "0", numDigit);
        for (i in 0...numDigit) {
            nText = new Text(numFlow, true, null);
            var76 = Std.int(this.get_pixelScale() * 8.0);
            numFlow.getProperties(nText).minWidth = var76;
            nText.set_textAlign(h2d.Align.Center);
            nText.set_text(valueText.charAt(i));
            nums.push(nText);
            inter = new h2d.Interactive(nText.maxWidthWanted, nText.get_textHeight(), nText, null);
            inter.onClick = (__lam0: hxd.Event) -> __anon_36732(__ClosureCtx_23873.Ctx(cgw, nums, curNum, sel, upArrow, downArrow, nText, this), __lam0);
        }
        var getNum: (Void -> Int) = function(): Int {
        var out: String = "";
        for (n in (cast nums : Array<Text>)) {
            out = out + n.text;
        }
        return cast(Std.parseInt(out), Int);
    };
        if (isEnable) {
            var250 = (str : LocaleString).add(Lang.t.untranslated(" : "));
        } else {
            var250 = str;
        }
        text.set_text(var250);
        cgw.onToggleEnable = () -> {
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var83: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var pivot4: LibGroup;
        var var90: HSprite;
        var var91: FrameData;
        var lastPage2: Int;
        var frameData2: FrameData;
        var var156: String;
        var var3: String = (cgw.isEnable ? "checkOn" : "checkOff");
        var zzLib3: Dynamic = null;
        if (zzLib3 != null) {
            if (zzLib3.pages == null || zzLib3.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var3 == null) {
                bmp.groupName = null;
                bmp.group = null;
                bmp.frameData = null;
            }
            if (bmp.allocated && bmp.lib != null) {
                bmp.lib.removeChild(bmp);
            }
            bmp.lib = zzLib3;
            if (bmp.allocated) {
                bmp.lib.addChild(bmp);
            }
            var pivot2: SpritePivot = bmp.pivot;
            if (pivot2.isUndefined) {
                libDefaultCenterY = bmp.lib.defaultCenterY;
                pivot3 = bmp.pivot;
                pivot3.centerFactorX = bmp.lib.defaultCenterX;
                pivot3.centerFactorY = libDefaultCenterY;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
            }
        }
        if (var3 != null && var3 != bmp.groupName) {
            bmp.groupName = var3;
        }
        if (!bmp.destroyed) {
            if (bmp.lib != null) {
                if (bmp.groupName != null) {
                    lib3 = bmp.lib;
                    groupName2 = bmp.groupName;
                    if (groupName2 == null) {
                        var83 = lib3.currentGroup;
                    } else {
                        var83 = lib3.groups.get(groupName2);
                    }
                    bmp.group = var83;
                    lib2 = bmp.lib;
                    groupName3 = bmp.groupName;
                    if (groupName3 == null) {
                        pivot4 = lib2.currentGroup;
                    } else {
                        pivot4 = lib2.groups.get(groupName3);
                    }
                    var90 = bmp;
                    if (pivot4 == null) {
                        var91 = null;
                    } else {
                        var91 = pivot4.frames[0];
                    }
                    var90.frameData = var91;
                    if (bmp.frameData == null) {
                        throw 'Unknown frame: ${bmp.groupName}(${0})';
                    }
                    if (bmp.rawTile == null) {
                        bmp.rawTile = bmp.lib.pages[bmp.frameData.page].clone();
                    } else {
                        bmp.rawTile.setTexture(bmp.lib.pages[bmp.frameData.page].innerTex);
                    }
                    lastPage2 = bmp.lastPage;
                    frameData2 = bmp.frameData;
                    if (lastPage2 != frameData2.page && bmp.onPageChange != null) {
                        bmp.onPageChange();
                    }
                    bmp.lastPage = bmp.frameData.page;
                    bmp.setFrame(0);
                } else {
                    bmp.setEmptyTexture();
                }
            } else {
                bmp.setEmptyTexture();
            }
        } else {
            bmp.setEmptyTexture();
        }
        numFlow.set_visible(cgw.isEnable);
        if (!cgw.isEnable) {
            onUpdateValue(-1);
        } else {
            var var148: Int = getNum();
            onUpdateValue(var148);
        }
        if (cgw.isEnable) {
            var untranslated2: String = Lang.t.untranslated(" : ");
            var156 = (str : LocaleString).add(untranslated2);
        } else {
            var156 = str;
        }
        text.set_text(var156);
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        var indexOf2: Int = this.widgets.indexOf(cgw, null);
        this.select(indexOf2);
        this.updatePreset();
        return;
    };
        cgw.onUpdate = () -> {
        var parent2: tool.Controller;
        var var94: Int;
        var var102: Bool;
        var var106: Int;
        var var21: Bool;
        var var118: Int;
        var pivot4: Bool;
        var var128: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var173: Int;
        var var183: Bool;
        var var187: Int;
        var var196: Bool;
        var var200: Int;
        var var26: Bool;
        var var210: Bool;
        var var230: Bool;
        var controller7: tool.Controller.ControllerAccess;
        var parent4: tool.Controller;
        var var275: Int;
        var var285: Bool;
        var var289: Int;
        var var299: Bool;
        var var303: Int;
        var hSprite2: Bool;
        var var313: Bool;
        var var333: Bool;
        var controller8: tool.Controller.ControllerAccess;
        var parent5: tool.Controller;
        var var378: Int;
        var var388: Bool;
        var var392: Int;
        var var402: Bool;
        var var406: Int;
        var var28: Bool;
        var var416: Bool;
        var var436: Bool;
        var var438: Array<Int>;
        var var442: Int;
        var var447: CustomGame;
        var waitingForSeed2: Bool;
        var visible: Bool;
        var visible2: Bool;
        var indexOf2: Int;
        var controller9: tool.Controller.ControllerAccess;
        var var464: Int;
        var parent6: tool.Controller;
        var var483: Bool;
        var var485: tool.Controller.ControllerAccess;
        var var487: Int;
        var var506: Bool;
        var var507: Bool;
        var var513: Int;
        var string2: String;
        var var525: Int;
        var var529: Array<Dynamic>;
        var length2: Int;
        var var532: Array<Int>;
        var var540: CustomGame;
        var waitingForSeed3: Bool;
        var visible3: Bool;
        var visible4: Bool;
        var var551: Int;
        var var552: Array<Int>;
        var indexOf3: Int;
        var parent7: tool.Controller;
        var var609: Int;
        var var619: Bool;
        var var623: Int;
        var var633: Bool;
        var var637: Int;
        var var647: Bool;
        var var648: Bool;
        var var668: Bool;
        var var680: Array<Int>;
        var parent8: tool.Controller;
        var var730: Int;
        var var740: Bool;
        var var744: Int;
        var var754: Bool;
        var var758: Int;
        var var768: Bool;
        var var769: Bool;
        var var789: Bool;
        var var801: Array<Int>;
        var var818: Array<Int>;
        var var833: Array<Int>;
        var parent9: tool.Controller;
        var var884: Int;
        var var894: Bool;
        var var898: Int;
        var var908: Bool;
        var var912: Int;
        var var922: Bool;
        var var923: Bool;
        var var943: Bool;
        var n: Null<Int>;
        var var968: Int;
        var var34: Null<Int>;
        var var970: Int;
        var var3410: Null<Int>;
        var var976: Int;
        var string3: String;
        var parent10: tool.Controller;
        var var1028: Int;
        var var1038: Bool;
        var var1042: Int;
        var var1052: Bool;
        var var1056: Int;
        var var1066: Bool;
        var var1067: Bool;
        var var1087: Bool;
        var var1112: Int;
        var var1114: Int;
        var var3411: Null<Int>;
        var var1121: Int;
        var string4: String;
        var parent11: tool.Controller;
        var var1173: Int;
        var var1183: Bool;
        var var1187: Int;
        var var1196: Bool;
        var var1200: Int;
        var var1210: Bool;
        var var1211: Bool;
        var var1225: CustomGame;
        var waitingForSeed4: Bool;
        var visible5: Bool;
        var visible6: Bool;
        var var1236: Int;
        var var1238: Array<Int>;
        var indexOf4: Int;
        if (!cgw.isEnable) {
            return;
        }
        if (!this.waitingForSeed) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent2 = controller2.parent;
                if (!parent2.padIsPressed(parent2.get_bindings().padA[20]) && !parent2.padIsPressed(parent2.get_bindings().padB[20]) && !parent2.padIsPressed(parent2.get_bindings().padC[20])) {
                    var94 = parent2.get_bindings().primary[20];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var94 >= 0) {
                        var102 = hxd.Key.isPressed(var94);
                    } else {
                        var102 = false;
                    }
                    if (!var102) {
                        var106 = parent2.get_bindings().secondary[20];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var106 >= 0) {
                            var21 = hxd.Key.isPressed(var106);
                        } else {
                            var21 = false;
                        }
                    } else {
                        var21 = true;
                    }
                    if (!var21) {
                        var118 = parent2.get_bindings().third[20];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var118 >= 0) {
                            pivot4 = hxd.Key.isPressed(var118);
                        } else {
                            pivot4 = false;
                        }
                        var128 = pivot4;
                    } else {
                        var128 = true;
                    }
                } else {
                    var128 = true;
                }
            } else {
                var128 = false;
            }
            if (!var128) {
                controller3 = this.controller;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    parent3 = controller3.parent;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[11]) && !parent3.padIsPressed(parent3.get_bindings().padB[11]) && !parent3.padIsPressed(parent3.get_bindings().padC[11])) {
                        var173 = parent3.get_bindings().primary[11];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var173 >= 0) {
                            var183 = hxd.Key.isPressed(var173);
                        } else {
                            var183 = false;
                        }
                        if (!var183) {
                            var187 = parent3.get_bindings().secondary[11];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var187 >= 0) {
                                var196 = hxd.Key.isPressed(var187);
                            } else {
                                var196 = false;
                            }
                        } else {
                            var196 = true;
                        }
                        if (!var196) {
                            var200 = parent3.get_bindings().third[11];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var200 >= 0) {
                                var26 = hxd.Key.isPressed(var200);
                            } else {
                                var26 = false;
                            }
                            var210 = var26;
                        } else {
                            var210 = true;
                        }
                    } else {
                        var210 = true;
                    }
                    var230 = var210 || parent3.padIsPressed(parent3.defaultInputsForDir(11)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(11)[1]);
                } else {
                    var230 = false;
                }
            } else {
                var230 = true;
            }
            if (!var230) {
                controller7 = this.controller;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    parent4 = controller7.parent;
                    if (!parent4.padIsPressed(parent4.get_bindings().padA[13]) && !parent4.padIsPressed(parent4.get_bindings().padB[13]) && !parent4.padIsPressed(parent4.get_bindings().padC[13])) {
                        var275 = parent4.get_bindings().primary[13];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var275 >= 0) {
                            var285 = hxd.Key.isPressed(var275);
                        } else {
                            var285 = false;
                        }
                        if (!var285) {
                            var289 = parent4.get_bindings().secondary[13];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var289 >= 0) {
                                var299 = hxd.Key.isPressed(var289);
                            } else {
                                var299 = false;
                            }
                        } else {
                            var299 = true;
                        }
                        if (!var299) {
                            var303 = parent4.get_bindings().third[13];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var303 >= 0) {
                                hSprite2 = hxd.Key.isPressed(var303);
                            } else {
                                hSprite2 = false;
                            }
                            var313 = hSprite2;
                        } else {
                            var313 = true;
                        }
                    } else {
                        var313 = true;
                    }
                    var333 = var313 || parent4.padIsPressed(parent4.defaultInputsForDir(13)[0]) || parent4.padIsPressed(parent4.defaultInputsForDir(13)[1]);
                } else {
                    var333 = false;
                }
            } else {
                var333 = true;
            }
            if (var333) {
                controller8 = this.controller;
                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    parent5 = controller8.parent;
                    if (!parent5.padIsPressed(parent5.get_bindings().padA[11]) && !parent5.padIsPressed(parent5.get_bindings().padB[11]) && !parent5.padIsPressed(parent5.get_bindings().padC[11])) {
                        var378 = parent5.get_bindings().primary[11];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var378 >= 0) {
                            var388 = hxd.Key.isPressed(var378);
                        } else {
                            var388 = false;
                        }
                        if (!var388) {
                            var392 = parent5.get_bindings().secondary[11];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var392 >= 0) {
                                var402 = hxd.Key.isPressed(var392);
                            } else {
                                var402 = false;
                            }
                        } else {
                            var402 = true;
                        }
                        if (!var402) {
                            var406 = parent5.get_bindings().third[11];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var406 >= 0) {
                                var28 = hxd.Key.isPressed(var406);
                            } else {
                                var28 = false;
                            }
                            var416 = var28;
                        } else {
                            var416 = true;
                        }
                    } else {
                        var416 = true;
                    }
                    var436 = var416 || parent5.padIsPressed(parent5.defaultInputsForDir(11)[0]) || parent5.padIsPressed(parent5.defaultInputsForDir(11)[1]);
                } else {
                    var436 = false;
                }
                var438 = curNum;
                if (var436) {
                    var442 = nums.length - 1;
                } else {
                    var442 = 0;
                }
                var438[0] = var442;
                var447 = this;
                waitingForSeed2 = this.waitingForSeed;
                var447.waitingForSeed = !waitingForSeed2;
                visible = sel.set_visible(true);
                visible2 = upArrow.set_visible(visible);
                downArrow.set_visible(visible2);
                indexOf2 = this.widgets.indexOf(cgw, null);
                this.select(indexOf2);
            }
        } else {
            for (i in 0...10) {
                controller9 = this.controller;
                var464 = 48 + i;
                if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                    parent6 = controller9.parent;
                    if (controller9.parent.mode & tool.Controller.ENABLE_KEY != 0 && var464 >= 0) {
                        var483 = hxd.Key.isPressed(var464);
                    } else {
                        var483 = false;
                    }
                    if (!var483) {
                        var485 = this.controller;
                        var487 = 96 + i;
                        if (!var485.manualLock && !var485.parent.isLocked && (var485.parent.exclusiveId == null || var485.parent.exclusiveId == var485.id) && !(Sys.time() < var485.parent.suspendTimer)) {
                            if (var485.parent.mode & tool.Controller.ENABLE_KEY != 0 && var487 >= 0) {
                                var506 = hxd.Key.isPressed(var487);
                            } else {
                                var506 = false;
                            }
                            var507 = var506;
                        } else {
                            var507 = false;
                        }
                    } else {
                        var507 = true;
                    }
                } else {
                    var485 = this.controller;
                    var487 = 96 + i;
                    if (!var485.manualLock && !var485.parent.isLocked && (var485.parent.exclusiveId == null || var485.parent.exclusiveId == var485.id) && !(Sys.time() < var485.parent.suspendTimer)) {
                        if (var485.parent.mode & tool.Controller.ENABLE_KEY != 0 && var487 >= 0) {
                            var506 = hxd.Key.isPressed(var487);
                        } else {
                            var506 = false;
                        }
                        var507 = var506;
                    } else {
                        var507 = false;
                    }
                }
                if (var507) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                    var513 = curNum[0];
                    string2 = Std.string(i);
                    nums[var513].set_text(string2);
                    var525 = curNum[0];
                    var529 = nums;
                    length2 = var529.length;
                    if (var525 < var529.length - 1) {
                        var532 = curNum;
                        var532[0]++;
                    } else {
                        var540 = this;
                        waitingForSeed3 = this.waitingForSeed;
                        var540.waitingForSeed = !waitingForSeed3;
                        visible3 = sel.set_visible(false);
                        visible4 = upArrow.set_visible(visible3);
                        downArrow.set_visible(visible4);
                        var551 = getNum();
                        onUpdateValue(var551);
                        var552 = curNum;
                        var552[0] = 0;
                        indexOf3 = this.widgets.indexOf(cgw, null);
                        this.select(indexOf3);
                        numFlow.set_visible(true);
                    }
                }
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                parent7 = controller10.parent;
                if (!parent7.padIsPressed(parent7.get_bindings().padA[11]) && !parent7.padIsPressed(parent7.get_bindings().padB[11]) && !parent7.padIsPressed(parent7.get_bindings().padC[11])) {
                    var609 = parent7.get_bindings().primary[11];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var609 >= 0) {
                        var619 = hxd.Key.isPressed(var609);
                    } else {
                        var619 = false;
                    }
                    if (!var619) {
                        var623 = parent7.get_bindings().secondary[11];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var623 >= 0) {
                            var633 = hxd.Key.isPressed(var623);
                        } else {
                            var633 = false;
                        }
                    } else {
                        var633 = true;
                    }
                    if (!var633) {
                        var637 = parent7.get_bindings().third[11];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var637 >= 0) {
                            var647 = hxd.Key.isPressed(var637);
                        } else {
                            var647 = false;
                        }
                        var648 = var647;
                    } else {
                        var648 = true;
                    }
                } else {
                    var648 = true;
                }
                var668 = var648 || parent7.padIsPressed(parent7.defaultInputsForDir(11)[0]) || parent7.padIsPressed(parent7.defaultInputsForDir(11)[1]);
            } else {
                var668 = false;
            }
            if (var668) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                var680 = curNum;
                var680[0]--;
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                parent8 = controller11.parent;
                if (!parent8.padIsPressed(parent8.get_bindings().padA[13]) && !parent8.padIsPressed(parent8.get_bindings().padB[13]) && !parent8.padIsPressed(parent8.get_bindings().padC[13])) {
                    var730 = parent8.get_bindings().primary[13];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var730 >= 0) {
                        var740 = hxd.Key.isPressed(var730);
                    } else {
                        var740 = false;
                    }
                    if (!var740) {
                        var744 = parent8.get_bindings().secondary[13];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var744 >= 0) {
                            var754 = hxd.Key.isPressed(var744);
                        } else {
                            var754 = false;
                        }
                    } else {
                        var754 = true;
                    }
                    if (!var754) {
                        var758 = parent8.get_bindings().third[13];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var758 >= 0) {
                            var768 = hxd.Key.isPressed(var758);
                        } else {
                            var768 = false;
                        }
                        var769 = var768;
                    } else {
                        var769 = true;
                    }
                } else {
                    var769 = true;
                }
                var789 = var769 || parent8.padIsPressed(parent8.defaultInputsForDir(13)[0]) || parent8.padIsPressed(parent8.defaultInputsForDir(13)[1]);
            } else {
                var789 = false;
            }
            if (var789) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                var801 = curNum;
                var801[0]++;
            }
            var var812: Int = curNum[0];
            if (var812 >= nums.length) {
                var818 = curNum;
                var818[0] = 0;
            }
            var var828: Int = curNum[0];
            if (var828 < 0) {
                var833 = curNum;
                var833[0] = nums.length - 1;
            }
            var controller4: tool.Controller.ControllerAccess = this.controller;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                parent9 = controller4.parent;
                if (!parent9.padIsPressed(parent9.get_bindings().padA[10]) && !parent9.padIsPressed(parent9.get_bindings().padB[10]) && !parent9.padIsPressed(parent9.get_bindings().padC[10])) {
                    var884 = parent9.get_bindings().primary[10];
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var884 >= 0) {
                        var894 = hxd.Key.isPressed(var884);
                    } else {
                        var894 = false;
                    }
                    if (!var894) {
                        var898 = parent9.get_bindings().secondary[10];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var898 >= 0) {
                            var908 = hxd.Key.isPressed(var898);
                        } else {
                            var908 = false;
                        }
                    } else {
                        var908 = true;
                    }
                    if (!var908) {
                        var912 = parent9.get_bindings().third[10];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var912 >= 0) {
                            var922 = hxd.Key.isPressed(var912);
                        } else {
                            var922 = false;
                        }
                        var923 = var922;
                    } else {
                        var923 = true;
                    }
                } else {
                    var923 = true;
                }
                var943 = var923 || parent9.padIsPressed(parent9.defaultInputsForDir(10)[0]) || parent9.padIsPressed(parent9.defaultInputsForDir(10)[1]);
            } else {
                var943 = false;
            }
            if (var943) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                n = Std.parseInt(nums[curNum[0]].text);
                var968 = cast(n, Int);
                var34 = var968 + 1;
                var970 = cast(var34, Int);
                if (var970 > 9) {
                    var3410 = 0;
                } else {
                    var3410 = var34;
                }
                var976 = curNum[0];
                string3 = Std.string(var3410);
                nums[var976].set_text(string3);
            }
            var controller5: tool.Controller.ControllerAccess = this.controller;
            if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                parent10 = controller5.parent;
                if (!parent10.padIsPressed(parent10.get_bindings().padA[12]) && !parent10.padIsPressed(parent10.get_bindings().padB[12]) && !parent10.padIsPressed(parent10.get_bindings().padC[12])) {
                    var1028 = parent10.get_bindings().primary[12];
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1028 >= 0) {
                        var1038 = hxd.Key.isPressed(var1028);
                    } else {
                        var1038 = false;
                    }
                    if (!var1038) {
                        var1042 = parent10.get_bindings().secondary[12];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1042 >= 0) {
                            var1052 = hxd.Key.isPressed(var1042);
                        } else {
                            var1052 = false;
                        }
                    } else {
                        var1052 = true;
                    }
                    if (!var1052) {
                        var1056 = parent10.get_bindings().third[12];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1056 >= 0) {
                            var1066 = hxd.Key.isPressed(var1056);
                        } else {
                            var1066 = false;
                        }
                        var1067 = var1066;
                    } else {
                        var1067 = true;
                    }
                } else {
                    var1067 = true;
                }
                var1087 = var1067 || parent10.padIsPressed(parent10.defaultInputsForDir(12)[0]) || parent10.padIsPressed(parent10.defaultInputsForDir(12)[1]);
            } else {
                var1087 = false;
            }
            if (var1087) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                n = Std.parseInt(nums[curNum[0]].text);
                var1112 = cast(n, Int);
                var34 = var1112 - 1;
                var1114 = cast(var34, Int);
                if (var1114 < 0) {
                    var3411 = 9;
                } else {
                    var3411 = var34;
                }
                var1121 = curNum[0];
                string4 = Std.string(var3411);
                nums[var1121].set_text(string4);
            }
            var controller6: tool.Controller.ControllerAccess = this.controller;
            if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                parent11 = controller6.parent;
                if (!parent11.padIsPressed(parent11.get_bindings().padA[16]) && !parent11.padIsPressed(parent11.get_bindings().padB[16]) && !parent11.padIsPressed(parent11.get_bindings().padC[16])) {
                    var1173 = parent11.get_bindings().primary[16];
                    if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1173 >= 0) {
                        var1183 = hxd.Key.isPressed(var1173);
                    } else {
                        var1183 = false;
                    }
                    if (!var1183) {
                        var1187 = parent11.get_bindings().secondary[16];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1187 >= 0) {
                            var1196 = hxd.Key.isPressed(var1187);
                        } else {
                            var1196 = false;
                        }
                    } else {
                        var1196 = true;
                    }
                    if (!var1196) {
                        var1200 = parent11.get_bindings().third[16];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1200 >= 0) {
                            var1210 = hxd.Key.isPressed(var1200);
                        } else {
                            var1210 = false;
                        }
                        var1211 = var1210;
                    } else {
                        var1211 = true;
                    }
                } else {
                    var1211 = true;
                }
            } else {
                var1211 = false;
            }
            if (var1211) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                var1225 = this;
                waitingForSeed4 = this.waitingForSeed;
                var1225.waitingForSeed = !waitingForSeed4;
                visible5 = sel.set_visible(false);
                visible6 = upArrow.set_visible(visible5);
                downArrow.set_visible(visible6);
                var1236 = getNum();
                onUpdateValue(var1236);
                var1238 = curNum;
                var1238[0] = 0;
                indexOf4 = this.widgets.indexOf(cgw, null);
                this.select(indexOf4);
                numFlow.set_visible(true);
            }
        }
        var var1272: Float = nums[curNum[0]].x - Std.int(this.get_pixelScale() * 6.0);
        var var1290: Float = nums[curNum[0]].y - Std.int(this.get_pixelScale() * 2.0);
        sel.posChanged = true;
        sel.x = var1272;
        sel.posChanged = true;
        sel.y = var1290;
        var x2: Float = nums[curNum[0]].x;
        var y2: Float = nums[curNum[0]].y;
        var var1332: Text = nums[curNum[0]];
        var var1358: Float = y2 + (Std.int(var1332.get_textHeight() * var1332.scaleY) >> 1) - Std.int(this.get_pixelScale() * 15.0) + Math.cos(this.ftime / 10.0) * 3.0;
        upArrow.posChanged = true;
        upArrow.x = x2;
        upArrow.posChanged = true;
        upArrow.y = var1358;
        var x3: Float = nums[curNum[0]].x;
        var y3: Float = nums[curNum[0]].y;
        var var1400: Text = nums[curNum[0]];
        var var1427: Float = y3 + (Std.int(var1400.get_textHeight() * var1400.scaleY) >> 1) + Std.int(this.get_pixelScale() * 15.0) - Math.cos(this.ftime / 10.0) * 3.0;
        downArrow.posChanged = true;
        downArrow.x = x3;
        downArrow.posChanged = true;
        downArrow.y = var1427;
        return;
    };
        downArrow.set_visible(upArrow.set_visible(sel.set_visible(this.waitingForSeed)));
        var var98: (Void -> Bool) = () -> cgw.set_isEnable(!cgw.isEnable);
        var255 = var98;
        cgw.onValidate = var255;
        return cgw;
    }

    public function presetReset(): Void {
        this.cgData = CustomGameData.load(true, null);
        this.cgData.save(null);
    }

    public function presetSpeedRun(): Void {
        this.cgData = CustomGameData.load(true, null);
        this.cgData.numMaxPotions = 4;
        this.cgData.numSaveMoney = 5;
        this.cgData.numRecycling = 2;
        this.cgData.numForgeRefine = 1;
        this.cgData.timerPermanent = 2;
        if (this.user.itemMeta.hasUnlockedItem("PokebombUnlock")) {
            this.cgData.lockItem("PokebombUnlock");
        }
        this.cgData.save(null);
    }

    public function presetOnlyTier(t: String): Void {
        this.cgData = CustomGameData.load(true, null);
        var items = (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>);
        var idx: Int = 0;
        while (idx < items.length) {
            var i = items[idx++];
            if (this.user.itemMeta.hasUnlockedItem(i.id) && i.droppable && i.tier1 != t && i.tier2 != t) {
                this.cgData.lockItem(i.id);
            }
        }
        this.cgData.save(null);
    }

    public function presetFullCloseCombat(): Void {
        this.cgData = CustomGameData.load(true, null);
        this.cgData.legendariesDisabled = true;
        var items = (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>);
        for (i in items) {
            if (!i.droppable) {
                continue;
            }
            if (!this.user.itemMeta.hasUnlockedItem(i.id)) {
                continue;
            }
            if (i.group != 4 && i.group != 6 && i.id != "Wings" && i.id != "DamageBuff" && i.id != "LeechBuff" && i.id != "ExtraHeal" && i.id != "Hook" && i.id != "BackBlink" && i.id != "DamageAura" && i.id != "Shockwave" && i.id != "P_CDR_Kill" && i.id != "P_DmgKill" && i.id != "P_DmgRevenge" && i.id != "P_ManyMobsAround" && i.id != "P_Bleed" && i.id != "P_Yolo" && i.id != "P_QuickHeal" && i.id != "P_Rally" && i.id != "P_Health" && i.id != "P_Traps" && i.id != "P_Disengage") {
                this.cgData.lockItem(i.id);
            }
        }
        this.cgData.forcedLeftWeapon = { id: "StartSword", forgeLevel: 0 };
        this.cgData.forcedRightWeapon = { id: "StartShield", forgeLevel: 0 };
        this.cgData.save(null);
    }

    public function presetFullDistance(): Void {
        this.cgData = CustomGameData.load(true, null);
        this.cgData.legendariesDisabled = true;
        this.cgData.unlimitedAmmo = true;
        var items = (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>);
        for (i in items) {
            if (!i.droppable) {
                continue;
            }
            if (!this.user.itemMeta.hasUnlockedItem(i.id)) {
                continue;
            }
            if (i.group != 5 && i.group != 1 && i.group != 0 && i.id != "SlowOrb" && i.id != "Tornado" && i.id != "KnivesCircle" && i.id != "DamageBuff" && i.id != "LeechBuff" && i.id != "ExtraHeal" && i.id != "ToxicCloud" && i.id != "P_CDR_Distance" && i.id != "P_DeployedDmg" && i.id != "P_DeathBomb" && i.id != "P_NoMobAround" && i.id != "P_AmmoOnHit" && i.id != "P_Ammo" && i.id != "P_Yolo" && i.id != "P_QuickHeal" && i.id != "P_Rally" && i.id != "P_Health" && i.id != "P_Traps" && i.id != "P_Disengage") {
                this.cgData.lockItem(i.id);
            }
        }
        this.cgData.forcedLeftWeapon = { id: "StartSword", forgeLevel: 0 };
        this.cgData.forcedRightWeapon = { id: "StartShield", forgeLevel: 0 };
        this.cgData.save(null);
    }

    public function presetGlassNinja(): Void {
        this.cgData = CustomGameData.load(true, null);
        this.cgData.legendariesDisabled = true;
        this.cgData.numMaxPotions = 0;
        this.cgData.numSaveMoney = 0;
        this.cgData.numRecycling = 0;
        this.cgData.numForgeRefine = 0;
        this.cgData.chargedObjectDisabled = true;
        this.cgData.curseHitOnePercent = true;
        this.cgData.freeObjectDisabled = true;
        var perks: Array<String> = ["P_Bleed", "P_CDR_Kill", "P_DmgKill", "P_ManyMobsAround", "P_DeathBomb", "P_SpeedBuff"];
        var items = (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>);
        for (i in items) {
            if (i.droppable && i.id != "PokebombUnlock" && this.user.itemMeta.hasUnlockedItem(i.id)) {
                if (i.id != "RandomCC" && i.id != "RandomBow" && i.id != "RandomShield" && perks.indexOf(i.id, null) == -1) {
                    this.cgData.lockItem(i.id);
                }
            }
            continue;
        }
        this.cgData.forcedLeftWeapon = { id: "EvilSword", forgeLevel: 0 };
        this.cgData.forcedRightSkill = { id: "BackBlink", forgeLevel: 0 };
        this.cgData.forcedLeftSkill = { id: "Hook", forgeLevel: 0 };
        this.cgData.save(null);
    }

    public function presetMegafection(): Void {
        this.cgData = CustomGameData.load(true, null);
        this.cgData.hasInfection = true;
        this.cgData.numMaxPotions = 0;
        this.cgData.prctOfInfectedFood = 0.0;
        this.cgData.enableGP(GameplayMod.DeathBombs);
        this.cgData.enableGP(GameplayMod.ExplodingDoors);
        this.cgData.save(null);
    }

    public function presetFireAndFlame(): Void {
        this.cgData = CustomGameData.load(true, null);
        var all: Array<String> = ["FireTurret", "FireBomb", "OilBomb", "Burner", "ThrowingTorch", "FireBall", "FlameThrower", "BackBlink", "Hook", "RootTrap", "RootBomb", "DamageBuff", "LeechBuff", "HolyWater"];
        var items = (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>);
        for (i in items) {
            if (!i.droppable) {
                continue;
            }
            if (!this.user.itemMeta.hasUnlockedItem(i.id)) {
                continue;
            }
            if (all.indexOf(i.id, null) == -1) {
                this.cgData.lockItem(i.id);
            }
        }
        this.cgData.forcedLeftWeapon = { id: "Burner", forgeLevel: 0 };
        this.cgData.save(null);
    }

    public function presetCustom(slot: Int): Void {
        this.cgData = CustomGameData.load(false, slot);
        this.cgData.save(null);
    }

    public function updatePreset(): Void {
        if (this.cgData.getPreset() == CGPreset.CustomPreset1) {
            this.cgData.save(1);
        } else {
            if (this.cgData.getPreset() == CGPreset.CustomPreset2) {
                this.cgData.save(2);
            } else {
                if (this.cgData.getPreset() == CGPreset.CustomPreset3) {
                    this.cgData.save(3);
                } else {
                    if (this.cgData.getPreset() == CGPreset.CustomPreset4) {
                        this.cgData.save(4);
                    } else {
                        if (this.cgData.getPreset() == CGPreset.CustomPreset5) {
                            this.cgData.save(5);
                        } else {
                            if (this.cgData.getPreset() == CGPreset.CustomPreset6) {
                                this.cgData.save(6);
                            } else {
                                if (this.cgData.getPreset() == CGPreset.CustomPreset7) {
                                    this.cgData.save(7);
                                } else {
                                    if (this.cgData.getPreset() == CGPreset.CustomPreset8) {
                                        this.cgData.save(8);
                                    } else {
                                        if (this.cgData.getPreset() == CGPreset.CustomPreset9) {
                                            this.cgData.save(9);
                                        } else {
                                            if (this.cgData.getPreset() == CGPreset.CustomPreset10) {
                                                this.cgData.save(10);
                                            } else {
                                                this.cgData.setPreset(null);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public function flash(): Void {
        var var34: Int;
        var var41: Int;
        var var23: (Void -> Float);
        var var25: ((Float) -> Void);
        var fl: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        var zzParent5: h2d.Object<Dynamic> = null;
        if (zzParent5 != null) {
            zzParent5.addChild(fl);
        }
        var flPivot: SpritePivot = fl.pivot;
        flPivot.centerFactorX = 0.0;
        flPivot.centerFactorY = 0.0;
        flPivot.usingFactor = true;
        flPivot.isUndefined = false;
        var zzSmooth16: Null<Bool> = null;
        if (zzSmooth16 != null) {
            fl.smooth = zzSmooth16;
        }
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var34 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var34 = hxd.Window.getInstance().get_width();
        }
        fl.posChanged = true;
        fl.scaleX = var34;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var41 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var41 = hxd.Window.getInstance().get_height();
        }
        fl.posChanged = true;
        fl.scaleY = var41;
        this.root.addChildAt(fl, 999);
        fl.alpha = 0.1;
        var tw2: Tweenie = this.tw;
        var var22: (Void -> Dynamic) = () -> fl.alpha;
        if (var22 == null) {
            var23 = null;
        } else {
            var23 = () -> cast(var22(), Float);
        }
        var var24: ((Dynamic) -> Void) = (_setV) -> fl.alpha = cast(_setV, Float);
        var25 = var24;
        var _tween: Tween = Tweenie.inlineL357(tw2, var23, var25, null, 0.0, 500.0);
        _tween.onEnd = function() {
        if (fl != null && fl.parent != null) {
            fl.parent.removeChild(fl);
        }
    };
    }

    public function select(id: Int, noScroll: Bool = false): Void {
        var var124: Float;
        var mainFlow2: h2d.Flow;
        var var141: Float;
        var var167: Float;
        var var169: Float;
        var mainFlow3: h2d.Flow;
        var var181: Float;
        var var199: Float;
        var var201: Float;
        var mainFlow4: h2d.Flow;
        if (this.widgets.length == 0) {
            return;
        }
        if (id == this.widgets.length) {
            id = 0;
        }
        if (id < 0) {
            id = this.widgets.length - 1;
        }
        var oldWidget: Pkg_ui_CustomGame_CGWidget = this.widgets[this.curWidgetId];
        this.curWidgetId = id;
        if (oldWidget != null) {
            if (oldWidget != this.widgets[this.curWidgetId] && oldWidget.onUpdate != null) {
                oldWidget.onUpdate();
            }
        }
        if (this.curPage == CGPage.CGMain) {
            this.curWidgetIdMain = id;
        }
        if (this.widgets[this.curWidgetId].isItem) {
            this.selection.set_visible(false);
            this.selectionSG.set_visible(true);
            var selectionSG3: h2d.TileGroup.ScaleGrid = this.selectionSG;
            var var74: Int = this.widgets[this.curWidgetId].get_outerWidth() - this.widgets[this.curWidgetId].paddingLeft;
            var var76: Int = Std.int(this.get_pixelScale() * 10.0);
            var pixelScale: Float = this.get_pixelScale();
            selectionSG3.set_width(Std.int((var74 + var76) / pixelScale));
            var selectionSG2: h2d.TileGroup.ScaleGrid = this.selectionSG;
            var outerHeight: Int = this.widgets[this.curWidgetId].get_outerHeight();
            var var26: Int = Std.int(this.get_pixelScale() * 10.0);
            var pixelScale2: Float = this.get_pixelScale();
            selectionSG2.set_height(Std.int((outerHeight + var26) / pixelScale2));
        } else {
            this.selection.set_visible(true);
            this.selectionSG.set_visible(false);
        }
        var outerHeight2: Int = this.mainFlow.get_outerHeight();
        if (this.mask.height < outerHeight2) {
            var curY: Float = this.mask.globalToLocal(this.widgets[this.curWidgetId].localToGlobal(null)).y;
            if (!noScroll) {
                var124 = curY + this.widgets[this.curWidgetId].get_outerHeight();
                if (this.mask.height * 0.75 < var124) {
                    mainFlow2 = this.mainFlow;
                    var141 = this.mask.height - this.mainFlow.get_outerHeight() - Std.int(this.get_pixelScale() * 5.0);
                    var167 = -(this.mainFlow.globalToLocal(this.widgets[this.curWidgetId].localToGlobal(null)).y + this.widgets[this.curWidgetId].get_outerHeight() - this.mask.height * 0.75);
                    mainFlow2.posChanged = true;
                    if (var167 < var141) {
                        var169 = var141;
                    } else {
                        var169 = var167;
                    }
                    mainFlow2.y = var169;
                } else {
                    if (curY < this.mask.height * 0.25) {
                        mainFlow3 = this.mainFlow;
                        var181 = Std.int(this.get_pixelScale() * 5.0);
                        var199 = -(this.mainFlow.globalToLocal(this.widgets[this.curWidgetId].localToGlobal(null)).y - this.mask.height * 0.25);
                        mainFlow3.posChanged = true;
                        if (var181 < var199) {
                            var201 = var181;
                        } else {
                            var201 = var199;
                        }
                        mainFlow3.y = var201;
                    }
                }
                if (this.curWidgetId == 0) {
                    mainFlow4 = this.mainFlow;
                    mainFlow4.posChanged = true;
                    mainFlow4.y = 0.0;
                }
            }
        } else {
            var mainFlow5: h2d.Flow = this.mainFlow;
            var var212: Int = this.mask.height - this.mainFlow.get_outerHeight();
            mainFlow5.posChanged = true;
            mainFlow5.y = var212 >> 1;
        }
        this.boxScroller.set_visible(this.sliderScroller.set_visible(this.mainFlow.get_outerHeight() > this.mask.height));
        this.updateSelectionPos();
    }

    public function updateSelectionPos(): Void {
        var var89: (Void -> Float);
        var var24: ((Float) -> Void);
        var var120: (Void -> Float);
        var var122: ((Float) -> Void);
        var selection2: HSprite = this.selection;
        var globalX: Float = this.widgets[this.curWidgetId].getGlobalX(this.selection.parent);
        selection2.posChanged = true;
        selection2.x = globalX;
        var selection3: HSprite = this.selection;
        var globalY: Float = this.widgets[this.curWidgetId].getGlobalY(this.selection.parent);
        selection3.posChanged = true;
        selection3.y = globalY;
        var selectionSG2: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var var60: Float = this.widgets[this.curWidgetId].getGlobalX(this.selection.parent) - Std.int(this.get_pixelScale() * 5.0);
        selectionSG2.posChanged = true;
        selectionSG2.x = var60;
        var selectionSG3: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var var79: Float = this.widgets[this.curWidgetId].getGlobalY(this.selection.parent) - Std.int(this.get_pixelScale() * 5.0);
        selectionSG3.posChanged = true;
        selectionSG3.y = var79;
        var tw2: Tweenie = this.tw;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller2: UIBox = this.boxScroller;
        var wid2: Int = boxScroller2.wid;
        var var88: Float = boxScroller2.padH * boxScroller2.get_pixelScale();
        var var22: (Void -> Dynamic) = () -> this.sliderScroller.x;
        if (var22 == null) {
            var89 = null;
        } else {
            var89 = () -> cast(var22(), Float);
        }
        var var23: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.x = cast(_setV, Float);
    };
        var24 = var23;
        var _tween: Tween = Tweenie.inlineL357(tw2, var89, var24, null, boxScrollerX + (wid2 + Std.int(var88) * 2 >> 1), 200.0);
        var tw3: Tweenie = this.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller3: UIBox = this.boxScroller;
        var var110: Int = boxScroller3.hei + Std.int(boxScroller3.padV * boxScroller3.get_pixelScale()) * 2;
        var var118: Float = -(this.mainFlow.y / (this.mainFlow.get_outerHeight() - this.mask.height));
        var var119: (Void -> Dynamic) = () -> this.sliderScroller.y;
        if (var119 == null) {
            var120 = null;
        } else {
            var120 = () -> cast(var119(), Float);
        }
        var var121: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    };
        var122 = var121;
        var var34: Float = (var118 < 0.0 ? 0.0 : (var118 > 1.0 ? 1.0 : var118));
        _tween = Tweenie.inlineL357(tw3, var120, var122, null, boxScrollerY + var110 * var34, 200.0);
        this.fControlLabel.reflow();
        if (this.waitingForSeed) {
            this.selection.set_visible(this.selectionSG.set_visible(false));
        }
    }

    public override function blur(sigma: Float = 6.0, gain: Float = 1.5): Void {
        super.blur(sigma, gain);
        this.fControlLabel.set_visible(false);
    }

    public override function unblur(): Void {
        super.unblur();
        this.fControlLabel.set_visible(true);
        this.redraw();
    }

    public override function onResize(): Void {
        var var70: Int;
        var var74: Int;
        var var81: Int;
        var var101: Int;
        var var124: Int;
        var var157: Int;
        var var187: Int;
        var var236: Int;
        var var303: String;
        var var345: String;
        var var381: String;
        var var453: String;
        super.onResize();
        this.bg.onResize();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var70 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var70 = hxd.Window.getInstance().get_width();
        }
        this.mask.width = var70;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var74 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var74 = hxd.Window.getInstance().get_height();
        }
        var bg4: BG = this.bg;
        var var9: String = (bg4.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v02: Null<Float> = (cast Data.gui.byId.get(var9) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + var9;
        }
        var process2: Process = bg4.process;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var81 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var81 = hxd.Window.getInstance().get_height();
        }
        var bg2: BG = this.bg;
        var var84: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v03: Null<Float> = (cast Data.gui.byId.get(var84) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + var84;
        }
        var process3: Process = bg2.process;
        var var94: Float = var74 - cast(v02, Float) * 0.01 * var81;
        var var97: Float = cast(v03, Float) * 0.01;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var101 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var101 = hxd.Window.getInstance().get_height();
        }
        var var105: Float = var94 - var97 * var101;
        var var106: Int = Std.int(var105);
        var var110: Int = Std.int(this.get_pixelScale() * 10.0);
        this.mask.height = var106 - var110;
        var mask2: h2d.Mask = this.mask;
        var bg3: BG = this.bg;
        var var114: String = (bg3.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v04: Null<Float> = (cast Data.gui.byId.get(var114) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + var114;
        }
        var process4: Process = bg3.process;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var124 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var124 = hxd.Window.getInstance().get_height();
        }
        var var128: Float = this.get_pixelScale() * 5.0;
        var var135: Float = cast(v04, Float) * 0.01 * var124 + Std.int(var128);
        mask2.posChanged = true;
        mask2.y = var135;
        var inter2: h2d.Interactive = this.inter;
        var maskWidth: Int = this.mask.width;
        inter2.width = maskWidth;
        var inter3: h2d.Interactive = this.inter;
        var maskHeight: Int = this.mask.height;
        inter3.height = maskHeight;
        var selection2: HSprite = this.selection;
        var pixelScale: Float = this.get_pixelScale();
        selection2.posChanged = true;
        selection2.scaleX = pixelScale;
        selection2.posChanged = true;
        selection2.scaleY = pixelScale;
        var selectionSG2: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var pixelScale2: Float = this.get_pixelScale();
        selectionSG2.posChanged = true;
        selectionSG2.scaleX = pixelScale2;
        selectionSG2.posChanged = true;
        selectionSG2.scaleY = pixelScale2;
        this.title.onResize();
        var title3: Text = this.title;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var157 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var157 = hxd.Window.getInstance().get_width();
        }
        var title2: Text = this.title;
        var var167: Int = Std.int(var157 - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
        title3.posChanged = true;
        title3.x = var167;
        var title4: Text = this.title;
        var bg5: BG = this.bg;
        var var173: String = (bg5.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v05: Null<Float> = (cast Data.gui.byId.get(var173) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + var173;
        }
        var process5: Process = bg5.process;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var187 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var187 = hxd.Window.getInstance().get_height();
        }
        var title5: Text = this.title;
        var var193: Float = title5.get_textHeight() * title5.scaleY;
        var var201: Float = cast(v05, Float) * 0.01 * var187 - Std.int(var193);
        title4.posChanged = true;
        title4.y = var201 * 0.5;
        this.redraw();
        this.mainFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
        this.mainFlow.reflow();
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), this.mask.height * 0.9);
        var boxScroller2: UIBox = this.boxScroller;
        var v06: Null<Float> = (cast Data.gui.byId.get("op_paddingLeftSub") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + "op_paddingLeftSub";
        }
        var var231: Float = cast(v06, Float) * 0.01;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var236 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var236 = hxd.Window.getInstance().get_width();
        }
        var var238: Float = var236;
        var var240: Int = Std.int(var231 * var238);
        var boxScroller3: UIBox = this.boxScroller;
        var var248: Int = var240 - (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2);
        var var252: Int = Std.int(this.get_pixelScale() * 20.0);
        boxScroller2.posChanged = true;
        boxScroller2.x = var248 - var252;
        boxScroller2.posChanged = true;
        boxScroller2.y = this.mask.height * 0.05;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale3: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale3;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale3;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var var282: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.x = var282;
        sliderScroller3.posChanged = true;
        sliderScroller3.y = this.boxScroller.y;
        this.select(this.curWidgetId);
        var var58: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(9);
        var var60: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = cast {};
        var60.acts = [11, 13];
        if (this.waitingForSeed) {
            var303 = Lang.t.get("Choisir", null);
        } else {
            var303 = Lang.t.get("Modifier", null);
        }
        var60.label = var303;
        var60.cond = function(): Bool {
        if (!this.waitingForSeed) {
            if (this.widgets[this.curWidgetId] != null) {
                if (this.widgets[this.curWidgetId].isSlider) {
                    return this.widgets[this.curWidgetId].isEnable;
                }
            }
        }
        return false;
    };
        var58[0] = cast var60;
        var58[1] = cast { acts: [10, 12], label: Lang.t.get("Modifier", null), cond: () -> this.waitingForSeed };
        var var331: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = cast {};
        var331.acts = [22];
        if (this.curPage == CGPage.CGPresets) {
            var345 = Lang.t.get("Alternate binding profile || Alt binding label", null);
        } else {
            if (this.curPage == CGPage.CGItems) {
                var345 = Lang.t.get("Présélection", null);
            } else {
                if (this.curPage == CGPage.CGDetails) {
                    var345 = Lang.t.get("Équipement", null);
                } else {
                    var345 = Lang.t.get("Options avancées", null);
                }
            }
        }
        var331.label = var345;
        var331.cond = () -> !this.waitingForSeed && this.curPage != CGPage.CGMain;
        var58[2] = cast var331;
        var var365: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = cast {};
        var365.acts = [23];
        if (this.curPage == CGPage.CGPresets) {
            var381 = Lang.t.get("Équipement", null);
        } else {
            if (this.curPage == CGPage.CGItems) {
                var381 = Lang.t.get("Options avancées", null);
            } else {
                if (this.curPage == CGPage.CGDetails) {
                    var381 = Lang.t.get("Alternate binding profile || Alt binding label 2", null);
                } else {
                    var381 = Lang.t.get("Présélection", null);
                }
            }
        }
        var365.label = var381;
        var365.cond = () -> !this.waitingForSeed && this.curPage != CGPage.CGMain;
        var58[3] = cast var365;
        var58[4] = cast { acts: [14], label: Lang.t.get("Activer", null), cond: () -> !this.waitingForSeed && this.curPage != CGPage.CGMain };
        var58[5] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: () -> this.curPage == CGPage.CGMain };
        var var437: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = cast {};
        var437.acts = [20];
        if (this.curPage == CGPage.CGPresets) {
            var453 = Lang.t.get("Enregistrer", null);
        } else {
            var453 = Lang.t.get("Modifier", null);
        }
        var437.label = var453;
        var437.cond = function(): Bool {
        if (!this.waitingForSeed) {
            if (this.widgets[this.curWidgetId] != null) {
                if (this.widgets[this.curWidgetId].isEnable) {
                    return this.widgets[this.curWidgetId].hasAlt;
                }
            }
        }
        return false;
    };
        var58[6] = cast var437;
        var58[7] = cast { acts: [21], label: Lang.t.get("Renommer", null), cond: function(): Bool {
        if (this.curPage == CGPage.CGPresets && !this.waitingForSeed) {
            if (this.widgets[this.curWidgetId] != null) {
                if (this.widgets[this.curWidgetId].isEnable) {
                    return this.widgets[this.curWidgetId].hasAlt;
                }
            }
        }
        return false;
    } };
        var58[8] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var58));
        this.setAchievWarning();
        this.fControlLabel.reflow();
    }

    public function close(launchGame: Bool): Void {
        var audio: Audio = Audio.ME;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audio.playUIEvent((cast loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.destroyed = true;
        if (this.isForMod) {
            Boot.exit();
        } else {
            this.ts.onLeavingCustomGameMenu(launchGame);
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.cgData.checkIntegrity(this.user);
        this.cgData.save(null);
        this.controller.dispose();
        this.bg.removeChildren();
    }

    public override function update(): Void {
        var controller6: tool.Controller.ControllerAccess;
        var parent2: tool.Controller;
        var var96: Int;
        var var104: Bool;
        var var108: Int;
        var var19: Bool;
        var var120: Int;
        var var21: Bool;
        var var130: Bool;
        var var150: Bool;
        var var155: Bool;
        var controller7: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var197: Int;
        var var207: Bool;
        var var211: Int;
        var var221: Bool;
        var var225: Int;
        var var24: Bool;
        var var235: Bool;
        var cd2: Cooldown;
        var var271: Float;
        var var38: CdInst;
        var var291: CdInst;
        var cd3: Cooldown;
        var var316: Float;
        var var319: CdInst;
        var var340: CdInst;
        var controller8: tool.Controller.ControllerAccess;
        var parent4: tool.Controller;
        var var399: Int;
        var var409: Bool;
        var var413: Int;
        var var423: Bool;
        var var427: Int;
        var var437: Bool;
        var var438: Bool;
        var var458: Bool;
        var var465: Bool;
        var controller9: tool.Controller.ControllerAccess;
        var parent5: tool.Controller;
        var var507: Int;
        var var517: Bool;
        var var521: Int;
        var var531: Bool;
        var var535: Int;
        var var43: Bool;
        var var545: Bool;
        var cd4: Cooldown;
        var var594: Float;
        var var597: CdInst;
        var var618: CdInst;
        var cd5: Cooldown;
        var var644: Float;
        var var647: CdInst;
        var var668: CdInst;
        var parent6: tool.Controller;
        var var725: Int;
        var var735: Bool;
        var var739: Int;
        var var749: Bool;
        var var753: Int;
        var var763: Bool;
        var var764: Bool;
        var var784: Bool;
        var controller2: tool.Controller.ControllerAccess;
        var parent7: tool.Controller;
        var var826: Int;
        var var836: Bool;
        var var840: Int;
        var var849: Bool;
        var var853: Int;
        var var46: Bool;
        var var863: Bool;
        var var883: Bool;
        var var886: Bool;
        var cd6: Cooldown;
        var cdList2: Array<CdInst>;
        var k2: Int;
        var parent8: tool.Controller;
        var var944: Int;
        var var954: Bool;
        var var958: Int;
        var var968: Bool;
        var var972: Int;
        var var49: Bool;
        var var982: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var parent9: tool.Controller;
        var var1054: Int;
        var var1064: Bool;
        var var1068: Int;
        var var1077: Bool;
        var var1081: Int;
        var var55: Bool;
        var var1091: Bool;
        var var1098: Int;
        var var1099: CGPage;
        var var1100: Int;
        var var1101: CGPage;
        var var1103: Int;
        var var1104: CGPage;
        var var1106: Int;
        var var1107: CGPage;
        var var1109: Int;
        var controller4: tool.Controller.ControllerAccess;
        var parent10: tool.Controller;
        var var1151: Int;
        var var1161: Bool;
        var var1165: Int;
        var var1174: Bool;
        var var1178: Int;
        var var59: Bool;
        var var1188: Bool;
        var var1195: Int;
        var var1196: CGPage;
        var var1198: Int;
        var var1199: CGPage;
        var var1201: Int;
        var var1202: CGPage;
        var var1204: Int;
        var var1205: CGPage;
        var var1207: Int;
        var controller5: tool.Controller.ControllerAccess;
        var parent11: tool.Controller;
        var var1249: Int;
        var var1259: Bool;
        var var1263: Int;
        var var1272: Bool;
        var var1276: Int;
        var var61: Bool;
        var var1286: Bool;
        var var1300: Int;
        var var1303: CGPage;
        var var1305: Int;
        super.update();
        if (this.controller != null && !this.waitingForSeed) {
            if (this.curWidgetId < this.widgets.length - 1) {
                controller6 = this.controller;
                if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                    parent2 = controller6.parent;
                    if (!parent2.padIsDown(parent2.get_bindings().padA[12]) && !parent2.padIsDown(parent2.get_bindings().padB[12]) && !parent2.padIsDown(parent2.get_bindings().padC[12])) {
                        var96 = parent2.get_bindings().primary[12];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var96 >= 0) {
                            var104 = hxd.Key.isDown(var96);
                        } else {
                            var104 = false;
                        }
                        if (!var104) {
                            var108 = parent2.get_bindings().secondary[12];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var108 >= 0) {
                                var19 = hxd.Key.isDown(var108);
                            } else {
                                var19 = false;
                            }
                        } else {
                            var19 = true;
                        }
                        if (!var19) {
                            var120 = parent2.get_bindings().third[12];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var120 >= 0) {
                                var21 = hxd.Key.isDown(var120);
                            } else {
                                var21 = false;
                            }
                            var130 = var21;
                        } else {
                            var130 = true;
                        }
                    } else {
                        var130 = true;
                    }
                    var150 = var130 || parent2.padIsDown(parent2.defaultInputsForDir(12)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(12)[1]);
                } else {
                    var150 = false;
                }
                var155 = var150 && !this.cd.fastCheck.exists(54525952);
            } else {
                controller7 = this.controller;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    parent3 = controller7.parent;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[12]) && !parent3.padIsPressed(parent3.get_bindings().padB[12]) && !parent3.padIsPressed(parent3.get_bindings().padC[12])) {
                        var197 = parent3.get_bindings().primary[12];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var197 >= 0) {
                            var207 = hxd.Key.isPressed(var197);
                        } else {
                            var207 = false;
                        }
                        if (!var207) {
                            var211 = parent3.get_bindings().secondary[12];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var211 >= 0) {
                                var221 = hxd.Key.isPressed(var211);
                            } else {
                                var221 = false;
                            }
                        } else {
                            var221 = true;
                        }
                        if (!var221) {
                            var225 = parent3.get_bindings().third[12];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var225 >= 0) {
                                var24 = hxd.Key.isPressed(var225);
                            } else {
                                var24 = false;
                            }
                            var235 = var24;
                        } else {
                            var235 = true;
                        }
                    } else {
                        var235 = true;
                    }
                    var155 = var235 || parent3.padIsPressed(parent3.defaultInputsForDir(12)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(12)[1]);
                } else {
                    var155 = false;
                }
            }
            if (var155) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                this.select(this.curWidgetId + 1);
                cd2 = this.cd;
                var271 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var38 = cd2._getCdObject(54525952);
                if (var38 == null || !(var271 < var38.frames) || !false) {
                    if (var271 <= 0.0) {
                        if (var38 != null) {
                            cd2.cdList.remove(var38);
                            var38.frames = 0.0;
                            var38.cb = null;
                            cd2.fastCheck.remove(var38.k);
                        }
                    } else {
                        cd2.fastCheck.set(54525952, true);
                        if (var38 != null) {
                            var38.frames = var271;
                        } else {
                            cd2.cdList.push(new CdInst(54525952, var271));
                        }
                    }
                    var zzCb4: (Void -> Dynamic) = null;
                    if (zzCb4 != null) {
                        if (var271 <= 0.0) {
                            (zzCb4 : () -> Dynamic)();
                        } else {
                            var291 = cd2._getCdObject(54525952);
                            if (var291 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var291.cb = null;
                        }
                    }
                }
                cd3 = this.cd;
                var316 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var319 = cd3._getCdObject(218103808);
                if (var319 == null || !(var316 < var319.frames) || !false) {
                    if (var316 <= 0.0) {
                        if (var319 != null) {
                            cd3.cdList.remove(var319);
                            var319.frames = 0.0;
                            var319.cb = null;
                            cd3.fastCheck.remove(var319.k);
                        }
                    } else {
                        cd3.fastCheck.set(218103808, true);
                        if (var319 != null) {
                            var319.frames = var316;
                        } else {
                            cd3.cdList.push(new CdInst(218103808, var316));
                        }
                    }
                    var zzCb5: (Void -> Dynamic) = null;
                    if (zzCb5 != null) {
                        if (var316 <= 0.0) {
                            (zzCb5 : () -> Dynamic)();
                        } else {
                            var340 = cd3._getCdObject(218103808);
                            if (var340 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var340.cb = null;
                        }
                    }
                }
            }
            if (this.curWidgetId > 0) {
                controller8 = this.controller;
                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    parent4 = controller8.parent;
                    if (!parent4.padIsDown(parent4.get_bindings().padA[10]) && !parent4.padIsDown(parent4.get_bindings().padB[10]) && !parent4.padIsDown(parent4.get_bindings().padC[10])) {
                        var399 = parent4.get_bindings().primary[10];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var399 >= 0) {
                            var409 = hxd.Key.isDown(var399);
                        } else {
                            var409 = false;
                        }
                        if (!var409) {
                            var413 = parent4.get_bindings().secondary[10];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var413 >= 0) {
                                var423 = hxd.Key.isDown(var413);
                            } else {
                                var423 = false;
                            }
                        } else {
                            var423 = true;
                        }
                        if (!var423) {
                            var427 = parent4.get_bindings().third[10];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var427 >= 0) {
                                var437 = hxd.Key.isDown(var427);
                            } else {
                                var437 = false;
                            }
                            var438 = var437;
                        } else {
                            var438 = true;
                        }
                    } else {
                        var438 = true;
                    }
                    var458 = var438 || parent4.padIsDown(parent4.defaultInputsForDir(10)[0]) || parent4.padIsDown(parent4.defaultInputsForDir(10)[1]);
                } else {
                    var458 = false;
                }
                var465 = var458 && !this.cd.fastCheck.exists(54525952);
            } else {
                controller9 = this.controller;
                if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                    parent5 = controller9.parent;
                    if (!parent5.padIsPressed(parent5.get_bindings().padA[10]) && !parent5.padIsPressed(parent5.get_bindings().padB[10]) && !parent5.padIsPressed(parent5.get_bindings().padC[10])) {
                        var507 = parent5.get_bindings().primary[10];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var507 >= 0) {
                            var517 = hxd.Key.isPressed(var507);
                        } else {
                            var517 = false;
                        }
                        if (!var517) {
                            var521 = parent5.get_bindings().secondary[10];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var521 >= 0) {
                                var531 = hxd.Key.isPressed(var521);
                            } else {
                                var531 = false;
                            }
                        } else {
                            var531 = true;
                        }
                        if (!var531) {
                            var535 = parent5.get_bindings().third[10];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var535 >= 0) {
                                var43 = hxd.Key.isPressed(var535);
                            } else {
                                var43 = false;
                            }
                            var545 = var43;
                        } else {
                            var545 = true;
                        }
                    } else {
                        var545 = true;
                    }
                    var465 = var545 || parent5.padIsPressed(parent5.defaultInputsForDir(10)[0]) || parent5.padIsPressed(parent5.defaultInputsForDir(10)[1]);
                } else {
                    var465 = false;
                }
            }
            if (var465) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                this.select(this.curWidgetId - 1);
                cd4 = this.cd;
                var594 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var597 = cd4._getCdObject(54525952);
                if (var597 == null || !(var594 < var597.frames) || !false) {
                    if (var594 <= 0.0) {
                        if (var597 != null) {
                            cd4.cdList.remove(var597);
                            var597.frames = 0.0;
                            var597.cb = null;
                            cd4.fastCheck.remove(var597.k);
                        }
                    } else {
                        cd4.fastCheck.set(54525952, true);
                        if (var597 != null) {
                            var597.frames = var594;
                        } else {
                            cd4.cdList.push(new CdInst(54525952, var594));
                        }
                    }
                    var zzCb6: (Void -> Dynamic) = null;
                    if (zzCb6 != null) {
                        if (var594 <= 0.0) {
                            (zzCb6 : () -> Dynamic)();
                        } else {
                            var618 = cd4._getCdObject(54525952);
                            if (var618 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var618.cb = null;
                        }
                    }
                }
                cd5 = this.cd;
                var644 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var647 = cd5._getCdObject(218103808);
                if (var647 == null || !(var644 < var647.frames) || !false) {
                    if (var644 <= 0.0) {
                        if (var647 != null) {
                            cd5.cdList.remove(var647);
                            var647.frames = 0.0;
                            var647.cb = null;
                            cd5.fastCheck.remove(var647.k);
                        }
                    } else {
                        cd5.fastCheck.set(218103808, true);
                        if (var647 != null) {
                            var647.frames = var644;
                        } else {
                            cd5.cdList.push(new CdInst(218103808, var644));
                        }
                    }
                    var zzCb7: (Void -> Dynamic) = null;
                    if (zzCb7 != null) {
                        if (var644 <= 0.0) {
                            (zzCb7 : () -> Dynamic)();
                        } else {
                            var668 = cd5._getCdObject(218103808);
                            if (var668 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var668.cb = null;
                        }
                    }
                }
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                parent6 = controller10.parent;
                if (!parent6.padIsDown(parent6.get_bindings().padA[12]) && !parent6.padIsDown(parent6.get_bindings().padB[12]) && !parent6.padIsDown(parent6.get_bindings().padC[12])) {
                    var725 = parent6.get_bindings().primary[12];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var725 >= 0) {
                        var735 = hxd.Key.isDown(var725);
                    } else {
                        var735 = false;
                    }
                    if (!var735) {
                        var739 = parent6.get_bindings().secondary[12];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var739 >= 0) {
                            var749 = hxd.Key.isDown(var739);
                        } else {
                            var749 = false;
                        }
                    } else {
                        var749 = true;
                    }
                    if (!var749) {
                        var753 = parent6.get_bindings().third[12];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var753 >= 0) {
                            var763 = hxd.Key.isDown(var753);
                        } else {
                            var763 = false;
                        }
                        var764 = var763;
                    } else {
                        var764 = true;
                    }
                } else {
                    var764 = true;
                }
                var784 = var764 || parent6.padIsDown(parent6.defaultInputsForDir(12)[0]) || parent6.padIsDown(parent6.defaultInputsForDir(12)[1]);
            } else {
                var784 = false;
            }
            if (!var784) {
                controller2 = this.controller;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    parent7 = controller2.parent;
                    if (!parent7.padIsDown(parent7.get_bindings().padA[10]) && !parent7.padIsDown(parent7.get_bindings().padB[10]) && !parent7.padIsDown(parent7.get_bindings().padC[10])) {
                        var826 = parent7.get_bindings().primary[10];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var826 >= 0) {
                            var836 = hxd.Key.isDown(var826);
                        } else {
                            var836 = false;
                        }
                        if (!var836) {
                            var840 = parent7.get_bindings().secondary[10];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var840 >= 0) {
                                var849 = hxd.Key.isDown(var840);
                            } else {
                                var849 = false;
                            }
                        } else {
                            var849 = true;
                        }
                        if (!var849) {
                            var853 = parent7.get_bindings().third[10];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var853 >= 0) {
                                var46 = hxd.Key.isDown(var853);
                            } else {
                                var46 = false;
                            }
                            var863 = var46;
                        } else {
                            var863 = true;
                        }
                    } else {
                        var863 = true;
                    }
                    var883 = var863 || parent7.padIsDown(parent7.defaultInputsForDir(10)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(10)[1]);
                } else {
                    var883 = false;
                }
                var886 = !var883;
            } else {
                var886 = false;
            }
            if (var886) {
                cd6 = this.cd;
                for (var893 in cd6.cdList) {
                    if (var893.k == 218103808) {
                        cdList2 = cast cd6.cdList;
                        cd6.cdList.remove(var893);
                        var893.frames = 0.0;
                        var893.cb = null;
                        k2 = var893.k;
                        cd6.fastCheck.remove(var893.k);
                        break;
                    }
                }
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                parent8 = controller11.parent;
                if (!parent8.padIsPressed(parent8.get_bindings().padA[14]) && !parent8.padIsPressed(parent8.get_bindings().padB[14]) && !parent8.padIsPressed(parent8.get_bindings().padC[14])) {
                    var944 = parent8.get_bindings().primary[14];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var944 >= 0) {
                        var954 = hxd.Key.isPressed(var944);
                    } else {
                        var954 = false;
                    }
                    if (!var954) {
                        var958 = parent8.get_bindings().secondary[14];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var958 >= 0) {
                            var968 = hxd.Key.isPressed(var958);
                        } else {
                            var968 = false;
                        }
                    } else {
                        var968 = true;
                    }
                    if (!var968) {
                        var972 = parent8.get_bindings().third[14];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var972 >= 0) {
                            var49 = hxd.Key.isPressed(var972);
                        } else {
                            var49 = false;
                        }
                        var982 = var49;
                    } else {
                        var982 = true;
                    }
                } else {
                    var982 = true;
                }
            } else {
                var982 = false;
            }
            if (var982) {
                if (this.curPage != CGPage.CGMain && this.curPage != CGPage.CGPresets && this.curPage != CGPage.CGItems) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click4.wav", hxd.res.Sound) : hxd.res.Sound), null);
                } else {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
                }
                this.widgets[this.curWidgetId].onValidate();
            } else {
                controller3 = this.controller;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    parent9 = controller3.parent;
                    if (!parent9.padIsPressed(parent9.get_bindings().padA[23]) && !parent9.padIsPressed(parent9.get_bindings().padB[23]) && !parent9.padIsPressed(parent9.get_bindings().padC[23])) {
                        var1054 = parent9.get_bindings().primary[23];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1054 >= 0) {
                            var1064 = hxd.Key.isPressed(var1054);
                        } else {
                            var1064 = false;
                        }
                        if (!var1064) {
                            var1068 = parent9.get_bindings().secondary[23];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1068 >= 0) {
                                var1077 = hxd.Key.isPressed(var1068);
                            } else {
                                var1077 = false;
                            }
                        } else {
                            var1077 = true;
                        }
                        if (!var1077) {
                            var1081 = parent9.get_bindings().third[23];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1081 >= 0) {
                                var55 = hxd.Key.isPressed(var1081);
                            } else {
                                var55 = false;
                            }
                            var1091 = var55;
                        } else {
                            var1091 = true;
                        }
                    } else {
                        var1091 = true;
                    }
                } else {
                    var1091 = false;
                }
                if (var1091 && this.curPage != CGPage.CGMain) {
                    var1098 = Type.enumIndex(this.curPage);
                    switch (var1098) {
                        case 0:
                        case 1:
                            var1099 = CGPage.CGItems;
                            this.curPage = var1099;
                            if (var1099 == CGPage.CGMain) {
                                var1100 = this.curWidgetIdMain;
                            } else {
                                var1100 = 0;
                            }
                            this.curWidgetId = var1100;
                            this.onResize();
                        case 2:
                            var1101 = CGPage.CGDetails;
                            this.curPage = var1101;
                            if (var1101 == CGPage.CGMain) {
                                var1103 = this.curWidgetIdMain;
                            } else {
                                var1103 = 0;
                            }
                            this.curWidgetId = var1103;
                            this.onResize();
                        case 3:
                            var1104 = CGPage.CGBindings;
                            this.curPage = var1104;
                            if (var1104 == CGPage.CGMain) {
                                var1106 = this.curWidgetIdMain;
                            } else {
                                var1106 = 0;
                            }
                            this.curWidgetId = var1106;
                            this.onResize();
                        case 4:
                            var1107 = CGPage.CGPresets;
                            this.curPage = var1107;
                            if (var1107 == CGPage.CGMain) {
                                var1109 = this.curWidgetIdMain;
                            } else {
                                var1109 = 0;
                            }
                            this.curWidgetId = var1109;
                            this.onResize();
                    }
                    this.curWidgetId = 0;
                    this.onResize();
                } else {
                    controller4 = this.controller;
                    if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                        parent10 = controller4.parent;
                        if (!parent10.padIsPressed(parent10.get_bindings().padA[22]) && !parent10.padIsPressed(parent10.get_bindings().padB[22]) && !parent10.padIsPressed(parent10.get_bindings().padC[22])) {
                            var1151 = parent10.get_bindings().primary[22];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1151 >= 0) {
                                var1161 = hxd.Key.isPressed(var1151);
                            } else {
                                var1161 = false;
                            }
                            if (!var1161) {
                                var1165 = parent10.get_bindings().secondary[22];
                                if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1165 >= 0) {
                                    var1174 = hxd.Key.isPressed(var1165);
                                } else {
                                    var1174 = false;
                                }
                            } else {
                                var1174 = true;
                            }
                            if (!var1174) {
                                var1178 = parent10.get_bindings().third[22];
                                if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1178 >= 0) {
                                    var59 = hxd.Key.isPressed(var1178);
                                } else {
                                    var59 = false;
                                }
                                var1188 = var59;
                            } else {
                                var1188 = true;
                            }
                        } else {
                            var1188 = true;
                        }
                    } else {
                        var1188 = false;
                    }
                    if (var1188 && this.curPage != CGPage.CGMain) {
                        var1195 = Type.enumIndex(this.curPage);
                        switch (var1195) {
                            case 0:
                            case 1:
                                var1196 = CGPage.CGBindings;
                                this.curPage = var1196;
                                if (var1196 == CGPage.CGMain) {
                                    var1198 = this.curWidgetIdMain;
                                } else {
                                    var1198 = 0;
                                }
                                this.curWidgetId = var1198;
                                this.onResize();
                            case 2:
                                var1199 = CGPage.CGPresets;
                                this.curPage = var1199;
                                if (var1199 == CGPage.CGMain) {
                                    var1201 = this.curWidgetIdMain;
                                } else {
                                    var1201 = 0;
                                }
                                this.curWidgetId = var1201;
                                this.onResize();
                            case 3:
                                var1202 = CGPage.CGItems;
                                this.curPage = var1202;
                                if (var1202 == CGPage.CGMain) {
                                    var1204 = this.curWidgetIdMain;
                                } else {
                                    var1204 = 0;
                                }
                                this.curWidgetId = var1204;
                                this.onResize();
                            case 4:
                                var1205 = CGPage.CGDetails;
                                this.curPage = var1205;
                                if (var1205 == CGPage.CGMain) {
                                    var1207 = this.curWidgetIdMain;
                                } else {
                                    var1207 = 0;
                                }
                                this.curWidgetId = var1207;
                                this.onResize();
                        }
                        this.curWidgetId = 0;
                        this.onResize();
                    } else {
                        controller5 = this.controller;
                        if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                            parent11 = controller5.parent;
                            if (!parent11.padIsPressed(parent11.get_bindings().padA[16]) && !parent11.padIsPressed(parent11.get_bindings().padB[16]) && !parent11.padIsPressed(parent11.get_bindings().padC[16])) {
                                var1249 = parent11.get_bindings().primary[16];
                                if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1249 >= 0) {
                                    var1259 = hxd.Key.isPressed(var1249);
                                } else {
                                    var1259 = false;
                                }
                                if (!var1259) {
                                    var1263 = parent11.get_bindings().secondary[16];
                                    if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1263 >= 0) {
                                        var1272 = hxd.Key.isPressed(var1263);
                                    } else {
                                        var1272 = false;
                                    }
                                } else {
                                    var1272 = true;
                                }
                                if (!var1272) {
                                    var1276 = parent11.get_bindings().third[16];
                                    if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1276 >= 0) {
                                        var61 = hxd.Key.isPressed(var1276);
                                    } else {
                                        var61 = false;
                                    }
                                    var1286 = var61;
                                } else {
                                    var1286 = true;
                                }
                            } else {
                                var1286 = true;
                            }
                        } else {
                            var1286 = false;
                        }
                        if (var1286) {
                            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
                            var1300 = Type.enumIndex(this.curPage);
                            if (var1300 == 0) {
                                this.close(false);
                            } else {
                                var1303 = CGPage.CGMain;
                                this.curPage = var1303;
                                if (var1303 == CGPage.CGMain) {
                                    var1305 = this.curWidgetIdMain;
                                } else {
                                    var1305 = 0;
                                }
                                this.curWidgetId = var1305;
                                this.onResize();
                            }
                        }
                    }
                }
            }
        }
        if (this.widgets[this.curWidgetId] != null) {
            if (this.widgets[this.curWidgetId].onUpdate != null) {
                this.widgets[this.curWidgetId].onUpdate();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var18: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var var22: Float = 0.2 * Math.cos(var18 * cast(v02, Float));
        this.selectionSG.alpha = this.selection.alpha = 0.8 + var22;
        var var29: Float = 0.15 * Math.sin(this.ftime * 0.15);
        this.achievWarning.alpha = 0.85 + var29;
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

    public static function __anon_36599(f: ((String) -> Void)): Void {
        f("Brutality");
    }

    public static function __anon_36600(f: ((String) -> Void)): Void {
        f("Tactic");
    }

    public static function __anon_36601(f: ((String) -> Void)): Void {
        f("Survival");
    }

    public static function __anon_36602(f: ((Int) -> Void)): Void {
        f(1);
    }

    public static function __anon_36603(f: ((Int) -> Void)): Void {
        f(2);
    }

    public static function __anon_36604(f: ((Int) -> Void)): Void {
        f(3);
    }

    public static function __anon_36605(f: ((Int) -> Void)): Void {
        f(4);
    }

    public static function __anon_36606(f: ((Int) -> Void)): Void {
        f(5);
    }

    public static function __anon_36607(f: ((Int) -> Void)): Void {
        f(6);
    }

    public static function __anon_36608(f: ((Int) -> Void)): Void {
        f(7);
    }

    public static function __anon_36609(f: ((Int) -> Void)): Void {
        f(8);
    }

    public static function __anon_36610(f: ((Int) -> Void)): Void {
        f(9);
    }

    public static function __anon_36611(f: ((Int) -> Void)): Void {
        f(10);
    }

    public static function __anon_36623(): Void {
    }

    public static function __anon_36635(): Void {
    }

    public static function __anon_36636(arg0: __ClosureCtx_23812, i: Int): Float {
        var var7: Float;
        var cgDataPrctForge: Array<Float> = (switch (arg0) { case __ClosureCtx_23812.Ctx(__param, _): __param; }).cgData.prctForge;
        var var12: Int = (switch (arg0) { case __ClosureCtx_23812.Ctx(_, __param): __param; }) - 1;
        if (i == -1) {
            var7 = i;
        } else {
            var7 = i / 100.0;
        }
        cgDataPrctForge[var12] = var7;
        return var7;
    }

    public static function __anon_36641(): Void {
    }

    public static function __anon_36642(): Void {
    }

    public static function __anon_36643(): Void {
    }

    public static function __anon_36648(): Void {
    }

    public static function __anon_36649(): Void {
    }

    public static function __anon_36650(): Void {
    }

    public static function __anon_36651(): Void {
    }

    public static function __anon_36655(): Void {
    }

    public static function __anon_36656(): Void {
    }

    public static function __anon_36657(): Void {
    }

    public static function __anon_36662(arg0: __ClosureCtx_23816, e: Bool): Void {
        if (e) {
            (switch (arg0) { case __ClosureCtx_23816.Ctx(__param, _): __param; }).cgData.enableGP((switch (arg0) { case __ClosureCtx_23816.Ctx(_, __param): __param; }));
        } else {
            (switch (arg0) { case __ClosureCtx_23816.Ctx(__param, _): __param; }).cgData.disableGP((switch (arg0) { case __ClosureCtx_23816.Ctx(_, __param): __param; }));
        }
    }

    public static function __anon_36689(pr_: __ClosureCtx_23828): Void {
        var var67: Int;
        var var75: Bool;
        var var79: Int;
        var var19: Bool;
        var var91: Int;
        var var21: Bool;
        var var101: Bool;
        var parent3: tool.Controller;
        var var160: Int;
        var var170: Bool;
        var var174: Int;
        var var183: Bool;
        var var187: Int;
        var var28: Bool;
        var var197: Bool;
        var var202: String;
        var var207: String;
        var ti: TextInput;
        var controller2: tool.Controller.ControllerAccess = (switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }).controller;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[20]) && !parent2.padIsPressed(parent2.get_bindings().padB[20]) && !parent2.padIsPressed(parent2.get_bindings().padC[20])) {
                var67 = parent2.get_bindings().primary[20];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var67 >= 0) {
                    var75 = hxd.Key.isPressed(var67);
                } else {
                    var75 = false;
                }
                if (!var75) {
                    var79 = parent2.get_bindings().secondary[20];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var79 >= 0) {
                        var19 = hxd.Key.isPressed(var79);
                    } else {
                        var19 = false;
                    }
                } else {
                    var19 = true;
                }
                if (!var19) {
                    var91 = parent2.get_bindings().third[20];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var91 >= 0) {
                        var21 = hxd.Key.isPressed(var91);
                    } else {
                        var21 = false;
                    }
                    var101 = var21;
                } else {
                    var101 = true;
                }
            } else {
                var101 = true;
            }
        } else {
            var101 = false;
        }
        if (var101) {
            var customPresetNameCache3: Array<Dynamic> = (switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }).customPresetNameCache;
            var var108: Int = (cast((switch (pr_) { case __ClosureCtx_23828.Ctx(_, __param, _): __param; }), Int) : Int) - 1;
            var cgDataCustomName: String = (switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }).cgData.customName;
            customPresetNameCache3[var108] = cgDataCustomName;
            (switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }).cgData.save((switch (pr_) { case __ClosureCtx_23828.Ctx(_, __param, _): __param; }));
            (switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }).cgData.setPreset((switch (pr_) { case __ClosureCtx_23828.Ctx(__param, _, _): __param; }));
            (switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }).redraw();
            (switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }).flash();
        } else {
            var controller3: tool.Controller.ControllerAccess = (switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }).controller;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent3 = controller3.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[21]) && !parent3.padIsPressed(parent3.get_bindings().padB[21]) && !parent3.padIsPressed(parent3.get_bindings().padC[21])) {
                    var160 = parent3.get_bindings().primary[21];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var160 >= 0) {
                        var170 = hxd.Key.isPressed(var160);
                    } else {
                        var170 = false;
                    }
                    if (!var170) {
                        var174 = parent3.get_bindings().secondary[21];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var174 >= 0) {
                            var183 = hxd.Key.isPressed(var174);
                        } else {
                            var183 = false;
                        }
                    } else {
                        var183 = true;
                    }
                    if (!var183) {
                        var187 = parent3.get_bindings().third[21];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var187 >= 0) {
                            var28 = hxd.Key.isPressed(var187);
                        } else {
                            var28 = false;
                        }
                        var197 = var28;
                    } else {
                        var197 = true;
                    }
                } else {
                    var197 = true;
                }
            } else {
                var197 = false;
            }
            if (var197) {
                var202 = GetText.inlineL113(Lang.t, "Quel nom pour cette présélection personnalisée ?", null);
                var207 = GetText.inlineL113(Lang.t, "Laissez le champ vide pour réinitialiser le nom.", null);
                ti = new TextInput((switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }), var202, var207, (switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }).cgData.customName, function(slotCustom: String) {
        (switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }).cgData.customName = slotCustom;
        var customPresetNameCache2: Array<Dynamic> = (switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }).customPresetNameCache;
        var var11: Int = (cast((switch (pr_) { case __ClosureCtx_23828.Ctx(_, __param, _): __param; }), Int) : Int) - 1;
        customPresetNameCache2[var11] = slotCustom;
        (switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }).cgData.save((switch (pr_) { case __ClosureCtx_23828.Ctx(_, __param, _): __param; }));
    }, null, null, null);
            }
        }
    }

    public static function __anon_36698(userMetaValue: __ClosureCtx_23835, onUpdateValue: hxd.Event): Void {
        var controller2: tool.Controller.ControllerAccess = (switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, _, _, _, __param): __param; }).controller;
        if (controller2.parent.exclusiveId != controller2.id) {
            return;
        }
        var indexOf2: Int = (switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, _, __param, _, _): __param; }).indexOf((switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, _, _, __param, _): __param; }), null);
        if ((switch (userMetaValue) { case __ClosureCtx_23835.Ctx(__param, _, _, _, _, _, _): __param; }) >= indexOf2 && !(switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, _, _, _, __param): __param; }).waitingForSeed) {
            var indexOf3: Int = (switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, _, __param, _, _): __param; }).indexOf((switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, _, _, __param, _): __param; }), null);
            var var23: Array<Int> = (switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, __param, _, _, _): __param; });
            var23[0] = indexOf3;
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), null);
            var length2: Int = (switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, _, __param, _, _): __param; }).length;
            for (i in 0...length2) {
                if (i == 0) {
                    (switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, _, __param, _, _): __param; })[i].alpha = ((switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, __param, _, _, _): __param; })[0] == 0 ? 1.0 : 0.25);
                } else {
                    (switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, _, __param, _, _): __param; })[i].alpha = ((switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, __param, _, _, _): __param; })[0] >= i ? 1.0 : 0.25);
                }
            }
            (switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, __param, _, _, _, _, _): __param; })((switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, __param, _, _, _): __param; })[0]);
            var indexOf4: Int = (switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, _, _, _, __param): __param; }).widgets.indexOf((switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, __param, _, _, _, _): __param; }), null);
            (switch (userMetaValue) { case __ClosureCtx_23835.Ctx(_, _, _, _, _, _, __param): __param; }).select(indexOf4);
            return;
        }
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), null);
    }

    public static function __anon_36702(cgw: __ClosureCtx_23843, bmp: h2d.Object<Dynamic>): Float {
        return bmp.globalToLocal((switch (cgw) { case __ClosureCtx_23843.Ctx(__param, _): __param; }).localToGlobal(null)).y + (switch (cgw) { case __ClosureCtx_23843.Ctx(_, __param): __param; }).y;
    }

    public static function __anon_36709(min: __ClosureCtx_23859, max: hxd.Event): Void {
        var var6: Bool = (switch (min) { case __ClosureCtx_23859.Ctx(_, _, _, _, _, __param): __param; })[0];
        if (var6) {
            var var27: Int = Std.int(max.relX / 50.0 * ((switch (min) { case __ClosureCtx_23859.Ctx(_, __param, _, _, _, _): __param; }) - (switch (min) { case __ClosureCtx_23859.Ctx(__param, _, _, _, _, _): __param; })) / (switch (min) { case __ClosureCtx_23859.Ctx(_, _, __param, _, _, _): __param; })) * (switch (min) { case __ClosureCtx_23859.Ctx(_, _, __param, _, _, _): __param; });
            var var11: Array<Int> = (switch (min) { case __ClosureCtx_23859.Ctx(_, _, _, __param, _, _): __param; });
            var11[0] = (switch (min) { case __ClosureCtx_23859.Ctx(__param, _, _, _, _, _): __param; }) + var27;
            (switch (min) { case __ClosureCtx_23859.Ctx(_, _, _, _, __param, _): __param; })();
        }
    }

    public static function __anon_36710(min: __ClosureCtx_23859, max: hxd.Event): Void {
        var var25: Int = Std.int(max.relX / 50.0 * ((switch (min) { case __ClosureCtx_23859.Ctx(_, __param, _, _, _, _): __param; }) - (switch (min) { case __ClosureCtx_23859.Ctx(__param, _, _, _, _, _): __param; })) / (switch (min) { case __ClosureCtx_23859.Ctx(_, _, __param, _, _, _): __param; })) * (switch (min) { case __ClosureCtx_23859.Ctx(_, _, __param, _, _, _): __param; });
        var var7: Array<Int> = (switch (min) { case __ClosureCtx_23859.Ctx(_, _, _, __param, _, _): __param; });
        var7[0] = (switch (min) { case __ClosureCtx_23859.Ctx(__param, _, _, _, _, _): __param; }) + var25;
        (switch (min) { case __ClosureCtx_23859.Ctx(_, _, _, _, __param, _): __param; })();
        var var12: Array<Dynamic> = (switch (min) { case __ClosureCtx_23859.Ctx(_, _, _, _, _, __param): __param; });
        var12[0] = true;
    }

    public static function __anon_36731(id: __ClosureCtx_23870): Void {
        var pixelScale: Float = (switch (id) { case __ClosureCtx_23870.Ctx(_, _, _, __param): __param; }).get_pixelScale();
        (switch (id) { case __ClosureCtx_23870.Ctx(_, _, __param, _): __param; }).posChanged = true;
        (switch (id) { case __ClosureCtx_23870.Ctx(_, _, __param, _): __param; }).scaleX = pixelScale;
        (switch (id) { case __ClosureCtx_23870.Ctx(_, _, __param, _): __param; }).posChanged = true;
        (switch (id) { case __ClosureCtx_23870.Ctx(_, _, __param, _): __param; }).scaleY = pixelScale;
        var var16: Bool = (switch (id) { case __ClosureCtx_23870.Ctx(_, _, _, __param): __param; }).cgData.itemIsLocked((switch (id) { case __ClosureCtx_23870.Ctx(__param, _, _, _): __param; })) && !(switch (id) { case __ClosureCtx_23870.Ctx(_, __param, _, _): __param; });
        (switch (id) { case __ClosureCtx_23870.Ctx(_, _, __param, _): __param; }).alpha = (var16 ? 0.2 : 1.0);
    }

    public static function __anon_36732(cgw: __ClosureCtx_23873, nums: hxd.Event): Void {
        var controller2: tool.Controller.ControllerAccess = (switch (cgw) { case __ClosureCtx_23873.Ctx(_, _, _, _, _, _, _, __param): __param; }).controller;
        if (controller2.parent.exclusiveId != controller2.id) {
            return;
        }
        (switch (cgw) { case __ClosureCtx_23873.Ctx(_, _, _, _, _, _, _, __param): __param; }).waitingForSeed = true;
        var indexOf2: Int = (switch (cgw) { case __ClosureCtx_23873.Ctx(_, __param, _, _, _, _, _, _): __param; }).indexOf((switch (cgw) { case __ClosureCtx_23873.Ctx(_, _, _, _, _, _, __param, _): __param; }), null);
        var var13: Array<Int> = (switch (cgw) { case __ClosureCtx_23873.Ctx(_, _, __param, _, _, _, _, _): __param; });
        var13[0] = indexOf2;
        var visible2: Bool = (switch (cgw) { case __ClosureCtx_23873.Ctx(_, _, _, __param, _, _, _, _): __param; }).set_visible(true);
        var visible: Bool = (switch (cgw) { case __ClosureCtx_23873.Ctx(_, _, _, _, __param, _, _, _): __param; }).set_visible(visible2);
        (switch (cgw) { case __ClosureCtx_23873.Ctx(_, _, _, _, _, __param, _, _): __param; }).set_visible(visible);
        var indexOf3: Int = (switch (cgw) { case __ClosureCtx_23873.Ctx(_, _, _, _, _, _, _, __param): __param; }).widgets.indexOf((switch (cgw) { case __ClosureCtx_23873.Ctx(__param, _, _, _, _, _, _, _): __param; }), null);
        (switch (cgw) { case __ClosureCtx_23873.Ctx(_, _, _, _, _, _, _, __param): __param; }).select(indexOf3);
    }
}
