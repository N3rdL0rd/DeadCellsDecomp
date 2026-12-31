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

    public function new(cg: Pkg_libs_Cooldown_CustomGame, isEnable: Bool, parent: h2d.Object) {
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
        var value: Float = cast(v02, Float) * 0.01;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        super.set_paddingLeft(Std.int(value * customStageWidth * 1.5));
        super.set_verticalAlign(h2d.Flow.FlowAlign.Top);
        super.set_enableInteractive(true);
        this.interactive.onMove = (this_) -> {
        var mainFlow2: h2d.Flow;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var mainFlow3: h2d.Flow;
        var y: Float;
        var controller: tool.Controller.ControllerAccess = cg.controller;
        if (controller.parent.exclusiveId != controller.id) {
            return;
        }
        var curWidgetId: Int = cg.curWidgetId;
        if (curWidgetId != cg.widgets.indexOf(this, null) && !cg.waitingForSeed) {
            var indexOf: Int = cg.widgets.indexOf(this, null);
            cg.select(indexOf, true);
            var curY: Float = cg.mask.globalToLocal(this.localToGlobal(null)).y;
            var value5: Float = curY + this.get_outerHeight();
            var maskHeight: Float = cg.mask.height;
            if (maskHeight < value5) {
                mainFlow2 = cg.mainFlow;
                value2 = cg.mainFlow.globalToLocal(this.localToGlobal(null)).y + this.get_outerHeight() - cg.mask.height;
                value3 = (this.isItem ? 10.0 : 5.0);
                value4 = value2 + Std.int(cg.get_pixelScale() * value3);
                mainFlow2.y = -value4;
            } else {
                if (curY < 0.0) {
                    mainFlow3 = cg.mainFlow;
                    y = -cg.mainFlow.globalToLocal(this.localToGlobal(null)).y;
                    mainFlow3.y = y;
                }
            }
            cg.updateSelectionPos();
        }
        return;
    };
        this.interactive.onClick = (this_) -> {
        var controller: tool.Controller.ControllerAccess = cg.controller;
        if (controller.parent.exclusiveId != controller.id) {
            return;
        }
        if (cg.waitingForSeed) {
            return;
        }
        var indexOf: Int = cg.widgets.indexOf(this, null);
        cg.select(indexOf, true);
        if (this.onValidate != null) {
            this.onValidate();
        }
        return;
    };
    }

    public function disableAchievement(): Void {
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 1;
        var centerFactorY: Null<Float> = cast 0;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "metaLock", n);
        super.addChild(hSprite);
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        var zzSmooth: Null<Bool> = null;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.achiev = hSprite;
        super.getProperties(this.achiev).set_isAbsolute(true);
        this.reflow();
    }

    public override function reflow(): Void {
        super.reflow();
        if (this.achiev != null) {
            var achiev2: HSprite = this.achiev;
            var pixelScale: Float = Main.ME.pixelScale;
            achiev2.scaleX = pixelScale;
            achiev2.scaleY = pixelScale;
            var achiev3: HSprite = this.achiev;
            var value: Float = 10.0 * Main.ME.pixelScale;
            var paddingLeft: Int = this.paddingLeft;
            var value2: Int = Std.int(value);
            achiev3.x = paddingLeft - value2;
            var achiev4: HSprite = this.achiev;
            var n: Int = Std.int(3.0 * Main.ME.pixelScale);
            achiev4.y = -n;
        }
        if (this.interactive != null) {
            var cg2: Pkg_libs_Cooldown_CustomGame = this.cg;
            var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            this.interactive.width = customStageWidth;
        }
    }

    public function set_isEnable(b: Bool): Bool {
        this.isEnable = b;
        if (this.onToggleEnable != null) {
            this.onToggleEnable();
        }
        return this.isEnable;
    }

    public dynamic function getGlobalX(from: h2d.Object): Float {
        return from.globalToLocal(super.localToGlobal(null)).x + this.paddingLeft;
    }

    public dynamic function getGlobalY(from: h2d.Object): Float {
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
    public var selectionSG: h2d.ScaleGrid;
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
        var value: Float;
        var y: Float;
        if (this.controller == null) {
            return;
        }
        var arg0Controller: tool.Controller.ControllerAccess = this.controller;
        if (arg0Controller.parent.exclusiveId != arg0Controller.id) {
            return;
        }
        if (e.wheelDelta < 0.0) {
            var arg0MainFlow: h2d.Flow = this.mainFlow;
            var value2: Float = this.get_pixelScale() * 30.0;
            var y2: Float = arg0MainFlow.y + Std.int(value2);
            arg0MainFlow.y = y2;
        } else {
            if (e.wheelDelta > 0.0) {
                arg0MainFlow2 = this.mainFlow;
                value = this.get_pixelScale() * 30.0;
                y = arg0MainFlow2.y - Std.int(value);
                arg0MainFlow2.y = y;
            }
        }
        var mainFlowY: Float = this.mainFlow.y;
        if (Std.int(this.get_pixelScale() * 5.0) < mainFlowY) {
            var arg0MainFlow3: h2d.Flow = this.mainFlow;
            var y3: Int = Std.int(this.get_pixelScale() * 5.0);
            arg0MainFlow3.y = y3;
        }
        var mainFlowY2: Float = this.mainFlow.y;
        if (mainFlowY2 < this.mask.height - this.mainFlow.get_outerHeight() - Std.int(this.get_pixelScale() * 5.0)) {
            var arg0MainFlow4: h2d.Flow = this.mainFlow;
            var n: Int = this.mask.height - this.mainFlow.get_outerHeight();
            var n2: Int = Std.int(this.get_pixelScale() * 5.0);
            arg0MainFlow4.y = n - n2;
        }
        this.select(this.curWidgetId, true);
    };
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.mask.addChild(this.boxScroller);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;
        var mask: h2d.Object = this.mask;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (mask != null) {
            mask.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite;
        var zzSmooth2: Null<Bool> = null;
        var zzParent: h2d.Object = null;
        var hSprite2: HSprite = new HSprite(Assets.ui, "selectLeftRight", 0);
        if (zzParent != null) {
            zzParent.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth2 != null) {
            hSprite2.smooth = zzSmooth2;
        }
        this.selection = hSprite2;
        this.mask.addChildAt(this.selection, 0);
        this.selectionSG = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        this.mask.addChildAt(this.selectionSG, 0);
        this.cgData = CustomGameData.load((null : Null<Int>));
        this.widgets = ([] : Array<Pkg_ui_CustomGame_CGWidget>);
        this.waitingForSeed = false;
        this.customPresetNameCache = ([] : Array<String>);
        var presetEnd: Int = 11;
        for (i in 1...presetEnd) {
            this.cacheCustomPresetName(i);
        }
        this.onResize();
    }

    public function setAchievWarning(): Void {
        if (this.achievWarning == null) {
            this.achievWarning = new Text(null, null, null);
            this.achievWarning.set_textAlign(h2d.Text.Align.Right);
            this.achievWarning.set_textColor(16711680);
            this.root.addChildAt(this.achievWarning, 5);
        }
        var t: String = GetText.inlineL113(Lang.t, "Les modifications suivantes désactiveront l'obtention de hauts faits :", null);
        this.cgData.computeLockedItemsStatus(this.user);
        if (this.cgData.hasLockedTooManyItems) {
            t = (t : LocaleString).add(Lang.t.untranslated("\n" + GetText.inlineL113(Lang.t, "Moins de 20 armes ou actifs déverrouillés", null) + " - "));
        }
        for (dfa in this.cgData.disablingFieldAchievements()) {
            var langT: GetText;
            langT = Lang.t;
            var str: String;
            switch (dfa) {
                case "authorizeDoublons":
                    str = Lang.t.get("Autoriser le maniement de deux armes ou actifs de même type", null);
                case "carriedInfection", "hasInfection":
                    str = Lang.t.get("Désactiver le malaise", null);
                case "colorless":
                    str = Lang.t.get("Toutes les armes et les compétences incolores", null);
                case "curseHitOnePercent":
                    str = Lang.t.get("Curses left you at 1hp instead of killing you", null);
                case "cursedChestNumCurse":
                    str = Lang.t.get("Nombre de malédiction d'un coffre maudit", null);
                case "forcedLeftSkill":
                    str = Lang.t.get("Compétence de départ gauche", null);
                case "forcedLeftWeapon":
                    str = Lang.t.get("Arme de départ gauche", null);
                case "forcedRightSkill":
                    str = Lang.t.get("Compétence de départ droite", null);
                case "forcedRightWeapon":
                    str = Lang.t.get("Arme de départ droite", null);
                case "hasInfectionForEasyDifficulties":
                    str = Lang.t.get("Enable malaise", null);
                case "legendary":
                    str = Lang.t.get("U30_CUSTOM_MODE_LEGENDARY_OPTION", null);
                case "mutationLimit":
                    str = Lang.t.get("Augmenter le Nombre de mutations maximum", null);
                case "oldShopCategories":
                    str = Lang.t.get("Utiliser les anciennes catégories pour les magasins.", null);
                case "potionHealInfectionDisabled":
                    str = Lang.t.get("La potion ne soigne plus l'infection", null);
                case "prctOfInfectedFood":
                    str = Lang.t.get("Pourcentage de chances que la nourriture soit infecté", null);
                case "randomHead":
                    str = Lang.t.get("U35_CUSTOMGAME_RANDOM_HEAD_RUN_NAME", null);
                case "randomHeadEveryLevel":
                    str = Lang.t.get("U35_CUSTOMGAME_RANDOM_HEAD_LEVEL_NAME", null);
                case "randomSkin":
                    str = Lang.t.get("Enable random skin", null);
                case "randomSkinEveryLevel":
                    str = Lang.t.get("Randomize skin on every level", null);
                case "startingMoney":
                    str = Lang.t.get("Nombre d'or au départ", null);
                case "unlimitedAmmo":
                    str = Lang.t.get("Munitions illimitées", null);
                case "unlockFountain":
                    str = Lang.t.get("Fontaine de soin permanente", null);
                case "useCustomBindings":
                    str = Lang.t.get("Use alternate binding profile || Alt binding custom", null);
                default:
                    throw dfa + " field has no label";
            }
            t = (t : LocaleString).add(langT.untranslated("\n" + str + " - "));
        }
        if (this.cgData.hasGPModsEnabled()) {
            t = (t : LocaleString).add(Lang.t.untranslated("\n" + GetText.inlineL113(Lang.t, "Présence de modificateur gameplay", null) + " - "));
        }
        this.achievWarning.set_text(t);
        this.achievWarning.set_visible(!this.cgData.allowAchievements(this.user) && this.curPage == CGPage.CGMain);
        var achievWarning: Text = this.achievWarning;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var x: Float = customStageWidth - Std.int(this.get_pixelScale() * 10.0);
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg2: BG = this.bg;
        var str2: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v02: Null<Float> = (cast Data.gui.byId.get(str2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + str2;
        }
        var process: Process = bg2.process;
        var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value: Float = this.get_pixelScale() * 10.0;
        var y: Float = customStageHeight - cast(v02, Float) * 0.01 * customStageHeight2 - Std.int(value) - this.achievWarning.get_textHeight();
        achievWarning.x = x;
        achievWarning.y = y;
    }

    public function redraw(): Void {
        this.mainFlow.removeChildren();
        this.widgets = ([] : Array<Pkg_ui_CustomGame_CGWidget>);
        if (this.curPage == CGPage.CGMain) {
            this.createButtonWidget(GetText.inlineL113(Lang.t, "Présélection de configuration", null), null, function() {
                var curWidgetIdMain: Int;
                var cgPresets: CGPage = CGPage.CGPresets;
                this.curPage = cgPresets;
                if (cgPresets == CGPage.CGMain) {
                    curWidgetIdMain = this.curWidgetIdMain;
                } else {
                    curWidgetIdMain = 0;
                }
                this.curWidgetId = curWidgetIdMain;
                this.onResize();
            });
            this.createButtonWidget(GetText.inlineL113(Lang.t, "Équipement", null), null, function() {
                var curWidgetIdMain: Int;
                var cgPresets: CGPage = CGPage.CGItems;
                this.curPage = cgPresets;
                if (cgPresets == CGPage.CGMain) {
                    curWidgetIdMain = this.curWidgetIdMain;
                } else {
                    curWidgetIdMain = 0;
                }
                this.curWidgetId = curWidgetIdMain;
                this.onResize();
            });
            this.createButtonWidget(GetText.inlineL113(Lang.t, "Options avancées", null), null, function() {
                var curWidgetIdMain: Int;
                var cgPresets: CGPage = CGPage.CGDetails;
                this.curPage = cgPresets;
                if (cgPresets == CGPage.CGMain) {
                    curWidgetIdMain = this.curWidgetIdMain;
                } else {
                    curWidgetIdMain = 0;
                }
                this.curWidgetId = curWidgetIdMain;
                this.onResize();
            });
            this.createButtonWidget(GetText.inlineL113(Lang.t, "Alternate binding profile || Alt binding", null), null, function() {
                var curWidgetIdMain: Int;
                var cgPresets: CGPage = CGPage.CGBindings;
                this.curPage = cgPresets;
                if (cgPresets == CGPage.CGMain) {
                    curWidgetIdMain = this.curWidgetIdMain;
                } else {
                    curWidgetIdMain = 0;
                }
                this.curWidgetId = curWidgetIdMain;
                this.onResize();
            });
            this.mainFlow.addSpacing(25);
            var preset: CGPreset = this.cgData.getPreset();
            var inlineL113: String = GetText.inlineL113(Lang.t, "Lancer la partie personnalisée", null);
            var inlineL113_2: String = (preset != null ? GetText.inlineL113(Lang.t, "(Présélection : {::name::@ST})", { _name: Lang.getCustomPresetName(preset) }) : null);
            this.createButtonWidget(inlineL113, inlineL113_2, () -> this.close(true));
        }
        if (this.curPage == CGPage.CGPresets) {
            this.createSimpleText(null, GetText.inlineL113(Lang.t, "Présélection de configuration", null));
            this.createSimpleText(null, GetText.inlineL113(Lang.t, "Les présélections appliqueront une configuration par défaut, mais vous pourrez tout à fait personnaliser d'autres options dans les onglets suivants.", null), Text.COLORS.get("ST"));
            this.createPresetRadioWidget(null, GetText.inlineL113(Lang.t, "Reset", null), GetText.inlineL113(Lang.t, "Remise à 0", null), this.presetReset, null);
            var n: Int = 0;
            var allEnums: Array<CGPreset> = Type.allEnums(CGPreset);
            while (n < allEnums.length) {
                var length: Int;
                var i1: CGPreset;
                i1 = allEnums[n];
                n++;
                var user2: User;
                var presetOnlyTier2: ((String) -> Void);
                var bind: (Void -> Void);
                var presetOnlyTier3: ((String) -> Void);
                var bind2: (Void -> Void);
                var presetOnlyTier4: ((String) -> Void);
                var bind3: (Void -> Void);
                var user3: User;
                var user4: User;
                var langT: GetText;
                var langT2: GetText;
                var get2: Dynamic;
                var presetCustom2: ((Int) -> Void);
                var bind4: (Void -> Void);
                var customPresetNameCache2: Array<String>;
                var n2: Int;
                var untranslated: String;
                var untranslated2: String;
                var presetCustom3: ((Int) -> Void);
                var bind5: (Void -> Void);
                var customPresetNameCache3: Array<String>;
                var untranslated3: String;
                var untranslated4: String;
                var presetCustom4: ((Int) -> Void);
                var bind6: (Void -> Void);
                var customPresetNameCache4: Array<String>;
                var untranslated5: String;
                var untranslated6: String;
                var presetCustom5: ((Int) -> Void);
                var bind7: (Void -> Void);
                var customPresetNameCache5: Array<String>;
                var untranslated7: String;
                var untranslated8: String;
                var presetCustom6: ((Int) -> Void);
                var bind8: (Void -> Void);
                var customPresetNameCache6: Array<String>;
                var untranslated9: String;
                var untranslated10: String;
                var presetCustom7: ((Int) -> Void);
                var bind9: (Void -> Void);
                var customPresetNameCache7: Array<String>;
                var untranslated11: String;
                var untranslated12: String;
                var presetCustom8: ((Int) -> Void);
                var bind10: (Void -> Void);
                var customPresetNameCache8: Array<String>;
                var untranslated13: String;
                var untranslated14: String;
                var presetCustom9: ((Int) -> Void);
                var bind11: (Void -> Void);
                var customPresetNameCache9: Array<String>;
                var untranslated15: String;
                var untranslated16: String;
                var presetCustom10: ((Int) -> Void);
                var bind12: (Void -> Void);
                var customPresetNameCache10: Array<String>;
                var untranslated17: String;
                var untranslated18: String;
                var presetCustom11: ((Int) -> Void);
                var bind13: (Void -> Void);
                var customPresetNameCache11: Array<String>;
                var untranslated19: String;
                var untranslated20: String;
                switch (i1) {
                    case SpeedRun:
                        if (this.cgData.canUseSpeedRunPreset(this.user)) {
                            this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Timer permanent, tous les éléments débloqués... Ferez vous le meilleur temps ?", null), this.presetSpeedRun, null);
                        }
                    case FullBrut:
                        bind = this.presetOnlyTier.bind("Brutality");
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Que des armes et des compétences de type Brutalité", null), bind, null);
                    case FullTact:
                        bind2 = this.presetOnlyTier.bind("Tactic");
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Que des armes et des compétences de type Tactique", null), bind2, null);
                    case FullSurv:
                        bind3 = this.presetOnlyTier.bind("Survival");
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Que des armes et des compétences de type Survie", null), bind3, null);
                    case FullCaC:
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Que des armes et des compétences au corps à corps", null), this.presetFullCloseCombat, null);
                    case FullDistance:
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Que des armes et des compétences à distance, sans limite de munitions !", null), this.presetFullDistance, null);
                    case GlassNinja:
                        if (this.cgData.canUseGlassNinjaPreset(this.user)) {
                            this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Soyez un ninja surpuissant, mais terriblement fragile !", null), this.presetGlassNinja, null);
                        }
                    case Megafection:
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Tout est fait pour vous octroyer une mort rapide : pas de potion, infection décuplée, monstres et portes explosives...", null), this.presetMegafection, null);
                    case FireAndFlame:
                        if (this.cgData.canUseFireAndFlame(this.user)) {
                            this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Seul le feu les purifieras tous !", null), this.presetFireAndFlame, null);
                        }
                    case CustomPreset1:
                        this.createSimpleText(null, GetText.inlineL113(Lang.t, "Présélections personnalisées", null));
                        this.createSimpleText(null, GetText.inlineL113(Lang.t, "Tout changement de paramètres s'enregistrera automatiquement dans la présélection personnalisée sélectionnée.", null), (Text.COLORS.get("ST") : Null<Int>));
                        bind4 = this.presetCustom.bind(1);
                        customPresetNameCache2 = cast this.customPresetNameCache;
                        if (customPresetNameCache2[0] == null) {
                            untranslated = null;
                        } else {
                            untranslated = Lang.t.untranslated(this.customPresetNameCache[0]);
                        }
                        if (untranslated != null) {
                            if (this.customPresetNameCache[0] == null) {
                                untranslated2 = null;
                            } else {
                                untranslated2 = Lang.t.untranslated(this.customPresetNameCache[0]);
                            }
                        } else {
                            untranslated2 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, untranslated2, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), bind4, 1).hasAlt = true;
                    case CustomPreset2:
                        bind5 = this.presetCustom.bind(2);
                        customPresetNameCache3 = cast this.customPresetNameCache;
                        if (customPresetNameCache3[1] == null) {
                            untranslated3 = null;
                        } else {
                            untranslated3 = Lang.t.untranslated(this.customPresetNameCache[1]);
                        }
                        if (untranslated3 != null) {
                            if (this.customPresetNameCache[1] == null) {
                                untranslated4 = null;
                            } else {
                                untranslated4 = Lang.t.untranslated(this.customPresetNameCache[1]);
                            }
                        } else {
                            untranslated4 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, untranslated4, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), bind5, 2).hasAlt = true;
                    case CustomPreset3:
                        bind6 = this.presetCustom.bind(3);
                        customPresetNameCache4 = cast this.customPresetNameCache;
                        if (customPresetNameCache4[2] == null) {
                            untranslated5 = null;
                        } else {
                            untranslated5 = Lang.t.untranslated(this.customPresetNameCache[2]);
                        }
                        if (untranslated5 != null) {
                            if (this.customPresetNameCache[2] == null) {
                                untranslated6 = null;
                            } else {
                                untranslated6 = Lang.t.untranslated(this.customPresetNameCache[2]);
                            }
                        } else {
                            untranslated6 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, untranslated6, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), bind6, 3).hasAlt = true;
                    case CustomPreset4:
                        bind7 = this.presetCustom.bind(4);
                        customPresetNameCache5 = cast this.customPresetNameCache;
                        if (customPresetNameCache5[3] == null) {
                            untranslated7 = null;
                        } else {
                            untranslated7 = Lang.t.untranslated(this.customPresetNameCache[3]);
                        }
                        if (untranslated7 != null) {
                            if (this.customPresetNameCache[3] == null) {
                                untranslated8 = null;
                            } else {
                                untranslated8 = Lang.t.untranslated(this.customPresetNameCache[3]);
                            }
                        } else {
                            untranslated8 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, untranslated8, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), bind7, 4).hasAlt = true;
                    case CustomPreset5:
                        bind8 = this.presetCustom.bind(5);
                        customPresetNameCache6 = cast this.customPresetNameCache;
                        if (customPresetNameCache6[4] == null) {
                            untranslated9 = null;
                        } else {
                            untranslated9 = Lang.t.untranslated(this.customPresetNameCache[4]);
                        }
                        if (untranslated9 != null) {
                            if (this.customPresetNameCache[4] == null) {
                                untranslated10 = null;
                            } else {
                                untranslated10 = Lang.t.untranslated(this.customPresetNameCache[4]);
                            }
                        } else {
                            untranslated10 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, untranslated10, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), bind8, 5).hasAlt = true;
                    case CustomPreset6:
                        bind9 = this.presetCustom.bind(6);
                        customPresetNameCache7 = cast this.customPresetNameCache;
                        if (customPresetNameCache7[5] == null) {
                            untranslated11 = null;
                        } else {
                            untranslated11 = Lang.t.untranslated(this.customPresetNameCache[5]);
                        }
                        if (untranslated11 != null) {
                            if (this.customPresetNameCache[5] == null) {
                                untranslated12 = null;
                            } else {
                                untranslated12 = Lang.t.untranslated(this.customPresetNameCache[5]);
                            }
                        } else {
                            untranslated12 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, untranslated12, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), bind9, 6).hasAlt = true;
                    case CustomPreset7:
                        bind10 = this.presetCustom.bind(7);
                        customPresetNameCache8 = cast this.customPresetNameCache;
                        if (customPresetNameCache8[6] == null) {
                            untranslated13 = null;
                        } else {
                            untranslated13 = Lang.t.untranslated(this.customPresetNameCache[6]);
                        }
                        if (untranslated13 != null) {
                            if (this.customPresetNameCache[6] == null) {
                                untranslated14 = null;
                            } else {
                                untranslated14 = Lang.t.untranslated(this.customPresetNameCache[6]);
                            }
                        } else {
                            untranslated14 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, untranslated14, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), bind10, 7).hasAlt = true;
                    case CustomPreset8:
                        bind11 = this.presetCustom.bind(8);
                        customPresetNameCache9 = cast this.customPresetNameCache;
                        if (customPresetNameCache9[7] == null) {
                            untranslated15 = null;
                        } else {
                            untranslated15 = Lang.t.untranslated(this.customPresetNameCache[7]);
                        }
                        if (untranslated15 != null) {
                            if (this.customPresetNameCache[7] == null) {
                                untranslated16 = null;
                            } else {
                                untranslated16 = Lang.t.untranslated(this.customPresetNameCache[7]);
                            }
                        } else {
                            untranslated16 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, untranslated16, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), bind11, 8).hasAlt = true;
                    case CustomPreset9:
                        bind12 = this.presetCustom.bind(9);
                        customPresetNameCache10 = cast this.customPresetNameCache;
                        if (customPresetNameCache10[8] == null) {
                            untranslated17 = null;
                        } else {
                            untranslated17 = Lang.t.untranslated(this.customPresetNameCache[8]);
                        }
                        if (untranslated17 != null) {
                            if (this.customPresetNameCache[8] == null) {
                                untranslated18 = null;
                            } else {
                                untranslated18 = Lang.t.untranslated(this.customPresetNameCache[8]);
                            }
                        } else {
                            untranslated18 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, untranslated18, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), bind12, 9).hasAlt = true;
                    case CustomPreset10:
                        bind13 = this.presetCustom.bind(10);
                        customPresetNameCache11 = cast this.customPresetNameCache;
                        if (customPresetNameCache11[9] == null) {
                            untranslated19 = null;
                        } else {
                            untranslated19 = Lang.t.untranslated(this.customPresetNameCache[9]);
                        }
                        if (untranslated19 != null) {
                            if (this.customPresetNameCache[9] == null) {
                                untranslated20 = null;
                            } else {
                                untranslated20 = Lang.t.untranslated(this.customPresetNameCache[9]);
                            }
                        } else {
                            untranslated20 = Lang.getCustomPresetName(i1);
                        }
                        this.createPresetRadioWidget(i1, untranslated20, GetText.inlineL113(Lang.t, "Vos paramètres, vos règles !", null), bind13, 10).hasAlt = true;
                }
            }
        } else {
            if (this.curPage == CGPage.CGItems) {
                this.createSimpleText(null, GetText.inlineL113(Lang.t, "Enlever trop d'objets peut entrainer des cas étranges tel que l'absence de coffres, ou des étals vides chez vos marchands préférés !", null), Text.COLORS.get("ST"));
                this.createSimpleText(Assets.gameElements.getTile("metaLock"), GetText.inlineL113(Lang.t, "= Désactivera l'obtention de Haut Fait", null), Text.COLORS.get("ST"));
                this.createSimpleText(null, GetText.inlineL113(Lang.t, "Équipement de départ", null));
                this.createBaseEquipmentWidget().disableAchievement();
                for (g in this.arItemGroups) {
                    if (g != 13) {
                        this.createItemWrapper(g);
                    }
                }
                if (this.user != null && this.cgData.canRandomizeSkin(this.user)) {
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Random Skin", null));
                    var get3: String;
                    get3 = Lang.t.get("Enable random skin", null);
                    var inlineL113_3: String;
                    inlineL113_3 = GetText.inlineL113(Lang.t, "Start every run with a randomly picked outfit.", null);
                    var cgDataRandomSkin: Bool;
                    cgDataRandomSkin = this.cgData.randomSkin;
                    var fn: ((Bool) -> Bool);
                    fn = function(b: Bool): Bool {
                        this.cgData.randomSkin = b;
                        return b;
                    };
                    var fn2: ((Bool) -> Void);
                    fn2 = fn;
                    this.createToggleWidget(get3, inlineL113_3, cgDataRandomSkin, fn2);
                    var get4: String;
                    get4 = Lang.t.get("Randomize skin on every level", null);
                    var inlineL113_4: String;
                    inlineL113_4 = GetText.inlineL113(Lang.t, "Start every level with a outfit picked randomly", null);
                    var cgDataRandomSkinEveryLevel: Bool;
                    cgDataRandomSkinEveryLevel = this.cgData.randomSkinEveryLevel;
                    var fn3: ((Bool) -> Bool);
                    fn3 = function(b: Bool): Bool {
                        this.cgData.randomSkinEveryLevel = b;
                        return b;
                    };
                    var fn4: ((Bool) -> Void);
                    fn4 = fn3;
                    this.createToggleWidget(get4, inlineL113_4, cgDataRandomSkinEveryLevel, fn4);
                    this.createItemsGroupWidget(13);
                }
                if (this.user != null && this.cgData.canRandomizeHead(this.user)) {
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "U35_CUSTOMGAME_RANDOM_HEAD_CATEGORY", null));
                    var get5: String;
                    get5 = Lang.t.get("U35_CUSTOMGAME_RANDOM_HEAD_RUN_NAME", null);
                    var inlineL113_5: String;
                    inlineL113_5 = GetText.inlineL113(Lang.t, "U35_CUSTOMGAME_RANDOM_HEAD_RUN_DESC", null);
                    var cgDataRandomHead: Bool;
                    cgDataRandomHead = this.cgData.randomHead;
                    var fn5: ((Bool) -> Bool);
                    fn5 = function(b: Bool): Bool {
                        this.cgData.randomHead = b;
                        return b;
                    };
                    var fn6: ((Bool) -> Void);
                    fn6 = fn5;
                    this.createToggleWidget(get5, inlineL113_5, cgDataRandomHead, fn6);
                    var get6: String;
                    get6 = Lang.t.get("U35_CUSTOMGAME_RANDOM_HEAD_LEVEL_NAME", null);
                    var inlineL113_6: String;
                    inlineL113_6 = GetText.inlineL113(Lang.t, "U35_CUSTOMGAME_RANDOM_HEAD_LEVEL_DESC", null);
                    var cgDataRandomHeadEveryLevel: Bool;
                    cgDataRandomHeadEveryLevel = this.cgData.randomHeadEveryLevel;
                    var fn7: ((Bool) -> Bool);
                    fn7 = function(b: Bool): Bool {
                        this.cgData.randomHeadEveryLevel = b;
                        return b;
                    };
                    var fn8: ((Bool) -> Void);
                    fn8 = fn7;
                    this.createToggleWidget(get6, inlineL113_6, cgDataRandomHeadEveryLevel, fn8);
                    this.createItemsGroupWidget(14);
                }
            } else {
                if (this.curPage == CGPage.CGDetails) {
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Si une option est décoché, le jeu se basera sur la progression de la sauvegarde en cours.", null), Text.COLORS.get("ST"));
                    this.createSimpleText(Assets.gameElements.getTile("metaLock"), GetText.inlineL113(Lang.t, "= Désactivera l'obtention de Haut Fait", null), Text.COLORS.get("ST"));
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Modifications Méta", null));
                    {                 var inlineL113_7: String;
                        inlineL113_7 = GetText.inlineL113(Lang.t, "Nombre de potions maximum", null);
                        var tiles: Array<h2d.Tile>;
                        tiles = [Assets.getItem("Flask1"), Assets.getItem("Flask2"), Assets.getItem("Flask3"), Assets.getItem("Flask4")];
                        var flag: Bool;
                        flag = this.cgData.numMaxPotions >= 0;
                        this.createCustomSlider(inlineL113_7, tiles, flag, this.cgData.numMaxPotions, this.user.itemMeta.getHealingsCount(), function(v: Int): Int {
                            this.cgData.numMaxPotions = v;
                            return v;
                        });
                        var inlineL113_8: String;
                        inlineL113_8 = GetText.inlineL113(Lang.t, "Niveau du Sauvetage de l'or", null);
                        var tiles2: Array<h2d.Tile>;
                        tiles2 = [Assets.getItem("Money1"), Assets.getItem("Money2"), Assets.getItem("Money3"), Assets.getItem("Money4"), Assets.getItem("Money5")];
                        var flag2: Bool;
                        flag2 = this.cgData.numSaveMoney >= 0;
                        this.createCustomSlider(inlineL113_8, tiles2, flag2, this.cgData.numSaveMoney, this.user.itemMeta.getMetaMoneyCount(), function(v: Int): Int {
                            this.cgData.numSaveMoney = v;
                            return v;
                        });
                        var inlineL113_9: String;
                        inlineL113_9 = GetText.inlineL113(Lang.t, "Niveau du Recyclage", null);
                        var tiles3: Array<h2d.Tile>;
                        tiles3 = [Assets.getItem("Recycling1"), Assets.getItem("Recycling2")];
                        var flag3: Bool;
                        flag3 = this.cgData.numRecycling >= 0;
                        this.createCustomSlider(inlineL113_9, tiles3, flag3, this.cgData.numRecycling, this.user.itemMeta.getRecycleCount(), function(v: Int): Int {
                            this.cgData.numRecycling = v;
                            return v;
                        });
                        var inlineL113_10: String;
                        inlineL113_10 = GetText.inlineL113(Lang.t, "Niveau de la Forge Avancée", null);
                        var tiles4: Array<h2d.Tile>;
                        tiles4 = [Assets.getItem("ForgeRefine1")];
                        var flag4: Bool;
                        flag4 = this.cgData.numForgeRefine >= 0;
                        this.createCustomSlider(inlineL113_10, tiles4, flag4, this.cgData.numForgeRefine, this.user.itemMeta.getForgeRefineProgress(), function(v: Int): Int {
                            this.cgData.numForgeRefine = v;
                            return v;
                        }); }
                    this.createVariousMetaWidget();
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Modifications diverses", null));
                    var cgw: Pkg_ui_CustomGame_CGWidget;
                    if (this.user.itemMeta.hasPermanentItem("LadderKey") && this.user.itemMeta.hasPermanentItem("TeleportKey") && this.user.itemMeta.hasPermanentItem("BreakableGroundKey") && this.user.itemMeta.hasPermanentItem("WallJumpKey")) {
                        var inlineL113_11: String;
                        inlineL113_11 = GetText.inlineL113(Lang.t, "Seed fixe", null);
                        var inlineL113_12: String;
                        inlineL113_12 = GetText.inlineL113(Lang.t, "La génération des niveaux ne sera plus aléatoire.\nLes salles de lore seront désactivés.", null);
                        this.createNumberWidget(inlineL113_11,inlineL113_12,this.cgData.fixedSeed,6,this.cgData.fixedSeed != -1,function(v: Int): Int {
                            this.cgData.fixedSeed = v;
                            return v;
                        });
                    } else {
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en obtenant les 4 Runes.", null), function(): Void {
                        });
                            var v02: Null<Float>;
                            var rpGuiKey = "op_paddingLeftMain";
                            v02 = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v02 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey;
                            }
                            var value2: Float;
                            value2 = cast(v02, Float) * 0.01;
                            var padding = value2 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                    }
                    {                 var inlineL113_13: String;
                        inlineL113_13 = GetText.inlineL113(Lang.t, "Timer par défaut", null);
                        var inlineL113_14: String;
                        inlineL113_14 = GetText.inlineL113(Lang.t, "Le timer s'arrêtera dans les salles spéciales et quand les interfaces sont ouvertes.", null);
                        var fn9: (Void -> Int);
                        fn9 = function(): Int {
                            this.cgData.timerPermanent = 0;
                            return 0;
                        };
                        var fn10: (Void -> Void);
                        fn10 = fn9;
                        this.createRadioWidget(inlineL113_13, inlineL113_14, fn10, this.cgData.timerPermanent == 0);
                        var inlineL113_15: String;
                        inlineL113_15 = GetText.inlineL113(Lang.t, "Timer semi-permanent", null);
                        var inlineL113_16: String;
                        inlineL113_16 = GetText.inlineL113(Lang.t, "Le timer ne s'arrêtera plus dans les salles spéciales.", null);
                        var fn11: (Void -> Int);
                        fn11 = function(): Int {
                            this.cgData.timerPermanent = 1;
                            return 1;
                        };
                        var fn12: (Void -> Void);
                        fn12 = fn11;
                        this.createRadioWidget(inlineL113_15, inlineL113_16, fn12, this.cgData.timerPermanent == 1);
                        var inlineL113_17: String;
                        inlineL113_17 = GetText.inlineL113(Lang.t, "Timer permanent", null);
                        var inlineL113_18: String;
                        inlineL113_18 = GetText.inlineL113(Lang.t, "Le timer ne s'arrêtera plus dans les salles spéciales et quand les interfaces seront ouvertes.", null);
                        var fn13: (Void -> Int);
                        fn13 = function(): Int {
                            this.cgData.timerPermanent = 2;
                            return 2;
                        };
                        var fn14: (Void -> Void);
                        fn14 = fn13;
                        this.createRadioWidget(inlineL113_17, inlineL113_18, fn14, this.cgData.timerPermanent == 2);
                        var inlineL113_19: String;
                        inlineL113_19 = GetText.inlineL113(Lang.t, "Nombre de Cellules de Boss activés", null);
                        var tiles5: Array<h2d.Tile>;
                        tiles5 = [Assets.getItem("BossRune1"), Assets.getItem("BossRune2"), Assets.getItem("BossRune3"), Assets.getItem("BossRune4"), Assets.getItem("BossRune5")];
                        var flag5: Bool;
                        flag5 = this.cgData.numBossCells >= 0;
                        this.createCustomSlider(inlineL113_19, tiles5, flag5, this.cgData.numBossCells, this.user.br_numGot(), function(v: Int): Int {
                            this.cgData.numBossCells = v;
                            return v;
                        });
                        var get7: String;
                        get7 = Lang.t.get("Nombre de malédiction d'un coffre maudit", null);
                        this.createNumberWidget(get7,null,this.cgData.cursedChestNumCurse!=1 ? this.cgData.cursedChestNumCurse : Std.int(cast 10),3,this.cgData.cursedChestNumCurse != -1,function(v: Int): Int {
                            this.cgData.cursedChestNumCurse = v;
                            return v;
                        }).disableAchievement();
                        var get8: String;
                        get8 = Lang.t.get("Nombre d'or au départ", null);
                        this.createSliderWidget(get8,null,this.cgData.startingMoney>=0,this.cgData.startingMoney,0,50000,1000,function(v: Int): Int {
                            this.cgData.startingMoney = v;
                            return v;
                        }).disableAchievement();
                        var get9: String;
                        get9 = Lang.t.get("Augmenter le Nombre de mutations maximum", null);
                        this.createSliderWidget(get9,null,this.cgData.mutationLimit>=0,this.cgData.mutationLimit,4,11,1,function(v: Int): Int {
                            this.cgData.mutationLimit = v;
                            return v;
                        }).disableAchievement();
                        var get10: String;
                        get10 = Lang.t.get("Toutes les armes et les compétences incolores", null);
                        var cgDataColorless: Bool;
                        var desc:String = null;                 cgDataColorless = this.cgData.colorless;
                        var fn15: ((Bool) -> Bool);
                        fn15 = function(b: Bool): Bool {
                            this.cgData.colorless = b;
                            return b;
                        };
                        var fn16: ((Bool) -> Void);
                        fn16 = fn15;
                        this.createToggleWidget(get10, desc, cgDataColorless, fn16).disableAchievement();
                        var get11: String;
                        get11 = Lang.t.get("U30_CUSTOM_MODE_LEGENDARY_OPTION", null);
                        var cgDataLegendary: Bool;
                        var desc:String = null;                 cgDataLegendary = this.cgData.legendary;
                        var fn17: ((Bool) -> Bool);
                        fn17 = function(b: Bool): Bool {
                            this.cgData.legendary = b;
                            return b;
                        };
                        var fn18: ((Bool) -> Void);
                        fn18 = fn17;
                        this.createToggleWidget(get11, desc, cgDataLegendary, fn18).disableAchievement();
                        var get12: String;
                        get12 = Lang.t.get("Autoriser le maniement de deux armes ou actifs de même type", null);
                        var cgDataAuthorizeDoublons: Bool;
                        var desc:String = null;                 cgDataAuthorizeDoublons = this.cgData.authorizeDoublons;
                        var fn19: ((Bool) -> Bool);
                        fn19 = function(b: Bool): Bool {
                            this.cgData.authorizeDoublons = b;
                            return b;
                        };
                        var fn20: ((Bool) -> Void);
                        fn20 = fn19;
                        this.createToggleWidget(get12, desc, cgDataAuthorizeDoublons, fn20).disableAchievement(); }
                    if (this.user.itemMeta.hasUnlockedItem("ShopCategories")) {
                        var get13: String;
                        get13 = Lang.t.get("Utiliser les anciennes catégories pour les magasins.", null);
                        var inlineL113_20: String;
                        inlineL113_20 = GetText.inlineL113(Lang.t, "Les magasins vous laisserons choisir le type d'objet à vendre plutôt que leur couleur.", null);
                        var cgDataOldShopCategories: Bool;
                        cgDataOldShopCategories = this.cgData.oldShopCategories;
                        var fn21: ((Bool) -> Bool);
                        fn21 = function(b: Bool): Bool {
                            this.cgData.oldShopCategories = b;
                            return b;
                        };
                        var fn22: ((Bool) -> Void);
                        fn22 = fn21;
                        this.createToggleWidget(get13, inlineL113_20, cgDataOldShopCategories, fn22);
                    } else {
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en terminant la recherche \"::researchName::\".", { _researchName: Lang.t.get((cast Data.item.byId.get("ShopCategories") : Rows.ItemRow2).name, null) }), function(): Void {
                        });
                            var v03: Null<Float>;
                            var rpGuiKey2 = "op_paddingLeftMain";
                            v03 = (cast Data.gui.byId.get(rpGuiKey2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v03 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey2;
                            }
                            var value3: Float;
                            value3 = cast(v03, Float) * 0.01;
                            var padding = value3 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                    }
                    { var from=1; var last=4; while(from<last) { var i=from++;
                            if (this.user.itemMeta.f_getUnlockedLootRatio(i) > 0.0) {
                                var langT3: GetText;
                                langT3 = Lang.t;
                                var inlineL113_21: String;
                                inlineL113_21 = GetText.inlineL113(langT3, "Pourcentage des objets trouvés de qualité ::q::", { _q: Lang.getRawItemUpgradeSuffix(i,false) });
                                var langT4: GetText;
                                langT4 = Lang.t;
                                var inlineL113_22: String;
                                inlineL113_22 = GetText.inlineL113(langT4, "Maximum basé sur votre sauvegarde actuelle", null);
                                var flag6: Bool;
                                flag6 = this.cgData.prctForge[i - 1] >= 0.0;
                                var value4: Float;
                                if (this.cgData.prctForge[i-1] >= 0.0) {
                                    value4 = this.cgData.prctForge[i - 1] * 100.0;
                                } else {
                                    value4 = this.user.itemMeta.f_getUnlockedLootRatio(i) * 100.0;
                                }
                                var value5: Int;
                                value5 = Std.int(value4);
                                var f_getUnlockedLootRatio: Float;
                                f_getUnlockedLootRatio = this.user.itemMeta.f_getUnlockedLootRatio(i);
                                var high = f_getUnlockedLootRatio * 100.0;
                                this.createSliderWidget(inlineL113_21,inlineL113_22,flag6,value5,0,Std.int(high),5,function(v:Int):Float {
                                    return this.cgData.prctForge[i-1] = (v == -1 ? v : v / 100.0);
                                });
                            }
                        }
                    } if (this.user.br_numGot() >= 1) {
                        var inlineL113_23: String;
                        inlineL113_23 = GetText.inlineL113(Lang.t, "Désactiver les Armes Légendaires", null);
                        var cgDataLegendariesDisabled: Bool;
                        var desc:String = null;                     cgDataLegendariesDisabled = this.cgData.legendariesDisabled;
                        var fn23: ((Bool) -> Bool);
                        fn23 = function(b: Bool): Bool {
                            this.cgData.legendariesDisabled = b;
                            return b;
                        };
                        var fn24: ((Bool) -> Void);
                        fn24 = fn23;
                        this.createToggleWidget(inlineL113_23, desc, cgDataLegendariesDisabled, fn24);
                        var inlineL113_24: String;
                        inlineL113_24 = GetText.inlineL113(Lang.t, "Désactiver la Forge Mineure", null);
                        var cgDataForgeUndergroundDisabled: Bool;
                        var desc:String = null;                     cgDataForgeUndergroundDisabled = this.cgData.forgeUndergroundDisabled;
                        var fn25: ((Bool) -> Bool);
                        fn25 = function(b: Bool): Bool {
                            this.cgData.forgeUndergroundDisabled = b;
                            return b;
                        };
                        var fn26: ((Bool) -> Void);
                        fn26 = fn25;
                        this.createToggleWidget(inlineL113_24, desc, cgDataForgeUndergroundDisabled, fn26);
                        var get14: String;
                        get14 = Lang.t.get("Fontaine de soin permanente", null);
                        var inlineL113_25: String;
                        inlineL113_25 = GetText.inlineL113(Lang.t, "La fontaine de soin sera toujours disponible dans les parties de difficulté \"::diff::\" et plus.", { _diff: Lang.getDifficultyName(1) });
                        var cgDataUnlockFountain: Bool;
                        cgDataUnlockFountain = this.cgData.unlockFountain;
                        var fn27: ((Bool) -> Bool);
                        fn27 = function(b: Bool): Bool {
                            this.cgData.unlockFountain = b;
                            return b;
                        };
                        var fn28: ((Bool) -> Void);
                        fn28 = fn27;
                        this.createToggleWidget(get14, inlineL113_25, cgDataUnlockFountain, fn28).disableAchievement();
                    } else {
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(0) }), function(): Void {
                        });
                            var v04: Null<Float>;
                            var rpGuiKey3 = "op_paddingLeftMain";
                            v04 = (cast Data.gui.byId.get(rpGuiKey3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v04 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey3;
                            }
                            var value6: Float;
                            value6 = cast(v04, Float) * 0.01;
                            var padding = value6 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(0) }), function(): Void {
                        });
                            var v05: Null<Float>;
                            var rpGuiKey4 = "op_paddingLeftMain";
                            v05 = (cast Data.gui.byId.get(rpGuiKey4) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v05 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey4;
                            }
                            var value7: Float;
                            value7 = cast(v05, Float) * 0.01;
                            var padding = value7 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(0) }), function(): Void {
                        });
                            var v06: Null<Float>;
                            var rpGuiKey5 = "op_paddingLeftMain";
                            v06 = (cast Data.gui.byId.get(rpGuiKey5) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v06 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey5;
                            }
                            var value8: Float;
                            value8 = cast(v06, Float) * 0.01;
                            var padding = value8 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                    }
                    if (this.user.br_numGot() >= 2) {
                        var inlineL113_26: String;
                        inlineL113_26 = GetText.inlineL113(Lang.t, "Curses left you at 1hp instead of killing you", null);
                        var inlineL113_27: String;
                        inlineL113_27 = GetText.inlineL113(Lang.t, "Curses won't kill you in a single hit", null);
                        var cgDataCurseHitOnePercent: Bool;
                        cgDataCurseHitOnePercent = this.cgData.curseHitOnePercent;
                        var fn29: ((Bool) -> Bool);
                        fn29 = function(b: Bool): Bool {
                            this.cgData.curseHitOnePercent = b;
                            return b;
                        };
                        var fn30: ((Bool) -> Void);
                        fn30 = fn29;
                        this.createToggleWidget(inlineL113_26, inlineL113_27, cgDataCurseHitOnePercent, fn30).disableAchievement();
                        var get15: String;
                        get15 = Lang.t.get("Munitions illimitées", null);
                        var cgDataUnlimitedAmmo: Bool;
                        var desc:String = null;                     cgDataUnlimitedAmmo = this.cgData.unlimitedAmmo;
                        var fn31: ((Bool) -> Bool);
                        fn31 = function(b: Bool): Bool {
                            this.cgData.unlimitedAmmo = b;
                            return b;
                        };
                        var fn32: ((Bool) -> Void);
                        fn32 = fn31;
                        this.createToggleWidget(get15, desc, cgDataUnlimitedAmmo, fn32).disableAchievement();
                        var inlineL113_28: String;
                        inlineL113_28 = GetText.inlineL113(Lang.t, "Désactiver les Équipements Payants", null);
                        var inlineL113_29: String;
                        inlineL113_29 = GetText.inlineL113(Lang.t, "Magasins, objets derrière portes dorées.", null);
                        var cgDataChargedObjectDisabled: Bool;
                        cgDataChargedObjectDisabled = this.cgData.chargedObjectDisabled;
                        var fn33: ((Bool) -> Bool);
                        fn33 = function(b: Bool): Bool {
                            this.cgData.chargedObjectDisabled = b;
                            return b;
                        };
                        var fn34: ((Bool) -> Void);
                        fn34 = fn33;
                        this.createToggleWidget(inlineL113_28, inlineL113_29, cgDataChargedObjectDisabled, fn34);
                        var inlineL113_30: String;
                        inlineL113_30 = GetText.inlineL113(Lang.t, "Désactiver les Équipements Gratuits", null);
                        var inlineL113_31: String;
                        inlineL113_31 = GetText.inlineL113(Lang.t, "Objets au sol, coffres normaux et maudits, salle de lore, et autels.", null);
                        var cgDataFreeObjectDisabled: Bool;
                        cgDataFreeObjectDisabled = this.cgData.freeObjectDisabled;
                        var fn35: ((Bool) -> Bool);
                        fn35 = function(b: Bool): Bool {
                            this.cgData.freeObjectDisabled = b;
                            return b;
                        };
                        var fn36: ((Bool) -> Void);
                        fn36 = fn35;
                        this.createToggleWidget(inlineL113_30, inlineL113_31, cgDataFreeObjectDisabled, fn36);
                    } else {
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(1) }), function(): Void {
                        });
                            var v07: Null<Float>;
                            var rpGuiKey6 = "op_paddingLeftMain";
                            v07 = (cast Data.gui.byId.get(rpGuiKey6) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v07 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey6;
                            }
                            var value9: Float;
                            value9 = cast(v07, Float) * 0.01;
                            var padding = value9 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(1) }), function(): Void {
                        });
                            var v08: Null<Float>;
                            var rpGuiKey7 = "op_paddingLeftMain";
                            v08 = (cast Data.gui.byId.get(rpGuiKey7) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v08 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey7;
                            }
                            var value10: Float;
                            value10 = cast(v08, Float) * 0.01;
                            var padding = value10 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(1) }), function(): Void {
                        });
                            var v09: Null<Float>;
                            var rpGuiKey8 = "op_paddingLeftMain";
                            v09 = (cast Data.gui.byId.get(rpGuiKey8) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v09 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey8;
                            }
                            var value11: Float;
                            value11 = cast(v09, Float) * 0.01;
                            var padding = value11 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(1) }), function(): Void {
                        });
                            var v010: Null<Float>;
                            var rpGuiKey9 = "op_paddingLeftMain";
                            v010 = (cast Data.gui.byId.get(rpGuiKey9) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v010 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey9;
                            }
                            var value12: Float;
                            value12 = cast(v010, Float) * 0.01;
                            var padding = value12 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                    }
                    if (this.user.br_numGot() >= 3) {
                        var inlineL113_32: String;
                        inlineL113_32 = GetText.inlineL113(Lang.t, "Désactiver les Modificateurs", null);
                        var cgDataAffixesDisabled: Bool;
                        var desc:String = null;                     cgDataAffixesDisabled = this.cgData.affixesDisabled;
                        var fn37: ((Bool) -> Bool);
                        fn37 = function(b: Bool): Bool {
                            this.cgData.affixesDisabled = b;
                            return b;
                        };
                        var fn38: ((Bool) -> Void);
                        fn38 = fn37;
                        this.createToggleWidget(inlineL113_32, desc, cgDataAffixesDisabled, fn38);
                        var inlineL113_33: String;
                        inlineL113_33 = GetText.inlineL113(Lang.t, "Désactiver Protection Anti-OneShot", null);
                        var cgDataOneShotProtectionDisabled: Bool;
                        var desc:String = null;                     cgDataOneShotProtectionDisabled = this.cgData.oneShotProtectionDisabled;
                        var fn39: ((Bool) -> Bool);
                        fn39 = function(b: Bool): Bool {
                            this.cgData.oneShotProtectionDisabled = b;
                            return b;
                        };
                        var fn40: ((Bool) -> Void);
                        fn40 = fn39;
                        this.createToggleWidget(inlineL113_33, desc, cgDataOneShotProtectionDisabled, fn40);
                        var inlineL113_34: String;
                        inlineL113_34 = GetText.inlineL113(Lang.t, "Désactiver Mutations", null);
                        var cgDataPerkDisabled: Bool;
                        var desc:String = null;                     cgDataPerkDisabled = this.cgData.perkDisabled;
                        var fn41: ((Bool) -> Bool);
                        fn41 = function(b: Bool): Bool {
                            this.cgData.perkDisabled = b;
                            return b;
                        };
                        var fn42: ((Bool) -> Void);
                        fn42 = fn41;
                        this.createToggleWidget(inlineL113_34, desc, cgDataPerkDisabled, fn42);
                    } else {
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(2) }), function(): Void {
                        });
                            var v011: Null<Float>;
                            var rpGuiKey10 = "op_paddingLeftMain";
                            v011 = (cast Data.gui.byId.get(rpGuiKey10) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v011 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey10;
                            }
                            var value13: Float;
                            value13 = cast(v011, Float) * 0.01;
                            var padding = value13 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(2) }), function(): Void {
                        });
                            var v012: Null<Float>;
                            var rpGuiKey11 = "op_paddingLeftMain";
                            v012 = (cast Data.gui.byId.get(rpGuiKey11) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v012 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey11;
                            }
                            var value14: Float;
                            value14 = cast(v012, Float) * 0.01;
                            var padding = value14 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(2) }), function(): Void {
                        });
                            var v013: Null<Float>;
                            var rpGuiKey12 = "op_paddingLeftMain";
                            v013 = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v013 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                            }
                            var value15: Float;
                            value15 = cast(v013, Float) * 0.01;
                            var padding = value15 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                    }
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Modificateurs de l'Infection", null));
                    var get16: String;
                    get16 = Lang.t.get("Enable malaise", null);
                    var inlineL113_35: String;
                    inlineL113_35 = GetText.inlineL113(Lang.t, "This impacts all difficulties except \"Hell\".", null);
                    var cgDataHasInfectionForEasyDifficulties: Bool;
                    cgDataHasInfectionForEasyDifficulties = this.cgData.hasInfectionForEasyDifficulties;
                    var fn43: ((Bool) -> Bool);
                    fn43 = function(b: Bool): Bool {
                        this.cgData.hasInfectionForEasyDifficulties = b;
                        return b;
                    };
                    var fn44: ((Bool) -> Void);
                    fn44 = fn43;
                    this.createToggleWidget(get16, inlineL113_35, cgDataHasInfectionForEasyDifficulties, fn44);
                    var get17: String;
                    get17 = Lang.t.get("Désactiver le malaise", null);
                    var inlineL113_36: String;
                    inlineL113_36 = GetText.inlineL113(Lang.t, "This only impacts \"Hell\" difficulty.", null);
                    var cgDataHasInfection: Bool;
                    cgDataHasInfection = !this.cgData.hasInfection;
                    var fn45: ((Bool) -> Bool);
                    fn45 = function(b: Bool): Bool {
                        var value = !b; this.cgData.hasInfection = value;
                        return value;
                    };
                    var fn46: ((Bool) -> Void);
                    fn46 = fn45;
                    this.createToggleWidget(get17, inlineL113_36, cgDataHasInfection, fn46).disableAchievement();
                    var get18: String;
                    get18 = Lang.t.get("La potion ne soigne plus l'infection", null);
                    var cgDataPotionHealInfectionDisabled: Bool;
                    var desc:String = null;                 cgDataPotionHealInfectionDisabled = this.cgData.potionHealInfectionDisabled;
                    var fn47: ((Bool) -> Bool);
                    fn47 = function(b: Bool): Bool {
                        this.cgData.potionHealInfectionDisabled = b;
                        return b;
                    };
                    var fn48: ((Bool) -> Void);
                    fn48 = fn47;
                    this.createToggleWidget(get18, desc, cgDataPotionHealInfectionDisabled, fn48).disableAchievement();
                    var get19: String;
                    get19 = Lang.t.get("Pourcentage de chances que la nourriture soit infecté", null);
                    var cgDataPrctOfInfectedFood: Float;
                    cgDataPrctOfInfectedFood = this.cgData.prctOfInfectedFood;
                    this.createSliderWidget(get19,null,this.cgData.prctOfInfectedFood>=0,Std.int(cgDataPrctOfInfectedFood)*100,0,100,5,function(v: Int): Float {
                        return this.cgData.prctOfInfectedFood = (v == -1 ? v : v / 100.0);
                    }).disableAchievement();
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Modificateurs de Gameplay", null));
                    var allGP: Array<String>;
                    allGP = Type.getEnumConstructs(GameplayMod);
                    for (gp in allGP) {
                        var e:GameplayMod=Type.createEnum(GameplayMod,gp,null);
                        var gpCanBeUsedInCustom: Bool;
                        gpCanBeUsedInCustom = CustomGameData.gpCanBeUsedInCustom(e);
                        if (!gpCanBeUsedInCustom) {
                            continue;
                        }
                        var gPModeDesc: String;
                        gPModeDesc = Lang.getGPModeDesc(e);
                        this.createToggleWidget(gPModeDesc,null,this.cgData.gpIsEnabled(e),function(b:Bool):Void { if(b) this.cgData.enableGP(e); else this.cgData.disableGP(e); }).disableAchievement();
                    }
                } else {
                    if (this.curPage == CGPage.CGBindings) {
                        this.createSimpleText(null, GetText.inlineL113(Lang.t, "Alternate binding profile can only be used in Custom Mode, if the corresponding option is active. It enables binding multiple actions on the same button. || Alt binding desc", null), Text.COLORS.get("ST"));
                        this.createSimpleText(Assets.gameElements.getTile("metaLock"), GetText.inlineL113(Lang.t, "= Désactivera l'obtention de Haut Fait", null), Text.COLORS.get("ST"));
                        var get20: String;
                        get20 = Lang.t.get("Use alternate binding profile || Alt binding custom", null);
                        var cgDataUseCustomBindings: Bool;
                        var desc:String = null;                     cgDataUseCustomBindings = this.cgData.useCustomBindings;
                        var fn49: ((Bool) -> Bool);
                        fn49 = function(b: Bool): Bool {
                            this.cgData.useCustomBindings = b;
                            return b;
                        };
                        var fn50: ((Bool) -> Void);
                        fn50 = fn49;
                        this.createToggleWidget(get20, desc, cgDataUseCustomBindings, fn50).disableAchievement();
                        var get21: String;
                        get21 = Lang.t.get("Manette", null);
                        var desc:String = null;                     var options: (Void -> Void) = ((() -> new Options(null, OptionsSection.S_Gamepad, true)) == null ? null : () -> new Options(null, OptionsSection.S_Gamepad, true));
                        this.createButtonWidget(get21, desc, options);
                        var inlineL113_37: String;
                        inlineL113_37 = GetText.inlineL113(Lang.t, "Clavier - Souris", null);
                        var desc:String = null;                     var options2: (Void -> Void) = ((() -> new Options(null, OptionsSection.S_Keyboard, true)) == null ? null : () -> new Options(null, OptionsSection.S_Keyboard, true));
                        this.createButtonWidget(inlineL113_37, desc, options2);
                    }
                }
            }
        }
        this.setAchievWarning();
        super.createControlLabel([
        cast { acts: [11, 13], label: (this.waitingForSeed ? Lang.t.get("Choisir", null) : Lang.t.get("Modifier", null)),
            cond: function(): Bool {
                if (!this.waitingForSeed) {
                    if (this.widgets[this.curWidgetId] != null) {
                        if (this.widgets[this.curWidgetId].isSlider) {
                            return this.widgets[this.curWidgetId].isEnable;
                        }
                    }
                }
                return false;
            }
        },
        cast { acts: [10, 12], label: Lang.t.get("Modifier", null), cond: () -> this.waitingForSeed },
        cast { acts: [22], label: (this.curPage==CGPage.CGPresets ? Lang.t.get("Alternate binding profile || Alt binding label", null) : this.curPage==CGPage.CGItems ? Lang.t.get("Présélection", null) : this.curPage==CGPage.CGDetails ? Lang.t.get("Équipement", null) : Lang.t.get("Options avancées", null)),
            cond: () -> !this.waitingForSeed && this.curPage != CGPage.CGMain
        },
        cast { acts: [23], label: (this.curPage==CGPage.CGPresets ? Lang.t.get("Équipement", null) : this.curPage==CGPage.CGItems ? Lang.t.get("Options avancées", null) : this.curPage==CGPage.CGDetails ? Lang.t.get("Alternate binding profile || Alt binding label 2", null) : Lang.t.get("Présélection", null)),
            cond: () -> !this.waitingForSeed && this.curPage != CGPage.CGMain
        },
        cast { acts: [14], label: Lang.t.get("Activer", null), cond: () -> !this.waitingForSeed && this.curPage != CGPage.CGMain },
        cast { acts: [14], label: Lang.t.get("Valider", null), cond: () -> this.curPage == CGPage.CGMain },
        cast { acts: [20], label: (this.curPage == CGPage.CGPresets ? Lang.t.get("Enregistrer", null) : Lang.t.get("Modifier", null)),
            cond: function(): Bool {
                if (!this.waitingForSeed) {
                    if (this.widgets[this.curWidgetId] != null) {
                        if (this.widgets[this.curWidgetId].isEnable) {
                            return this.widgets[this.curWidgetId].hasAlt;
                        }
                    }
                }
                return false;
            }
        },
        cast { acts: [21], label: Lang.t.get("Renommer", null), cond: function(): Bool {
                if (this.curPage == CGPage.CGPresets && !this.waitingForSeed) {
                    if (this.widgets[this.curWidgetId] != null) {
                        if (this.widgets[this.curWidgetId].isEnable) {
                            return this.widgets[this.curWidgetId].hasAlt;
                        }
                    }
                }
                return false;
            } },
        cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) },
        ]);
    }

    public function cacheCustomPresetName(slot: Int): Void {
        var cgd: CustomGameData = CustomGameData.load(slot);
        var customPresetNameCache: Array<String> = cast this.customPresetNameCache;
        customPresetNameCache[slot - 1] = cgd == null ? null : cgd.customName;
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
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        this.widgets.push(cgw);
        if (pr_ != null) {
            var zzSmooth: Null<Bool> = null;
            var bmp: HSprite = new HSprite(Assets.ui, (this.cgData.getPreset() == pr_ ? "radioButtonOn" : "radioButtonOff"), 0, null);
            if (cgw != null) {
                cgw.addChild(bmp);
            }
            var bmpPivot: SpritePivot = bmp.pivot;
            bmpPivot.centerFactorX = 0.0;
            bmpPivot.centerFactorY = 0.0;
            bmpPivot.usingFactor = true;
            bmpPivot.isUndefined = false;
            if (zzSmooth != null) {
                bmp.smooth = zzSmooth;
            }
            var pixelScale: Float = this.get_pixelScale();
            bmp.scaleX = pixelScale;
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
        text.maxWidthWanted = Std.int((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.6);
        text.onResize();
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        subText.maxWidthWanted = Std.int(customStageWidth * 0.6);
        subText.onResize();
        cgw.onValidate = () -> {
        onValidate();
        this.cgData.setPreset(pr_);
        this.redraw();
        this.flash();
        return;
    };
        if (slotCustom != null) {
            cgw.onUpdate = function(): Void {
                    var controller2: tool.Controller.ControllerAccess = this.controller;
                    var isPressed: Bool;
                    var rtInputAction146: Int = 20;
                    if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                        var parent2: tool.Controller = controller2.parent;
                        if (!parent2.padIsPressed(parent2.get_bindings().padA[rtInputAction146]) && !parent2.padIsPressed(parent2.get_bindings().padB[rtInputAction146]) && !parent2.padIsPressed(parent2.get_bindings().padC[rtInputAction146])) {
                            var primary: Int = parent2.get_bindings().primary[rtInputAction146];
                            var isPressed2: Bool = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0 ? false : hxd.Key.isPressed(primary));
                            var isPressed3: Bool;
                            if (!isPressed2) {
                                var customStageWidth: Int = parent2.get_bindings().secondary[rtInputAction146];
                                if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || customStageWidth < 0) {
                                    isPressed3 = false;
                                } else {
                                    isPressed3 = hxd.Key.isPressed(customStageWidth);
                                }
                            } else {
                                isPressed3 = true;
                            }
                            if (!isPressed3) {
                                var third: Int = parent2.get_bindings().third[rtInputAction146];
                                isPressed = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isPressed(third));
                            } else {
                                isPressed = true;
                            }
                        } else {
                            isPressed = true;
                        }
                    } else {
                        isPressed = false;
                    }
                    if (isPressed) {
                        this.customPresetNameCache[(cast(slotCustom, Int) : Int) - 1] = this.cgData.customName;
                        this.cgData.save(slotCustom);
                        this.cgData.setPreset(pr_);
                        this.redraw();
                        this.flash();
                    } else {
                        var controller3: tool.Controller.ControllerAccess = this.controller;
                        var isPressed4: Bool;
                        var rtInputAction2640: Int = 21;
                        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                            var parent3: tool.Controller = controller3.parent;
                            if (!parent3.padIsPressed(parent3.get_bindings().padA[rtInputAction2640]) && !parent3.padIsPressed(parent3.get_bindings().padB[rtInputAction2640]) && !parent3.padIsPressed(parent3.get_bindings().padC[rtInputAction2640])) {
                                var primary2: Int = parent3.get_bindings().primary[rtInputAction2640];
                                var isPressed5: Bool = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0 ? false : hxd.Key.isPressed(primary2));
                                var isPressed6: Bool;
                                if (!isPressed5) {
                                    var secondary: Int = parent3.get_bindings().secondary[rtInputAction2640];
                                    if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                                        isPressed6 = false;
                                    } else {
                                        isPressed6 = hxd.Key.isPressed(secondary);
                                    }
                                } else {
                                    isPressed6 = true;
                                }
                                if (!isPressed6) {
                                    var third2: Int = parent3.get_bindings().third[rtInputAction2640];
                                    isPressed4 = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0 ? false : hxd.Key.isPressed(third2));
                                } else {
                                    isPressed4 = true;
                                }
                            } else {
                                isPressed4 = true;
                            }
                        } else {
                            isPressed4 = false;
                        }
                        if (isPressed4) {
                            var inlineL113: String;
                            inlineL113 = GetText.inlineL113(Lang.t, "Quel nom pour cette présélection personnalisée ?", null);
                            var inlineL113_2: String;
                            inlineL113_2 = GetText.inlineL113(Lang.t, "Laissez le champ vide pour réinitialiser le nom.", null);
                            var ti: TextInput;
                            ti = new TextInput(this, inlineL113, inlineL113_2, this.cgData.customName, function(slotCustom_: String) {
                    this.cgData.customName = slotCustom_;
                    this.customPresetNameCache[(cast(slotCustom, Int) : Int) - 1] = slotCustom_;
                    this.cgData.save(slotCustom);
                }, null, null, null);
                        }
                    }
            };
        }
        if (pr_ != null && this.cgData.getPreset() == pr_) {
            this.curWidgetId = this.widgets.indexOf(cgw, null);
        }
        return cgw;
    }

    public function createSimpleText(bTile: h2d.Tile, str: String, textColor: Int = -1): Text {
        var flow: h2d.Flow = new h2d.Flow(this.mainFlow);
        flow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
        flow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var v02: Null<Float> = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
        }
        var value: Float = cast(v02, Float) * 0.01;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var customStageWidth2: Float = customStageWidth;
        var paddingLeft: Int = Std.int(value * customStageWidth2);
        this.mainFlow.getProperties(flow).paddingLeft = paddingLeft;
        if (bTile != null) {
            var bmp: h2d.Bitmap = new h2d.Bitmap(bTile, flow);
            var pixelScale: Float = this.get_pixelScale();
            bmp.scaleX = pixelScale;
            bmp.scaleY = pixelScale;
        }
        var text: Text = new Text(flow, true, null);
        var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        text.maxWidthWanted = Std.int(customStageWidth3 * 0.75);
        text.onResize();
        if (textColor != -1) {
            text.set_textColor(textColor);
        }
        text.set_text(str);
        return text;
    }

    public function createButtonWidget(str: String, subStr: String, onVal: (Void -> Void)): Pkg_ui_CustomGame_CGWidget {
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        var v02: Null<Float> = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
        }
        var value: Float = cast(v02, Float) * 0.01;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        cgw.set_paddingLeft(Std.int(value * customStageWidth));
        var subFlow: h2d.Flow = new h2d.Flow(cgw);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        subFlow.set_paddingLeft(Std.int(this.get_pixelScale() * 24.0));
        var text: Text = Assets.makeText(str, null, true, subFlow);
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        text.maxWidthWanted = Std.int(customStageWidth2 * 0.75);
        text.onResize();
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), false, subFlow);
            var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            st.maxWidthWanted = Std.int(customStageWidth3 * 0.75);
            st.onResize();
        }
        cgw.onValidate = onVal;
        this.widgets.push(cgw);
        return cgw;
    }

    public function createCustomSlider(str: String, tiles: Array<h2d.Tile>, isEnable: Bool, value: Int, userMetaValue: Int, onUpdateValue: ((Int) -> Void)): Pkg_ui_CustomGame_CGWidget {
        value = (value == -1 && userMetaValue != -1 ? userMetaValue : value);
        tiles.unshift(Assets.gameElements.getTile("forbidden"));
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, isEnable, this.mainFlow);
        cgw.isSlider = true;
        cgw.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        cgw.set_minHeight(Std.int(this.get_pixelScale() * 24.0));
        this.widgets.push(cgw);
        var zzSmooth4: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.ui, (isEnable ? "checkOn" : "checkOff"), 0);
        if (cgw != null) {
            cgw.addChild(hSprite);
        }
        var pivot4: SpritePivot = hSprite.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth4 != null) {
            hSprite.smooth = zzSmooth4;
        }
        var bmp: HSprite = hSprite;
        var pixelScale: Float = this.get_pixelScale();
        bmp.scaleX = pixelScale;
        bmp.scaleY = pixelScale;
        var text: Text = Assets.makeText(str, null, true, cgw);
        var minWidth: Int = Std.int(this.get_pixelScale() * 200.0);
        cgw.getProperties(text).minWidth = minWidth;
        cgw.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        var iconFlow: h2d.Flow = new h2d.Flow(cgw);
        iconFlow.set_verticalAlign(h2d.Flow.FlowAlign.Top);
        iconFlow.set_minWidth(Std.int(this.get_pixelScale() * 24.0) * 6);
        cgw.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth5: Null<Bool> = null;
        var zzParent1: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite2);
        }
        var pivot5: SpritePivot = hSprite2.pivot;
        pivot5.centerFactorX = cast(centerFactorX, Float);
        pivot5.centerFactorY = cast(centerFactorY, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (zzSmooth5 != null) {
            hSprite2.smooth = zzSmooth5;
        }
        var leftArrow: HSprite = hSprite2;
        var pixelScale2: Float = this.get_pixelScale();
        leftArrow.scaleX = pixelScale2;
        leftArrow.scaleY = pixelScale2;
        iconFlow.addChild(leftArrow);
        iconFlow.getProperties(leftArrow).set_isAbsolute(true);
        leftArrow.set_visible(false);
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        var zzSmooth6: Null<Bool> = null;
        var zzParent2: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (zzParent2 != null) {
            zzParent2.addChild(hSprite3);
        }
        var pivot6: SpritePivot = hSprite3.pivot;
        pivot6.centerFactorX = cast(centerFactorX2, Float);
        pivot6.centerFactorY = cast(centerFactorY2, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (zzSmooth6 != null) {
            hSprite3.smooth = zzSmooth6;
        }
        var rightArrow: HSprite = hSprite3;
        rightArrow.rotation = Math.PI;
        var pixelScale3: Float = this.get_pixelScale();
        rightArrow.scaleX = pixelScale3;
        rightArrow.scaleY = pixelScale3;
        iconFlow.addChild(rightArrow);
        iconFlow.getProperties(rightArrow).set_isAbsolute(true);
        rightArrow.set_visible(false);
        var curNum: Int = value;
        var nums: Array<h2d.Bitmap> = ([] : Array<h2d.Bitmap>);
        iconFlow.set_visible(isEnable);
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        for (i in 0...tiles.length) {
            var bitmap: h2d.Bitmap = new h2d.Bitmap(tiles[i], iconFlow);
            var pixelScale4: Float = this.get_pixelScale();
            bitmap.scaleX = pixelScale4;
            bitmap.scaleY = pixelScale4;
            nums.push(bitmap);
            var inter: h2d.Interactive = new h2d.Interactive(bitmap.tile.width, bitmap.tile.height, bitmap, null);
            inter.onClick = function(rtLiftedArg: hxd.Event): Void {
                var controller2: tool.Controller.ControllerAccess = this.controller;
                if (controller2.parent.exclusiveId != controller2.id) {
                    return;
                }
                var indexOf2: Int = nums.indexOf(bitmap, null);
                if (userMetaValue >= indexOf2 && !this.waitingForSeed) {
                    var indexOf3: Int = nums.indexOf(bitmap, null);
                    curNum = indexOf3;
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    for (i in 0...nums.length) {
                        if (i == 0) {
                            nums[i].alpha = (curNum == 0 ? 1.0 : 0.25);
                        } else {
                            nums[i].alpha = (curNum >= i ? 1.0 : 0.25);
                        }
                    }
                    onUpdateValue(curNum);
                    var indexOf4: Int = this.widgets.indexOf(cgw, null);
                    this.select(indexOf4);
                    return;
                }
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            };
            if (i == 0) {
                iconFlow.addSpacing(Std.int(this.get_pixelScale() * 10.0));
            }
        }
        iconFlow.reflow();
        var statusIconPivot: SpritePivot;
        for (i in 0...nums.length) {
            if (i == 0) {
                nums[i].alpha = (curNum == 0 ? 1.0 : 0.15);
            } else {
                nums[i].alpha = i <= curNum ? 1.0 : 0.25;
            }
            if (userMetaValue < i && i > 0) {
                var zzSmooth7: Null<Bool> = null;
                var statusIcon: HSprite = new HSprite(Assets.ui, "locked", 0);
                if (iconFlow != null) {
                    iconFlow.addChild(statusIcon);
                }
                statusIconPivot = statusIcon.pivot;
                statusIconPivot.centerFactorX = 0.0;
                statusIconPivot.centerFactorY = 0.0;
                statusIconPivot.usingFactor = true;
                statusIconPivot.isUndefined = false;
                if (zzSmooth7 != null) {
                    statusIcon.smooth = zzSmooth7;
                }
                var pixelScale5: Float = this.get_pixelScale();
                statusIcon.scaleX = pixelScale5;
                statusIcon.scaleY = pixelScale5;
                iconFlow.getProperties(statusIcon).set_isAbsolute(true);
                var x2: Float = nums[i].x;
                var y2: Float = nums[i].y;
                statusIcon.x = x2;
                statusIcon.y = y2;
            }
        }
        cgw.onToggleEnable = () -> {
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var libGroup: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var libGroup2: LibGroup;
        var sprite: HSprite;
        var frameData3: FrameData;
        var lastPage: Int;
        var frameData: FrameData;
        {
            var rpLib: libs.heaps.slib.AnimManager.SpriteLib = null;
            var groupName: String = (cgw.isEnable ? "checkOn" : "checkOff");
            var rpFrame = 0;
            if (rpLib != null) {
                if (rpLib.pages == null || rpLib.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName == null) {
                    bmp.groupName = null;
                    bmp.group = null;
                    bmp.frameData = null;
                }
                if (bmp.allocated && bmp.lib != null) {
                    bmp.lib.removeChild(bmp);
                }
                bmp.lib = rpLib;
                if (bmp.allocated) {
                    bmp.lib.addChild(bmp);
                }
                if (bmp.pivot.isUndefined) {
                    var rpDefY = bmp.lib.defaultCenterY;
                    var pivot2: libs.heaps.slib.SpritePivot;
                    pivot2 = bmp.pivot;
                    pivot2.centerFactorX = bmp.lib.defaultCenterX;
                    pivot2.centerFactorY = rpDefY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (groupName != null && groupName != bmp.groupName) {
                bmp.groupName = groupName;
            }
            if (!bmp.destroyed && bmp.lib != null && bmp.groupName != null) {
                var lib3: libs.heaps.slib.AnimManager.SpriteLib = bmp.lib;
                var groupName2: String = bmp.groupName;
                var currentGroup: libs.heaps.slib.SpriteLib.LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                bmp.group = currentGroup;
                var lib2: libs.heaps.slib.AnimManager.SpriteLib = bmp.lib;
                var groupName3: String = bmp.groupName;
                var currentGroup2: libs.heaps.slib.SpriteLib.LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                bmp.frameData = (currentGroup2 == null ? null : currentGroup2.frames[rpFrame]);
                if (bmp.frameData == null) {
                    throw 'Unknown frame: ${bmp.groupName}($rpFrame)';
                }
                if (bmp.rawTile == null) {
                    bmp.rawTile = bmp.lib.pages[bmp.frameData.page].clone();
                } else {
                    bmp.rawTile.setTexture(bmp.lib.pages[bmp.frameData.page].innerTex);
                }
                if (bmp.lastPage != bmp.frameData.page && bmp.onPageChange != null) {
                    bmp.onPageChange();
                }
                bmp.lastPage = bmp.frameData.page;
                bmp.setFrame(rpFrame);
            } else {
                bmp.setEmptyTexture();
            }
        }
        iconFlow.set_visible(cgw.isEnable);
        var visible: Bool = rightArrow.set_visible(cgw.isEnable);
        leftArrow.set_visible(visible);
        if (!cgw.isEnable) {
            onUpdateValue(-1);
        } else {
            onUpdateValue(curNum);
        }
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        this.updatePreset();
        return;
    };
        cgw.onUpdate = () -> {
        var statusIconPivot: Bool;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var isPressedDir: Bool = controller2.isPressedDir(11);
        if (isPressedDir) {
            if (!cgw.isEnable) {
                cgw.set_isEnable(true);
            } else {
                var curNum2: Int = curNum;
                if (curNum2 > 0) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                    curNum--;
                } else {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                }
            }
            onUpdateValue(curNum);
            var indexOf2: Int = this.widgets.indexOf(cgw, null);
            this.select(indexOf2);
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        var isPressedDir2: Bool = controller3.isPressedDir(13);
        if (isPressedDir2) {
            if (!cgw.isEnable) {
                cgw.set_isEnable(true);
            } else {
                var curNum3: Int = curNum;
                if (curNum3 < userMetaValue) {
                    var curNum4: Int = curNum;
                    if (nums.length - 1 >= curNum4) {
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                        curNum++;
                    } else {
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    }
                } else {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                }
            }
            onUpdateValue(curNum);
            var indexOf3: Int = this.widgets.indexOf(cgw, null);
            this.select(indexOf3);
        }
        for (i in 0...nums.length) {
            if (i == 0) {
                nums[i].alpha = (curNum == 0 ? 1.0 : 0.15);
            } else {
                nums[i].alpha = (curNum >= i ? 1.0 : 0.25);
            }
        }
        var n: Int = Std.int(this.get_pixelScale() * 18.0);
        var value2: Float = Math.cos(this.ftime / 10.0);
        var x: Float = -n + value2 * 3.0;
        var y: Int = iconFlow.get_outerHeight() >> 1;
        leftArrow.x = x;
        leftArrow.y = y;
        var n2: Int = tiles.length * Std.int(this.get_pixelScale() * 24.0);
        var n3: Int = Std.int(this.get_pixelScale() * 24.0);
        var value3: Float = Math.cos(this.ftime / 10.0);
        var x3: Float = n2 + n3 - value3 * 3.0;
        var y3: Int = iconFlow.get_outerHeight() >> 1;
        rightArrow.x = x3;
        rightArrow.y = y3;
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
        cgw.getGlobalY = function(rtLiftedArg: h2d.Object): Float {
            return rtLiftedArg.globalToLocal(cgw.localToGlobal(null)).y + bmp.y;
        };
        return cgw;
    }

    public function createToggleWidget(str: String, subStr: String, isEnable: Bool, onUpdateValue: ((Bool) -> Void)): Pkg_ui_CustomGame_CGWidget {
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, isEnable, this.mainFlow);
        var zzSmooth: Null<Bool> = null;
        var bmp: HSprite = new HSprite(Assets.ui, (isEnable ? "checkOn" : "checkOff"), 0, null);
        if (cgw != null) {
            cgw.addChild(bmp);
        }
        var bmpPivot: SpritePivot = bmp.pivot;
        bmpPivot.centerFactorX = 0.0;
        bmpPivot.centerFactorY = 0.0;
        bmpPivot.usingFactor = true;
        bmpPivot.isUndefined = false;
        if (zzSmooth != null) {
            bmp.smooth = zzSmooth;
        }
        {
            var pixelScale: Float = this.get_pixelScale();
            bmp.scaleX = pixelScale;
            bmp.scaleY = pixelScale;
        }
        var subFlow: h2d.Flow = new h2d.Flow(cgw);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var text: Text = Assets.makeText(str, null, true, subFlow);
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        text.maxWidthWanted = Std.int((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.75);
        text.onResize();
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), false, subFlow);
            var maxWidth: Float = Std.int((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.75);
            st.maxWidthWanted = maxWidth;
            st.onResize();
        }
        cgw.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        cgw.onToggleEnable = () -> {
        {
            var l: SpriteLib = null;
            var g: String = cgw.isEnable ? "checkOn" : "checkOff";
            var frame = 0;
            if (l != null) {
                if (l.pages == null || l.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (g == null) {
                    bmp.groupName = null;
                    bmp.group = null;
                    bmp.frameData = null;
                }
                if (bmp.allocated && bmp.lib != null) {
                    bmp.lib.removeChild(bmp);
                }
                bmp.lib = l;
                if (bmp.allocated) {
                    bmp.lib.addChild(bmp);
                }
                if (bmp.pivot.isUndefined) {
                    var centerY = bmp.lib.defaultCenterY;
                    var pivot: SpritePivot;
                    pivot = bmp.pivot;
                    pivot.centerFactorX = bmp.lib.defaultCenterX;
                    pivot.centerFactorY = centerY;
                    pivot.usingFactor = true;
                    pivot.isUndefined = false;
                }
            }
            if (g != null && g != bmp.groupName) {
                bmp.groupName = g;
            }
            if (!bmp.destroyed && bmp.lib != null && bmp.groupName != null) {
                if (false && bmp._animManager != null) {
                    bmp.get_anim().stopWithoutStateAnims(null, null);
                }
                var lib3: SpriteLib = bmp.lib;
                var groupName2: String = bmp.groupName;
                var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                bmp.group = currentGroup;
                var lib2: SpriteLib = bmp.lib;
                var groupName3: String = bmp.groupName;
                var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                bmp.frameData = (currentGroup2 == null ? null : currentGroup2.frames[frame]);
                if (bmp.frameData == null) {
                    throw 'Unknown frame: ${bmp.groupName}($frame)';
                }
                if (bmp.rawTile == null) {
                    bmp.rawTile = bmp.lib.pages[bmp.frameData.page].clone();
                } else {
                    bmp.rawTile.setTexture(bmp.lib.pages[bmp.frameData.page].innerTex);
                }
                if (bmp.lastPage != bmp.frameData.page && bmp.onPageChange != null) {
                    bmp.onPageChange();
                }
                bmp.lastPage = bmp.frameData.page;
                bmp.setFrame(frame);
            } else {
                bmp.setEmptyTexture();
            }
        }
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        onUpdateValue(cgw.isEnable);
        this.updatePreset();
        return;
    };
        cgw.onValidate = ((() -> cgw.set_isEnable(!cgw.isEnable)) : Void -> Bool);
        this.widgets.push(cgw);
        return cgw;
    }

    public function createRadioWidget(str: String, subStr: String, onValidate: (Void -> Void), isEnable: Bool): Pkg_ui_CustomGame_CGWidget {
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        this.widgets.push(cgw);
        var zzSmooth: Null<Bool> = null;
        var bmp: HSprite = new HSprite(Assets.ui, (isEnable ? "radioButtonOn" : "radioButtonOff"), 0);
        if (cgw != null) {
            cgw.addChild(bmp);
        }
        var bmpPivot: SpritePivot = bmp.pivot;
        bmpPivot.centerFactorX = 0.0;
        bmpPivot.centerFactorY = 0.0;
        bmpPivot.usingFactor = true;
        bmpPivot.isUndefined = false;
        if (zzSmooth != null) {
            bmp.smooth = zzSmooth;
        }
        var pixelScale: Float = this.get_pixelScale();
        bmp.scaleX = pixelScale;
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
        var v: Int = value;
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, isEnable, this.mainFlow);
        var zzSmooth10: Null<Bool> = null;
        var bmp: HSprite = new HSprite(Assets.ui, (isEnable ? "checkOn" : "checkOff"), 0, null);
        if (cgw != null) {
            cgw.addChild(bmp);
        }
        var bmpPivot: SpritePivot = bmp.pivot;
        bmpPivot.centerFactorX = 0.0;
        bmpPivot.centerFactorY = 0.0;
        bmpPivot.usingFactor = true;
        bmpPivot.isUndefined = false;
        if (zzSmooth10 != null) {
            bmp.smooth = zzSmooth10;
        }
        var pixelScale: Float = this.get_pixelScale();
        bmp.scaleX = pixelScale;
        bmp.scaleY = pixelScale;
        var subFlow: h2d.Flow = new h2d.Flow(cgw);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var text: Text = Assets.makeText(str, null, true, subFlow);
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value2: Float = customStageWidth * 0.4;
        var value3: Int = Std.int(value2);
        subFlow.getProperties(text).minWidth = value3;
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), false, subFlow);
            { var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value4: Float = customStageWidth2 * 0.4;
            var value5: Int = Std.int(value4);
            subFlow.getProperties(st).minWidth = value5; }
            var customStageWidth3: Int = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            if (customStageWidth3 > 0) {
                customStageWidth3 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                customStageWidth3 = hxd.Window.getInstance().get_width();
            }
            var rpMaxSt: Float = Std.int(customStageWidth3 * 0.75);
            st.maxWidthWanted = rpMaxSt;
            st.onResize();
        }
        cgw.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        var box: UIBox = UIBox.drawBoxMain(50.0 * this.get_pixelScale(), 10.0 * this.get_pixelScale(), 0, 0, 856613, null);
        cgw.addChild(box);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth11: Null<Bool> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
            var slider: HSprite = new HSprite(Assets.ui, "sliderButtonOff", n, null);
        if (cgw != null) {
            cgw.addChild(slider);
        }
        var sliderPivot: SpritePivot = slider.pivot;
        sliderPivot.centerFactorX = cast(centerFactorX, Float);
        sliderPivot.centerFactorY = cast(centerFactorY, Float);
        sliderPivot.usingFactor = true;
        sliderPivot.isUndefined = false;
        if (zzSmooth11 != null) {
            slider.smooth = zzSmooth11;
        }
        var pixelScale2: Float = this.get_pixelScale();
        slider.scaleX = pixelScale2;
        slider.scaleY = pixelScale2;
        cgw.getProperties(slider).set_isAbsolute(true);
        var inter: h2d.Interactive = new h2d.Interactive(60.0, 10.0, box, null);
        inter.x = -5.0;
        cgw.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        var valueText: Text = Assets.makeText(Lang.t.untranslated(value), null, true, cgw);
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        box.set_visible(slider.set_visible(valueText.set_visible(cgw.isEnable)));
        valueText.set_text(Std.string(v));
        var updatePos: (Void -> Void) = () -> {
            v = v < min ? min : v > max ? max : v;
        if (cgw.isEnable) {
            onUpdateValue(v);
        } else {
            onUpdateValue(-1);
        }
        var string: String = Std.string(v);
        valueText.set_text(string);
        var x: Float = box.x + (box.wid + Std.int(box.padH * box.get_pixelScale()) * 2) * (v / max);
        slider.x = x;
        var value5: Float = box.y + (box.hei + Std.int(box.padV * box.get_pixelScale()) * 2 >> 1);
        slider.y = value5;
        return;
    };
        cgw.onValidate = () -> {
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var lib2: SpriteLib;
        var groupName3: String;
        var libGroup: LibGroup;
        var sprite: HSprite;
        var frameData3: FrameData;
        var lastPage: Int;
        var frameData: FrameData;
        cgw.set_isEnable(!cgw.isEnable);
        {
            var rpLib: libs.heaps.slib.AnimManager.SpriteLib = null;
            var groupName: String = (cgw.isEnable ? "checkOn" : "checkOff");
            var rpFrame = 0;
            if (rpLib != null) {
                if (rpLib.pages == null || rpLib.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName == null) {
                    bmp.groupName = null;
                    bmp.group = null;
                    bmp.frameData = null;
                }
                if (bmp.allocated && bmp.lib != null) {
                    bmp.lib.removeChild(bmp);
                }
                bmp.lib = rpLib;
                if (bmp.allocated) {
                    bmp.lib.addChild(bmp);
                }
                if (bmp.pivot.isUndefined) {
                    var rpDefY = bmp.lib.defaultCenterY;
                    var pivot2: libs.heaps.slib.SpritePivot;
                    pivot2 = bmp.pivot;
                    pivot2.centerFactorX = bmp.lib.defaultCenterX;
                    pivot2.centerFactorY = rpDefY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (groupName != null && groupName != bmp.groupName) {
                bmp.groupName = groupName;
            }
            if (!bmp.destroyed && bmp.lib != null && bmp.groupName != null) {
                var lib3: libs.heaps.slib.AnimManager.SpriteLib = bmp.lib;
                var groupName2: String = bmp.groupName;
                var currentGroup: libs.heaps.slib.SpriteLib.LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                bmp.group = currentGroup;
                var lib2: libs.heaps.slib.AnimManager.SpriteLib = bmp.lib;
                var groupName3: String = bmp.groupName;
                var currentGroup2: libs.heaps.slib.SpriteLib.LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                bmp.frameData = (currentGroup2 == null ? null : currentGroup2.frames[rpFrame]);
                if (bmp.frameData == null) {
                    throw 'Unknown frame: ${bmp.groupName}($rpFrame)';
                }
                if (bmp.rawTile == null) {
                    bmp.rawTile = bmp.lib.pages[bmp.frameData.page].clone();
                } else {
                    bmp.rawTile.setTexture(bmp.lib.pages[bmp.frameData.page].innerTex);
                }
                if (bmp.lastPage != bmp.frameData.page && bmp.onPageChange != null) {
                    bmp.onPageChange();
                }
                bmp.lastPage = bmp.frameData.page;
                bmp.setFrame(rpFrame);
            } else {
                bmp.setEmptyTexture();
            }
        }
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        var visible2: Bool = valueText.set_visible(cgw.isEnable);
        var visible: Bool = slider.set_visible(visible2);
        box.set_visible(visible);
        cgw.reflow();
        updatePos();
        if (cgw.isEnable) {
            onUpdateValue(v);
        } else {
            onUpdateValue(-1);
        }
        this.updatePreset();
        return;
    };
        cgw.onUpdate = () -> {
        var libGroup2: LibGroup;
        var libGroup2: Bool;
        if (!cgw.isEnable) {
            return;
        }
        var isPressedDir: Bool;
        if (v < max) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var isDownDir: Bool = controller2.isDownDir(13);
            isPressedDir = isDownDir && !this.cd.fastCheck.exists(272629760);
        } else {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            isPressedDir = controller4.isPressedDir(13);
        }
        if (isPressedDir) {
            v = v + step;
            var cd3: Cooldown = this.cd;
            var cd2: Cooldown = this.cd;
            cd3._setCd(272629760, (this.cd.fastCheck.exists(276824064) ? 0.06 : 0.2) * cd2.baseFps, false, null);
            var cd4: Cooldown = this.cd;
            cd4._setCd(276824064, 0.3 * this.cd.baseFps, false, null);
            updatePos();
        }
        var isPressedDir2: Bool;
        if (v > min) {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var isDownDir2: Bool = controller5.isDownDir(11);
            isPressedDir2 = isDownDir2 && !this.cd.fastCheck.exists(272629760);
        } else {
            var controller6: tool.Controller.ControllerAccess = this.controller;
            isPressedDir2 = controller6.isPressedDir(11);
        }
        if (isPressedDir2) {
            v = v - step;
            var cd5: Cooldown = this.cd;
            var cd6: Cooldown = this.cd;
            cd5._setCd(272629760, (this.cd.fastCheck.exists(276824064) ? 0.06 : 0.2) * cd6.baseFps, false, null);
            var cd7: Cooldown = this.cd;
            cd7._setCd(276824064, 0.3 * this.cd.baseFps, false, null);
            updatePos();
        }
        var controller7: tool.Controller.ControllerAccess = this.controller;
        var isDownDir3: Bool = controller7.isDownDir(13);
        var flag: Bool;
        if (!isDownDir3) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var isDownDir4: Bool = controller3.isDownDir(11);
            flag = !isDownDir4;
        } else {
            flag = false;
        }
        if (flag) {
            var cd8: Cooldown = this.cd;
            for (item in cd8.cdList) {
                if (item.k == 276824064) {
                    cd8.cdList.remove(item);
                    item.frames = 0.0;
                    item.cb = null;
                    cd8.fastCheck.remove(item.k);
                    break;
                }
            }
        }
        return;
    };
        var mouseIsDown: Bool = false;
        inter.onMove = function(rtLiftedArg: hxd.Event): Void {
            var groupName: Bool = mouseIsDown;
            if (groupName) {
                var n2: Int = Std.int(rtLiftedArg.relX / 50.0 * (max - min) / step) * step;
                v = min + n2;
                updatePos();
            }
        };
        inter.onPush = function(rtLiftedArg: hxd.Event): Void {
            var n3: Int = Std.int(rtLiftedArg.relX / 50.0 * (max - min) / step) * step;
            v = min + n3;
            updatePos();
            mouseIsDown = true;
        };
        inter.onRelease = inter.onOut = function(e: hxd.Event): Void { mouseIsDown = false; };
        cgw.reflow();
        updatePos();
        this.widgets.push(cgw);
        return cgw;
    }

    public function createBaseEquipmentWidget(): Pkg_ui_CustomGame_CGWidget {
        var wrapper: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        wrapper.set_multiline(true);
        wrapper.set_horizontalSpacing(wrapper.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0)));
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        wrapper.set_maxWidth(customStageWidth);
        wrapper.isItem = true;
        this.widgets.push(wrapper);
        var ii: tool.InventItem = (this.cgData.forcedLeftWeapon != null ? tool.InventItem.fromItem(this.cgData.forcedLeftWeapon.id, null) : null);
        if (ii != null) {
            var i: Int = 0;
            var forgeLevel: Int = this.cgData.forcedLeftWeapon.forgeLevel;
            while (i < forgeLevel) {
                i++;
                ii.addAffix("QualityUp");
            }
        }
        (new Skill(2, wrapper)).useItem(ii);
        var ii2: tool.InventItem = (this.cgData.forcedRightWeapon != null ? tool.InventItem.fromItem(this.cgData.forcedRightWeapon.id, null) : null);
        if (ii2 != null) {
            var i: Int = 0;
            var forgeLevel: Int = this.cgData.forcedRightWeapon.forgeLevel;
            while (i < forgeLevel) {
                i++;
                ii2.addAffix("QualityUp");
            }
        }
        (new Skill(3, wrapper)).useItem(ii2);
        var ii3: tool.InventItem = (this.cgData.forcedLeftSkill != null ? tool.InventItem.fromItem(this.cgData.forcedLeftSkill.id, null) : null);
        if (ii3 != null) {
            var i: Int = 0;
            var forgeLevel: Int = this.cgData.forcedLeftSkill.forgeLevel;
            while (i < forgeLevel) {
                i++;
                ii3.addAffix("QualityUp");
            }
        }
        (new Skill(5, wrapper)).useItem(ii3);
        var ii4: tool.InventItem = (this.cgData.forcedRightSkill != null ? tool.InventItem.fromItem(this.cgData.forcedRightSkill.id, null) : null);
        if (ii4 != null) {
            var i: Int = 0;
            var forgeLevel: Int = this.cgData.forcedRightSkill.forgeLevel;
            while (i < forgeLevel) {
                i++;
                ii4.addAffix("QualityUp");
            }
        }
        (new Skill(4, wrapper)).useItem(ii4);
        wrapper.reflow();
        wrapper.onValidate = () -> {
            new CustomItemChooser(this);
            return;
        };
        return wrapper;
    }

    public function createVariousMetaWidget(): Void {
        var items: Array<Pkg_ui_CustomGame_CGWidget> = ([] : Array<Pkg_ui_CustomGame_CGWidget>);
        var wrapper: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        wrapper.set_multiline(true);
        wrapper.set_horizontalSpacing(wrapper.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0)));
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        wrapper.set_maxWidth(customStageWidth);
        wrapper.isItem = true;
        this.widgets.push(wrapper);
        var metas: Array<String> = ["RandomCC", "RandomBow", "RandomShield", "ShopRerolls", "ShopCategories", "PokebombUnlock", "ArmoryUnlock", "ExploKey"];
        var fn: ((String, String) -> Int) = (a, b) -> (this.user.itemMeta.hasUnlockedItem(a) && !this.user.itemMeta.hasUnlockedItem(b) ? -1 : 1);
        metas.sort(fn);
        for (s in metas) {
            if (!this.user.itemMeta.hasUnlockedItem(s) && this.cgData.itemIsLocked(s)) {
                this.cgData.unlockItem(s);
            }
            var iw: Pkg_ui_CustomGame_CGWidget;
            iw = this.createItemWidget(s, wrapper);
            items.push(iw);
        }
        wrapper.reflow();
        wrapper.onValidate = function(): Void {
            new CustomItemManager(this, null, metas);
            return;
        };
    }

    public function createItemsGroupWidget(group: Int): Void {
        var items: Array<Pkg_ui_CustomGame_CGWidget> = ([] : Array<Pkg_ui_CustomGame_CGWidget>);
        var wrapper: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        wrapper.set_multiline(true);
        wrapper.set_horizontalSpacing(wrapper.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0)));
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        wrapper.set_maxWidth(customStageWidth);
        wrapper.isItem = true;
        this.widgets.push(wrapper);
        var groupItems: Array<Rows.ItemRow3> = (cast Data.item.all : Array<Rows.ItemRow3>).copy();
        var items2: Array<Rows.ItemRow3> = ([] : Array<Rows.ItemRow3>);
        var all = groupItems;
        for (item in all) {
            var flag: Bool;
            if (item.group == group) {
                var list: Array<{ var tag: String; }>;
                list = ([] : Array<{ var tag: String; }>);
                for (tag2 in item.tags) {
                    if (tag2.tag == "NotRealItem") {
                        list.push(tag2);
                    }
                }
                flag = list.length == 0;
            } else {
                flag = false;
            }
            if (flag) {
                items2.push(item);
            }
        }
        groupItems = items2;
        groupItems.sort(function(a: Rows.ItemRow3, b: Rows.ItemRow3): Int {
            return (this.user.itemMeta.hasUnlockedItem(a.id) && !this.user.itemMeta.hasUnlockedItem(b.id) ? -1 : 1);
        });
        for (groupItem in groupItems) {
            if (tool.DLC.itemIsPressHidden(groupItem.id)) {
                continue;
            }
            if (!this.user.itemMeta.hasUnlockedItem(groupItem.id) && this.cgData.itemIsLocked(groupItem.id)) {
                this.cgData.unlockItem(groupItem.id);
            }
            var iw: Pkg_ui_CustomGame_CGWidget;
            iw = this.createItemWidget(groupItem.id, wrapper);
            items.push(iw);
        }
        wrapper.reflow();
        wrapper.onValidate = () -> {
        var list2: Array<String> = ([] : Array<String>);
        var captured = groupItems;
        for (item2 in captured) {
            list2.push(item2.id);
        }
        new CustomItemManager(this, null, list2);
        return;
    };
    }

    public function createItemWrapper(group: Int): Void {
        var groupName: Text = this.createSimpleText(null, Lang.getGroupName(group, true));
        var items: Array<Pkg_ui_CustomGame_CGWidget> = ([] : Array<Pkg_ui_CustomGame_CGWidget>);
        var wrapper: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        wrapper.set_multiline(true);
        wrapper.set_horizontalSpacing(wrapper.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0)));
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        wrapper.set_maxWidth(customStageWidth);
        wrapper.isItem = true;
        this.widgets.push(wrapper);
        var all: Array<Rows.ItemRow2> = (cast Data.item.all : Array<Rows.ItemRow2>).copy();
        all.sort(function(a: Rows.ItemRow2, b: Rows.ItemRow2): Int {
        if (this.user.itemMeta.hasUnlockedItem(a.id) == this.user.itemMeta.hasUnlockedItem(b.id)) {
            return -Reflect.compare((cast a : Data.Item).tier1, (cast b : Data.Item).tier1);
        }
        return (this.user.itemMeta.hasUnlockedItem(a.id) ? -1 : 1);
        });
        for (s in all) {
            if (s.group == group && s.droppable && !tool.DLC.itemIsPressHidden(s.id)) {
                if (!this.user.itemMeta.hasUnlockedItem(s.id) && this.cgData.itemIsLocked(s.id)) {
                    this.cgData.unlockItem(s.id);
                }
                var iw: Pkg_ui_CustomGame_CGWidget;
                iw = this.createItemWidget(s.id, wrapper);
                var minWidth: Int;
                minWidth = Std.int(this.get_pixelScale() * 24.0);
                wrapper.getProperties(iw).minWidth = minWidth;
                items.push(iw);
            }
        }
        wrapper.reflow();
        wrapper.onValidate = function(): Void { new CustomItemManager(this, group, null); };
    }

    public function createItemWidget(id: String, parent: h2d.Object): Pkg_ui_CustomGame_CGWidget {
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, parent);
        cgw.set_paddingLeft(0);
        cgw.isItem = true;
        var isLocked: Bool = !this.user.itemMeta.hasUnlockedItem(id);
        var bmp: h2d.Drawable;
        if (isLocked) {
            var zzSmooth: Null<Bool> = null;
            var hSprite: HSprite = new HSprite(Assets.ui, "locked", 0, null);
            if (cgw != null) {
                cgw.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            bmp = hSprite;
        } else {
            bmp = Icon.createItemIcon(id, cgw);
        }
        var pixelScale: Float = this.get_pixelScale();
        bmp.scaleX = pixelScale;
        bmp.scaleY = pixelScale;
        cgw.onBeforeReflow = function(): Void {
            var scale: Float = this.get_pixelScale();
            bmp.scaleX = scale;
            bmp.scaleY = scale;
            bmp.alpha = (this.cgData.itemIsLocked(id) && !isLocked) ? 0.2 : 1.0;
        };
        cgw.set_enableInteractive(false);
        cgw.reflow();
        return cgw;
    }

    public function createNumberWidget(str: String, subStr: String, value: Int, numDigit: Int, isEnable: Bool, onUpdateValue: ((Int) -> Void)): Pkg_ui_CustomGame_CGWidget {
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, isEnable, this.mainFlow);
        cgw.set_verticalAlign(h2d.Flow.FlowAlign.Top);
        cgw.hasAlt = true;
        this.widgets.push(cgw);
        var zzSmooth13: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.ui, (isEnable ? "checkOn" : "checkOff"), 0);
        if (cgw != null) {
            cgw.addChild(hSprite);
        }
        var pivot4: SpritePivot = hSprite.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth13 != null) {
            hSprite.smooth = zzSmooth13;
        }
        var bmp: HSprite = hSprite;
        var pixelScale: Float = this.get_pixelScale();
        bmp.scaleX = pixelScale;
        bmp.scaleY = pixelScale;
        var mainFlow: h2d.Flow = new h2d.Flow(cgw);
        mainFlow.set_isVertical(true);
        mainFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        mainFlow.set_minWidth(mainFlow.set_maxWidth(Std.int(customStageWidth * 0.33)));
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
        var curNum: Int = 0;
        var sel: h2d.ScaleGrid = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        numFlow.addChild(sel);
        numFlow.getProperties(sel).set_isAbsolute(true);
        sel.set_width(Std.int(this.get_pixelScale() * 12.0));
        sel.set_height(Std.int(this.get_pixelScale() * 19.0));
        sel.set_visible(false);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth14: Null<Bool> = null;
        var zzParent3: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (zzParent3 != null) {
            zzParent3.addChild(hSprite2);
        }
        var pivot5: SpritePivot = hSprite2.pivot;
        pivot5.centerFactorX = cast(centerFactorX, Float);
        pivot5.centerFactorY = cast(centerFactorY, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (zzSmooth14 != null) {
            hSprite2.smooth = zzSmooth14;
        }
        var upArrow: HSprite = hSprite2;
        upArrow.rotation = Math.PI * 0.5;
        var scaleX2: Float = this.get_pixelScale() * 0.5;
        upArrow.scaleX = scaleX2;
        upArrow.scaleY = scaleX2;
        numFlow.addChild(upArrow);
        numFlow.getProperties(upArrow).set_isAbsolute(true);
        upArrow.set_visible(false);
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        var zzSmooth15: Null<Bool> = null;
        var zzParent4: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (zzParent4 != null) {
            zzParent4.addChild(hSprite3);
        }
        var pivot6: SpritePivot = hSprite3.pivot;
        pivot6.centerFactorX = cast(centerFactorX2, Float);
        pivot6.centerFactorY = cast(centerFactorY2, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (zzSmooth15 != null) {
            hSprite3.smooth = zzSmooth15;
        }
        var downArrow: HSprite = hSprite3;
        downArrow.rotation = -Math.PI * 0.5;
        var scaleX: Float = this.get_pixelScale() * 0.5;
        downArrow.scaleX = scaleX;
        downArrow.scaleY = scaleX;
        numFlow.addChild(downArrow);
        numFlow.getProperties(downArrow).set_isAbsolute(true);
        downArrow.set_visible(false);
        cgw.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        if (value < 0) {
            value = 0;
        }
        var valueText: String = StringTools.lpad(Std.string(value), "0", numDigit);
        for (i in 0...numDigit) {
            var nText: Text = new Text(numFlow, true, null);
            var minWidth: Int = Std.int(this.get_pixelScale() * 8.0);
            numFlow.getProperties(nText).minWidth = minWidth;
            nText.set_textAlign(h2d.Text.Align.Center);
            nText.set_text(valueText.charAt(i));
            nums.push(nText);
            var inter: h2d.Interactive = new h2d.Interactive(nText.maxWidthWanted, nText.get_textHeight(), nText, null);
            inter.onClick = function(rtLiftedArg: hxd.Event): Void {
                var controller2: tool.Controller.ControllerAccess = this.controller;
                if (controller2.parent.exclusiveId != controller2.id) {
                    return;
                }
                this.waitingForSeed = true;
                var indexOf2: Int = nums.indexOf(nText, null);
                curNum = indexOf2;
                var visible2: Bool = sel.set_visible(true);
                var visible: Bool = upArrow.set_visible(visible2);
                downArrow.set_visible(visible);
                var indexOf3: Int = this.widgets.indexOf(cgw, null);
                this.select(indexOf3);
            };
        }
        var getNum: (Void -> Int) = function(): Int {
        var out: String = "";
        for (n in (cast nums : Array<Text>)) {
            out = out + n.text;
        }
        return cast(Std.parseInt(out), Int);
    };
        var str2: String = (isEnable ? (str : LocaleString).add(Lang.t.untranslated(" : ")) : str);
        text.set_text(str2);
        cgw.onToggleEnable = () -> {
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var libGroup: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var pivot4: LibGroup;
        var sprite: HSprite;
        var frameData3: FrameData;
        var lastPage: Int;
        var frameData: FrameData;
        {
            var rpLib: libs.heaps.slib.AnimManager.SpriteLib = null;
            var groupName: String = (cgw.isEnable ? "checkOn" : "checkOff");
            var rpFrame = 0;
            if (rpLib != null) {
                if (rpLib.pages == null || rpLib.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName == null) {
                    bmp.groupName = null;
                    bmp.group = null;
                    bmp.frameData = null;
                }
                if (bmp.allocated && bmp.lib != null) {
                    bmp.lib.removeChild(bmp);
                }
                bmp.lib = rpLib;
                if (bmp.allocated) {
                    bmp.lib.addChild(bmp);
                }
                if (bmp.pivot.isUndefined) {
                    var rpDefY = bmp.lib.defaultCenterY;
                    var pivot2: libs.heaps.slib.SpritePivot;
                    pivot2 = bmp.pivot;
                    pivot2.centerFactorX = bmp.lib.defaultCenterX;
                    pivot2.centerFactorY = rpDefY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (groupName != null && groupName != bmp.groupName) {
                bmp.groupName = groupName;
            }
            if (!bmp.destroyed && bmp.lib != null && bmp.groupName != null) {
                var lib3: libs.heaps.slib.AnimManager.SpriteLib = bmp.lib;
                var groupName2: String = bmp.groupName;
                var currentGroup: libs.heaps.slib.SpriteLib.LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                bmp.group = currentGroup;
                var lib2: libs.heaps.slib.AnimManager.SpriteLib = bmp.lib;
                var groupName3: String = bmp.groupName;
                var currentGroup2: libs.heaps.slib.SpriteLib.LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                bmp.frameData = (currentGroup2 == null ? null : currentGroup2.frames[rpFrame]);
                if (bmp.frameData == null) {
                    throw 'Unknown frame: ${bmp.groupName}($rpFrame)';
                }
                if (bmp.rawTile == null) {
                    bmp.rawTile = bmp.lib.pages[bmp.frameData.page].clone();
                } else {
                    bmp.rawTile.setTexture(bmp.lib.pages[bmp.frameData.page].innerTex);
                }
                if (bmp.lastPage != bmp.frameData.page && bmp.onPageChange != null) {
                    bmp.onPageChange();
                }
                bmp.lastPage = bmp.frameData.page;
                bmp.setFrame(rpFrame);
            } else {
                bmp.setEmptyTexture();
            }
        }
        numFlow.set_visible(cgw.isEnable);
        if (!cgw.isEnable) {
            onUpdateValue(-1);
        } else {
            var num: Int = getNum();
            onUpdateValue(num);
        }
        var str3: String;
        if (cgw.isEnable) {
            var untranslated: String = Lang.t.untranslated(" : ");
            str3 = (str : LocaleString).add(untranslated);
        } else {
            str3 = str;
        }
        text.set_text(str3);
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        var indexOf2: Int = this.widgets.indexOf(cgw, null);
        this.select(indexOf2);
        this.updatePreset();
        return;
    };
        cgw.onUpdate = () -> {
        var pivot4: Bool;
        var scaleX2: Int;
        var centerFactorX2: Bool;
        var hSprite2: Bool;
        var visible: Bool;
        var visible2: Bool;
        var indexOf2: Int;
        var indexOf3: Int;
        var n: Null<Int>;
        if (!cgw.isEnable) {
            return;
        }
        if (!this.waitingForSeed) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool = controller2.isPressed(20);
            var isPressedDir: Bool;
            if (!isPressed) {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                isPressedDir = controller3.isPressedDir(11);
            } else {
                isPressedDir = true;
            }
            var isPressedDir2: Bool;
            if (!isPressedDir) {
                var controller7: tool.Controller.ControllerAccess = this.controller;
                isPressedDir2 = controller7.isPressedDir(13);
            } else {
                isPressedDir2 = true;
            }
            if (isPressedDir2) {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                var isPressedDir3: Bool = controller8.isPressedDir(11);
                curNum = isPressedDir3 ? nums.length - 1 : 0;
                this.waitingForSeed = !this.waitingForSeed;
                visible = sel.set_visible(true);
                visible2 = upArrow.set_visible(visible);
                downArrow.set_visible(visible2);
                indexOf2 = this.widgets.indexOf(cgw, null);
                this.select(indexOf2);
            }
        } else {
            for (i in 0...10) {
                var controller9: tool.Controller.ControllerAccess = this.controller;
                var n2: Int = 48 + i;
                var flag: Bool;
                    if ((!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer) && (controller9.parent.mode & tool.Controller.ENABLE_KEY == 0 || n2 < 0 ? false : hxd.Key.isPressed(n2))) || { var controller = this.controller; var value2 = 96 + i; (!controller.manualLock && !controller.parent.isLocked && (controller.parent.exclusiveId == null || controller.parent.exclusiveId == controller.id) && !(Sys.time() < controller.parent.suspendTimer) && (controller.parent.mode & tool.Controller.ENABLE_KEY == 0 || value2 < 0 ? false : hxd.Key.isPressed(value2))); }) { flag = true; } else { flag = false; }
                    if (flag) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                    var curNum2: Int = curNum;
                    var string2: String = Std.string(i);
                    nums[curNum2].set_text(string2);
                    var curNum3: Int = curNum;
                    if (curNum3 < nums.length - 1) {
                        curNum++;
                    } else {
                        this.waitingForSeed = !this.waitingForSeed;
                        var visible3: Bool = sel.set_visible(false);
                        var visible4: Bool = upArrow.set_visible(visible3);
                        downArrow.set_visible(visible4);
                        var num2: Int = getNum();
                        onUpdateValue(num2);
                        curNum = 0;
                        indexOf3 = this.widgets.indexOf(cgw, null);
                        this.select(indexOf3);
                        numFlow.set_visible(true);
                    }
                }
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var isPressedDir4: Bool = controller10.isPressedDir(11);
            if (isPressedDir4) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                curNum--;
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var isPressedDir5: Bool = controller11.isPressedDir(13);
            if (isPressedDir5) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                curNum++;
            }
            var curNum4: Int = curNum;
            if (curNum4 >= nums.length) {
                curNum = 0;
            }
            var curNum5: Int = curNum;
            if (curNum5 < 0) {
                curNum = nums.length - 1;
            }
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var isPressedDir6: Bool = controller4.isPressedDir(10);
            var n3: Null<Int>;
            if (isPressedDir6) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                n = Std.parseInt(nums[curNum].text);
                n++;
                    if (n > 9) n = 0;
                    var curNum6: Int = curNum;
                var string3: String = Std.string(n);
                nums[curNum6].set_text(string3);
            }
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var isPressedDir7: Bool = controller5.isPressedDir(12);
            if (isPressedDir7) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                n = Std.parseInt(nums[curNum].text);
                n--;
                    if (n < 0) n = 9;
                    var curNum7: Int = curNum;
                var string4: String = Std.string(n);
                nums[curNum7].set_text(string4);
            }
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var isPressed2: Bool = controller6.isPressed(16);
            if (isPressed2) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                this.waitingForSeed = !this.waitingForSeed;
                var visible5: Bool = sel.set_visible(false);
                var visible6: Bool = upArrow.set_visible(visible5);
                downArrow.set_visible(visible6);
                var num3: Int = getNum();
                onUpdateValue(num3);
                curNum = 0;
                var indexOf4: Int = this.widgets.indexOf(cgw, null);
                this.select(indexOf4);
                numFlow.set_visible(true);
            }
        }
        var x: Float = nums[curNum].x - Std.int(this.get_pixelScale() * 6.0);
        var y: Float = nums[curNum].y - Std.int(this.get_pixelScale() * 2.0);
        sel.x = x;
        sel.y = y;
        var x2: Float = nums[curNum].x;
        var y2: Float = nums[curNum].y;
        var num4: Text = nums[curNum];
        var y4: Float = y2 + (Std.int(num4.get_textHeight() * num4.scaleY) >> 1) - Std.int(this.get_pixelScale() * 15.0) + Math.cos(this.ftime / 10.0) * 3.0;
        upArrow.x = x2;
        upArrow.y = y4;
        var x3: Float = nums[curNum].x;
        var y3: Float = nums[curNum].y;
        var num5: Text = nums[curNum];
        var y5: Float = y3 + (Std.int(num5.get_textHeight() * num5.scaleY) >> 1) + Std.int(this.get_pixelScale() * 15.0) - Math.cos(this.ftime / 10.0) * 3.0;
        downArrow.x = x3;
        downArrow.y = y5;
        return;
    };
        downArrow.set_visible(upArrow.set_visible(sel.set_visible(this.waitingForSeed)));
        var isEnable2: (Void -> Bool) = () -> cgw.set_isEnable(!cgw.isEnable);
        var isEnable3: (Void -> Void);
        isEnable3 = isEnable2;
        cgw.onValidate = isEnable3;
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
        var items = (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>);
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
        var items = (cast Data.item.all : Array<Rows.ItemRow2>);
        var idx: Int = 0;
        while (idx < items.length) {
            var i = items[idx++];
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
        var items = (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>);
        var idx: Int = 0;
        while (idx < items.length) {
            var i = items[idx++];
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
        var items = (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>);
        var idx: Int = 0;
        while (idx < items.length) {
            var i = items[idx++];
            if (i.droppable && i.id != "PokebombUnlock" && this.user.itemMeta.hasUnlockedItem(i.id)) {
                if (i.id != "RandomCC" && i.id != "RandomBow" && i.id != "RandomShield" && perks.indexOf(i.id, null) == -1) {
                    this.cgData.lockItem(i.id);
                }
            }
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
        var items = (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>);
        var idx: Int = 0;
        while (idx < items.length) {
            var i = items[idx++];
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
        this.cgData = CustomGameData.load(slot);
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
        var fl: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        var zzParent: h2d.Object = null;
        if (zzParent != null) {
            zzParent.addChild(fl);
        }
        var flPivot: SpritePivot = fl.pivot;
        flPivot.centerFactorX = 0.0;
        flPivot.centerFactorY = 0.0;
        flPivot.usingFactor = true;
        flPivot.isUndefined = false;
        var zzSmooth: Null<Bool> = null;
        if (zzSmooth != null) {
            fl.smooth = zzSmooth;
        }
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        fl.scaleX = customStageWidth;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fl.scaleY = customStageHeight;
        this.root.addChildAt(fl, 999);
        fl.alpha = 0.1;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return fl.alpha; }, function(_setV: Dynamic): Void { fl.alpha = cast(_setV, Float); }, null, 0.0, 500.0);
        _tween.onEnd = function() {
        if (fl != null && fl.parent != null) {
            fl.parent.removeChild(fl);
        }
    };
    }

    public function select(id: Int, noScroll: Bool = false): Void {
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
            var selectionSG3: h2d.ScaleGrid = this.selectionSG;
            var n: Int = this.widgets[this.curWidgetId].get_outerWidth() - this.widgets[this.curWidgetId].paddingLeft;
            var n2: Int = Std.int(this.get_pixelScale() * 10.0);
            var pixelScale: Float = this.get_pixelScale();
            selectionSG3.set_width(Std.int((n + n2) / pixelScale));
            var selectionSG2: h2d.ScaleGrid = this.selectionSG;
            var outerHeight: Int = this.widgets[this.curWidgetId].get_outerHeight();
            var n3: Int = Std.int(this.get_pixelScale() * 10.0);
            var pixelScale2: Float = this.get_pixelScale();
            selectionSG2.set_height(Std.int((outerHeight + n3) / pixelScale2));
        } else {
            this.selection.set_visible(true);
            this.selectionSG.set_visible(false);
        }
        var outerHeight2: Int = this.mainFlow.get_outerHeight();
        if (this.mask.height < outerHeight2) {
            var curY: Float = this.mask.globalToLocal(this.widgets[this.curWidgetId].localToGlobal(null)).y;
            if (!noScroll) {
                var value: Float;
                value = curY + this.widgets[this.curWidgetId].get_outerHeight();
                if (this.mask.height * 0.75 < value) {
                    var mainFlow2: h2d.Flow;
                    mainFlow2 = this.mainFlow;
                    var value2: Float;
                    value2 = this.mask.height - this.mainFlow.get_outerHeight() - Std.int(this.get_pixelScale() * 5.0);
                    var value3: Float;
                    value3 = -(this.mainFlow.globalToLocal(this.widgets[this.curWidgetId].localToGlobal(null)).y + this.widgets[this.curWidgetId].get_outerHeight() - this.mask.height * 0.75);
                    mainFlow2.y = (value3 < value2 ? value2 : value3);
                } else {
                    if (curY < this.mask.height * 0.25) {
                        var mainFlow3: h2d.Flow;
                        mainFlow3 = this.mainFlow;
                        var value4: Float;
                        value4 = Std.int(this.get_pixelScale() * 5.0);
                        var value5: Float;
                        value5 = -(this.mainFlow.globalToLocal(this.widgets[this.curWidgetId].localToGlobal(null)).y - this.mask.height * 0.25);
                        mainFlow3.y = (value4 < value5 ? value4 : value5);
                    }
                }
                if (this.curWidgetId == 0) {
                    var mainFlow4: h2d.Flow;
                    mainFlow4 = this.mainFlow;
                    mainFlow4.y = 0.0;
                }
            }
        } else {
            var mainFlow5: h2d.Flow = this.mainFlow;
            var n4: Int = this.mask.height - this.mainFlow.get_outerHeight();
            mainFlow5.y = n4 >> 1;
        }
        this.boxScroller.set_visible(this.sliderScroller.set_visible(this.mainFlow.get_outerHeight() > this.mask.height));
        this.updateSelectionPos();
    }

    public function updateSelectionPos(): Void {
        var selection2: HSprite = this.selection;
        var globalX: Float = this.widgets[this.curWidgetId].getGlobalX(this.selection.parent);
        selection2.x = globalX;
        var selection3: HSprite = this.selection;
        var globalY: Float = this.widgets[this.curWidgetId].getGlobalY(this.selection.parent);
        selection3.y = globalY;
        var selectionSG2: h2d.ScaleGrid = this.selectionSG;
        var x: Float = this.widgets[this.curWidgetId].getGlobalX(this.selection.parent) - Std.int(this.get_pixelScale() * 5.0);
        selectionSG2.x = x;
        var selectionSG3: h2d.ScaleGrid = this.selectionSG;
        var y: Float = this.widgets[this.curWidgetId].getGlobalY(this.selection.parent) - Std.int(this.get_pixelScale() * 5.0);
        selectionSG3.y = y;
        var tw2: Tweenie = this.tw;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller2: UIBox = this.boxScroller;
        var wid: Int = boxScroller2.wid;
        var value: Float = boxScroller2.padH * boxScroller2.get_pixelScale();
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.sliderScroller.x; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.x = cast(_setV, Float);
    }, null, boxScrollerX + (wid + Std.int(value) * 2 >> 1), 200.0);
        var tw3: Tweenie = this.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller3: UIBox = this.boxScroller;
        var n: Int = boxScroller3.hei + Std.int(boxScroller3.padV * boxScroller3.get_pixelScale()) * 2;
        var value2: Float = -(this.mainFlow.y / (this.mainFlow.get_outerHeight() - this.mask.height));
        _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.y = cast(_setV, Float);
    }, null, boxScrollerY + n * (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2)), 200.0);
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
        super.onResize();
        this.bg.onResize();
        this.mask.width = ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()));
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg4: BG = this.bg;
        var str: String = (bg4.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v02: Null<Float> = (cast Data.gui.byId.get(str) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + str;
        }
        var process2: Process = bg4.process;
        var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg2: BG = this.bg;
        var str2: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v03: Null<Float> = (cast Data.gui.byId.get(str2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + str2;
        }
        var process3: Process = bg2.process;
        this.mask.height = (Std.int(((customStageHeight - cast(v02, Float) * 0.01 * customStageHeight2) - (cast(v03, Float) * 0.01) * ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()))))) - (Std.int(this.get_pixelScale() * 10.0));
        {
            var mask: h2d.Mask = this.mask;
            var bg3: BG = this.bg;
            var str3: String = (bg3.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v04: Null<Float> = (cast Data.gui.byId.get(str3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + str3;
            }
            var process4: Process = bg3.process;
            var y: Float = cast(v04, Float) * 0.01 * ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())) + Std.int((this.get_pixelScale() * 5.0));
            mask.y = y;
        }
        var inter2: h2d.Interactive = this.inter;
        inter2.width = this.mask.width;
        var inter3: h2d.Interactive = this.inter;
        inter3.height = this.mask.height;
        var selection: HSprite = this.selection;
        var pixelScale: Float = this.get_pixelScale();
        selection.scaleX = pixelScale;
        selection.scaleY = pixelScale;
        var selectionSG2: h2d.ScaleGrid = this.selectionSG;
        var pixelScale2: Float = this.get_pixelScale();
        selectionSG2.scaleX = pixelScale2;
        selectionSG2.scaleY = pixelScale2;
        this.title.onResize();
        var title3: Text = this.title;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var title2: Text = this.title;
        var n: Int = Std.int(customStageWidth - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
        var titleX: Float = n;
        title3.x = titleX;
        {
            var title4: Text = this.title;
            var bg5: BG = this.bg;
            var str4: String = (bg5.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v05: Null<Float> = (cast Data.gui.byId.get(str4) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + str4;
            }
            var process5: Process = bg5.process;
            var customStageHeight3: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var title5: Text = this.title;
            var value: Float = cast(v05, Float) * 0.01 * customStageHeight3 - Std.int((title5.get_textHeight() * title5.scaleY));
            var titleY: Float = value * 0.5;
            title4.y = titleY;
        }
        this.redraw();
        this.mainFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
        this.mainFlow.reflow();
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), this.mask.height * 0.9);
        {
            var boxScroller2: UIBox = this.boxScroller;
            var subKey: String = cast "op_paddingLeftSub";
            var v06: Null<Float> = (cast Data.gui.byId.get(subKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v06 == null) {
                throw "Castle - GUI : there is no float value for " + subKey;
            }
            var n2: Int = Std.int((cast(v06, Float) * 0.01) * ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())));
            var boxScroller3: UIBox = this.boxScroller;
            var n3: Int = n2 - (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2);
            var n4: Int = Std.int(this.get_pixelScale() * 20.0);
            var boxX: Float = n3 - n4;
            boxScroller2.x = boxX;
            boxScroller2.y = this.mask.height * 0.05;
        }
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale3: Float = this.get_pixelScale();
        sliderScroller2.scaleX = pixelScale3;
        sliderScroller2.scaleY = pixelScale3;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var x: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.x = x;
        sliderScroller3.y = this.boxScroller.y;
        this.select(this.curWidgetId);
        var nativeArray: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(9);
        nativeArray[0] = cast { acts: [11, 13], label: ((this.waitingForSeed ? Lang.t.get("Choisir", null) : Lang.t.get("Modifier", null))), cond: function(): Bool {
        if (!this.waitingForSeed) {
            if (this.widgets[this.curWidgetId] != null) {
                if (this.widgets[this.curWidgetId].isSlider) {
                    return this.widgets[this.curWidgetId].isEnable;
                }
            }
        }
        return false;
    } };
        nativeArray[1] = cast { acts: [10, 12], label: Lang.t.get("Modifier", null), cond: () -> this.waitingForSeed };
        nativeArray[2] = cast { acts: [22], label: (this.curPage == CGPage.CGPresets ? Lang.t.get("Alternate binding profile || Alt binding label", null) : (this.curPage == CGPage.CGItems ? Lang.t.get("Présélection", null) : (this.curPage == CGPage.CGDetails ? Lang.t.get("Équipement", null) : Lang.t.get("Options avancées", null)))), cond: () -> !this.waitingForSeed && this.curPage != CGPage.CGMain };
        nativeArray[3] = cast { acts: [23], label: (this.curPage == CGPage.CGPresets ? Lang.t.get("Équipement", null) : (this.curPage == CGPage.CGItems ? Lang.t.get("Options avancées", null) : (this.curPage == CGPage.CGDetails ? Lang.t.get("Alternate binding profile || Alt binding label 2", null) : Lang.t.get("Présélection", null)))), cond: () -> !this.waitingForSeed && this.curPage != CGPage.CGMain };
        nativeArray[4] = cast { acts: [14], label: Lang.t.get("Activer", null), cond: () -> !this.waitingForSeed && this.curPage != CGPage.CGMain };
        nativeArray[5] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: () -> this.curPage == CGPage.CGMain };
        nativeArray[6] = cast { acts: [20], label: ((this.curPage == CGPage.CGPresets ? Lang.t.get("Enregistrer", null) : Lang.t.get("Modifier", null))), cond: function(): Bool {
        if (!this.waitingForSeed) {
            if (this.widgets[this.curWidgetId] != null) {
                if (this.widgets[this.curWidgetId].isEnable) {
                    return this.widgets[this.curWidgetId].hasAlt;
                }
            }
        }
        return false;
    } };
        nativeArray[7] = cast { acts: [21], label: Lang.t.get("Renommer", null), cond: function(): Bool {
        if (this.curPage == CGPage.CGPresets && !this.waitingForSeed) {
            if (this.widgets[this.curWidgetId] != null) {
                if (this.widgets[this.curWidgetId].isEnable) {
                    return this.widgets[this.curWidgetId].hasAlt;
                }
            }
        }
        return false;
    } };
        nativeArray[8] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray));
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
        super.update();
        if (this.controller != null && !this.waitingForSeed) {
            var isPressedDir: Bool;
            if (this.curWidgetId < this.widgets.length - 1) {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                var isDownDir: Bool = controller6.isDownDir(12);
                isPressedDir = isDownDir && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                isPressedDir = controller7.isPressedDir(12);
            }
            if (isPressedDir) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                this.select(this.curWidgetId + 1);
                var cd2: Cooldown;
                cd2 = this.cd;
                var rtTimer911 = this.cd;
                cd2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * rtTimer911.baseFps, false, null);
                var cd3: Cooldown;
                cd3 = this.cd;
                cd3._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var isPressedDir2: Bool;
            if (this.curWidgetId > 0) {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                var isDownDir2: Bool = controller8.isDownDir(10);
                isPressedDir2 = isDownDir2 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller9: tool.Controller.ControllerAccess;
                controller9 = this.controller;
                isPressedDir2 = controller9.isPressedDir(10);
            }
            if (isPressedDir2) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                this.select(this.curWidgetId - 1);
                var cd4: Cooldown;
                cd4 = this.cd;
                var rtTimer1935 = this.cd;
                cd4._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * rtTimer1935.baseFps, false, null);
                var cd5: Cooldown;
                cd5 = this.cd;
                cd5._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var isDownDir3: Bool = controller10.isDownDir(12);
            var flag: Bool;
            if (!isDownDir3) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var isDownDir4: Bool = controller2.isDownDir(10);
                flag = !isDownDir4;
            } else {
                flag = false;
            }
            if (flag) {
                var cd6: Cooldown;
                cd6 = this.cd;
                for (item in cd6.cdList) {
                    if (item.k == 218103808) {
                        var cdList: Array<CdInst>;
                        cdList = cast cd6.cdList;
                        cdList.remove(item);
                        item.frames = 0.0;
                        item.cb = null;
                        cd6.fastCheck.remove(item.k);
                        break;
                    }
                }
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool = controller11.isPressed(14);
            if (isPressed) {
                if (this.curPage == CGPage.CGMain || this.curPage == CGPage.CGPresets || this.curPage == CGPage.CGItems) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                } else {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click4.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                }
                this.widgets[this.curWidgetId].onValidate();
            } else {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var isPressed2: Bool = controller3.isPressed(23);
                if (isPressed2 && this.curPage != CGPage.CGMain) {
                    var enumIndex: Int;
                    enumIndex = Type.enumIndex(this.curPage);
                    var cgItems: CGPage;
                    var n: Int;
                    var cgDetails: CGPage;
                    var n2: Int;
                    var cgBindings: CGPage;
                    var n3: Int;
                    var cgPresets: CGPage;
                    var n4: Int;
                    switch (enumIndex) {
                        case 0:
                        case 1:
                            var cgItems = CGPage.CGItems;
                            this.curPage = cgItems;
                            this.curWidgetId = (cgItems == CGPage.CGMain ? this.curWidgetIdMain : 0);
                            this.onResize();
                        case 2:
                            var cgDetails = CGPage.CGDetails;
                            this.curPage = cgDetails;
                            this.curWidgetId = (cgDetails == CGPage.CGMain ? this.curWidgetIdMain : 0);
                            this.onResize();
                        case 3:
                            var cgBindings = CGPage.CGBindings;
                            this.curPage = cgBindings;
                            this.curWidgetId = (cgBindings == CGPage.CGMain ? this.curWidgetIdMain : 0);
                            this.onResize();
                        case 4:
                            var cgPresets = CGPage.CGPresets;
                            this.curPage = cgPresets;
                            this.curWidgetId = (cgPresets == CGPage.CGMain ? this.curWidgetIdMain : 0);
                            this.onResize();
                    }
                    this.curWidgetId = 0;
                    this.onResize();
                } else {
                    var controller4: tool.Controller.ControllerAccess;
                    controller4 = this.controller;
                    var isPressed3: Bool = controller4.isPressed(22);
                    if (isPressed3 && this.curPage != CGPage.CGMain) {
                        var enumIndex2: Int;
                        enumIndex2 = Type.enumIndex(this.curPage);
                        var cgBindings2: CGPage;
                        var n5: Int;
                        var cgPresets2: CGPage;
                        var n6: Int;
                        var cgItems2: CGPage;
                        var n7: Int;
                        var cgDetails2: CGPage;
                        var n8: Int;
                        switch (enumIndex2) {
                            case 0:
                            case 1:
                                var cgBindings2 = CGPage.CGBindings;
                                this.curPage = cgBindings2;
                                this.curWidgetId = (cgBindings2 == CGPage.CGMain ? this.curWidgetIdMain : 0);
                                this.onResize();
                            case 2:
                                var cgPresets2 = CGPage.CGPresets;
                                this.curPage = cgPresets2;
                                this.curWidgetId = (cgPresets2 == CGPage.CGMain ? this.curWidgetIdMain : 0);
                                this.onResize();
                            case 3:
                                var cgItems2 = CGPage.CGItems;
                                this.curPage = cgItems2;
                                this.curWidgetId = (cgItems2 == CGPage.CGMain ? this.curWidgetIdMain : 0);
                                this.onResize();
                            case 4:
                                var cgDetails2 = CGPage.CGDetails;
                                this.curPage = cgDetails2;
                                this.curWidgetId = (cgDetails2 == CGPage.CGMain ? this.curWidgetIdMain : 0);
                                this.onResize();
                        }
                        this.curWidgetId = 0;
                        this.onResize();
                    } else {
                        var controller5: tool.Controller.ControllerAccess;
                        controller5 = this.controller;
                        var isPressed4: Bool = controller5.isPressed(16);
                        if (isPressed4) {
                            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                            var enumIndex3: Int;
                            enumIndex3 = Type.enumIndex(this.curPage);
                            if (enumIndex3 == 0) {
                                this.close(false);
                            } else {
                                var cgMain: CGPage;
                                cgMain = CGPage.CGMain;
                                this.curPage = cgMain;
                                var curWidgetIdMain: Int = (cgMain == CGPage.CGMain ? this.curWidgetIdMain : 0);
                                this.curWidgetId = curWidgetIdMain;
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
        var value: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
        this.selectionSG.alpha = this.selection.alpha = 0.8 + value2;
        var value3: Float = 0.15 * Math.sin(this.ftime * 0.15);
        this.achievWarning.alpha = 0.85 + value3;
    }
}
