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
        var var41: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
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
        var hSprite: HSprite = new HSprite(Assets.gameElements, "metaLock", var2);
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
            var var37: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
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
        var zzSmooth1: Null<Bool> = null;
        var mask2: h2d.Object<Dynamic> = this.mask;
        if (var52 == null) {
            var52 = 0.0;
        }
        if (var51 == null) {
            var51 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (mask2 != null) {
            mask2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var51, Float);
        pivot2.centerFactorY = cast(var52, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite;
        var zzSmooth2: Null<Bool> = null;
        var zzParent0: h2d.Object<Dynamic> = null;
        var hSprite2: HSprite = new HSprite(Assets.ui, "selectLeftRight", 0);
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite2);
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
        this.selectionSG = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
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
            var langT: GetText;
            langT = Lang.t;
            var var222: String;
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
        var var364: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var368: Float = var364 - Std.int(this.get_pixelScale() * 10.0);
        var var373: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg2: BG = this.bg;
        var var376: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v02: Null<Float> = (cast Data.gui.byId.get(var376) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + var376;
        }
        var process2: Process = bg2.process;
        var var383: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var386: Float = this.get_pixelScale() * 10.0;
        var var397: Float = var373 - cast(v02, Float) * 0.01 * var383 - Std.int(var386) - this.achievWarning.get_textHeight();
        achievWarning2.posChanged = true;
        achievWarning2.x = var368;
        achievWarning2.posChanged = true;
        achievWarning2.y = var397;
    }

    public function redraw(): Void {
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
            var var118: String = (preset != null ? GetText.inlineL113(Lang.t, "(Présélection : {::name::@ST})", { _name: Lang.getCustomPresetName(preset) }) : null);
            this.createButtonWidget(var114, var118, () -> this.close(true));
        }
        if (this.curPage == CGPage.CGPresets) {
            this.createSimpleText(null, GetText.inlineL113(Lang.t, "Présélection de configuration", null));
            this.createSimpleText(null, GetText.inlineL113(Lang.t, "Les présélections appliqueront une configuration par défaut, mais vous pourrez tout à fait personnaliser d'autres options dans les onglets suivants.", null), Text.COLORS.get("ST"));
            this.createPresetRadioWidget(null, GetText.inlineL113(Lang.t, "Reset", null), GetText.inlineL113(Lang.t, "Remise à 0", null), this.presetReset, null);
            var var27: Int = 0;
            var allEnums2: Array<CGPreset> = Type.allEnums(CGPreset);
            while (var27 < allEnums2.length) {
                var length2: Int;
                var i1: CGPreset;
                i1 = allEnums2[var27];
                var27++;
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
                var langT2: GetText;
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
                switch (i1) {
                    case SpeedRun:
                        if (this.cgData.canUseSpeedRunPreset(this.user)) {
                            this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Timer permanent, tous les éléments débloqués... Ferez vous le meilleur temps ?", null), this.presetSpeedRun, null);
                        }
                    case FullBrut:
                        var164 = this.presetOnlyTier.bind("Brutality");
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Que des armes et des compétences de type Brutalité", null), var164, null);
                    case FullTact:
                        var174 = this.presetOnlyTier.bind("Tactic");
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Que des armes et des compétences de type Tactique", null), var174, null);
                    case FullSurv:
                        var184 = this.presetOnlyTier.bind("Survival");
                        this.createPresetRadioWidget(i1, Lang.getCustomPresetName(i1), GetText.inlineL113(Lang.t, "Que des armes et des compétences de type Survie", null), var184, null);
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
                        var265 = this.presetCustom.bind(1);
                        customPresetNameCache2 = cast this.customPresetNameCache;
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
                        var296 = this.presetCustom.bind(2);
                        customPresetNameCache3 = cast this.customPresetNameCache;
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
                        var328 = this.presetCustom.bind(3);
                        customPresetNameCache4 = cast this.customPresetNameCache;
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
                        var360 = this.presetCustom.bind(4);
                        customPresetNameCache5 = cast this.customPresetNameCache;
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
                        var392 = this.presetCustom.bind(5);
                        customPresetNameCache6 = cast this.customPresetNameCache;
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
                        var424 = this.presetCustom.bind(6);
                        customPresetNameCache7 = cast this.customPresetNameCache;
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
                        var456 = this.presetCustom.bind(7);
                        customPresetNameCache8 = cast this.customPresetNameCache;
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
                        var488 = this.presetCustom.bind(8);
                        customPresetNameCache9 = cast this.customPresetNameCache;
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
                        var520 = this.presetCustom.bind(9);
                        customPresetNameCache10 = cast this.customPresetNameCache;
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
                        var552 = this.presetCustom.bind(10);
                        customPresetNameCache11 = cast this.customPresetNameCache;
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
                    var var643: String;
                    var643 = GetText.inlineL113(Lang.t, "Start every run with a randomly picked outfit.", null);
                    var cgDataRandomSkin: Bool;
                    cgDataRandomSkin = this.cgData.randomSkin;
                    var var48: ((Bool) -> Bool);
                    var48 = function(b: Bool): Bool {
                        this.cgData.randomSkin = b;
                        return b;
                    };
                    var var49: ((Bool) -> Void);
                    var49 = var48;
                    this.createToggleWidget(get3, var643, cgDataRandomSkin, var49);
                    var get4: String;
                    get4 = Lang.t.get("Randomize skin on every level", null);
                    var var656: String;
                    var656 = GetText.inlineL113(Lang.t, "Start every level with a outfit picked randomly", null);
                    var cgDataRandomSkinEveryLevel: Bool;
                    cgDataRandomSkinEveryLevel = this.cgData.randomSkinEveryLevel;
                    var var659: ((Bool) -> Bool);
                    var659 = function(b: Bool): Bool {
                        this.cgData.randomSkinEveryLevel = b;
                        return b;
                    };
                    var var660: ((Bool) -> Void);
                    var660 = var659;
                    this.createToggleWidget(get4, var656, cgDataRandomSkinEveryLevel, var660);
                    this.createItemsGroupWidget(13);
                }
                if (this.user != null && this.cgData.canRandomizeHead(this.user)) {
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "U35_CUSTOMGAME_RANDOM_HEAD_CATEGORY", null));
                    var get5: String;
                    get5 = Lang.t.get("U35_CUSTOMGAME_RANDOM_HEAD_RUN_NAME", null);
                    var var683: String;
                    var683 = GetText.inlineL113(Lang.t, "U35_CUSTOMGAME_RANDOM_HEAD_RUN_DESC", null);
                    var cgDataRandomHead: Bool;
                    cgDataRandomHead = this.cgData.randomHead;
                    var var686: ((Bool) -> Bool);
                    var686 = function(b: Bool): Bool {
                        this.cgData.randomHead = b;
                        return b;
                    };
                    var var687: ((Bool) -> Void);
                    var687 = var686;
                    this.createToggleWidget(get5, var683, cgDataRandomHead, var687);
                    var get6: String;
                    get6 = Lang.t.get("U35_CUSTOMGAME_RANDOM_HEAD_LEVEL_NAME", null);
                    var var698: String;
                    var698 = GetText.inlineL113(Lang.t, "U35_CUSTOMGAME_RANDOM_HEAD_LEVEL_DESC", null);
                    var cgDataRandomHeadEveryLevel: Bool;
                    cgDataRandomHeadEveryLevel = this.cgData.randomHeadEveryLevel;
                    var var701: ((Bool) -> Bool);
                    var701 = function(b: Bool): Bool {
                        this.cgData.randomHeadEveryLevel = b;
                        return b;
                    };
                    var var702: ((Bool) -> Void);
                    var702 = var701;
                    this.createToggleWidget(get6, var698, cgDataRandomHeadEveryLevel, var702);
                    this.createItemsGroupWidget(14);
                }
            } else {
                if (this.curPage == CGPage.CGDetails) {
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Si une option est décoché, le jeu se basera sur la progression de la sauvegarde en cours.", null), Text.COLORS.get("ST"));
                    this.createSimpleText(Assets.gameElements.getTile("metaLock"), GetText.inlineL113(Lang.t, "= Désactivera l'obtention de Haut Fait", null), Text.COLORS.get("ST"));
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Modifications Méta", null));
                    {                 var var751: String;
                        var751 = GetText.inlineL113(Lang.t, "Nombre de potions maximum", null);
                        var var762: Array<h2d.Tile>;
                        var762 = [Assets.getItem("Flask1"), Assets.getItem("Flask2"), Assets.getItem("Flask3"), Assets.getItem("Flask4")];
                        var var764: Bool;
                        var764 = this.cgData.numMaxPotions >= 0;
                        this.createCustomSlider(var751, var762, var764, this.cgData.numMaxPotions, this.user.itemMeta.getHealingsCount(), function(v: Int): Int {
                            this.cgData.numMaxPotions = v;
                            return v;
                        });
                        var var773: String;
                        var773 = GetText.inlineL113(Lang.t, "Niveau du Sauvetage de l'or", null);
                        var var786: Array<h2d.Tile>;
                        var786 = [Assets.getItem("Money1"), Assets.getItem("Money2"), Assets.getItem("Money3"), Assets.getItem("Money4"), Assets.getItem("Money5")];
                        var var788: Bool;
                        var788 = this.cgData.numSaveMoney >= 0;
                        this.createCustomSlider(var773, var786, var788, this.cgData.numSaveMoney, this.user.itemMeta.getMetaMoneyCount(), function(v: Int): Int {
                            this.cgData.numSaveMoney = v;
                            return v;
                        });
                        var var799: String;
                        var799 = GetText.inlineL113(Lang.t, "Niveau du Recyclage", null);
                        var var806: Array<h2d.Tile>;
                        var806 = [Assets.getItem("Recycling1"), Assets.getItem("Recycling2")];
                        var var808: Bool;
                        var808 = this.cgData.numRecycling >= 0;
                        this.createCustomSlider(var799, var806, var808, this.cgData.numRecycling, this.user.itemMeta.getRecycleCount(), function(v: Int): Int {
                            this.cgData.numRecycling = v;
                            return v;
                        });
                        var var819: String;
                        var819 = GetText.inlineL113(Lang.t, "Niveau de la Forge Avancée", null);
                        var var824: Array<h2d.Tile>;
                        var824 = [Assets.getItem("ForgeRefine1")];
                        var var826: Bool;
                        var826 = this.cgData.numForgeRefine >= 0;
                        this.createCustomSlider(var819, var824, var826, this.cgData.numForgeRefine, this.user.itemMeta.getForgeRefineProgress(), function(v: Int): Int {
                            this.cgData.numForgeRefine = v;
                            return v;
                        }); }
                    this.createVariousMetaWidget();
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Modifications diverses", null));
                    var cgw: Pkg_ui_CustomGame_CGWidget;
                    if (this.user.itemMeta.hasPermanentItem("LadderKey") && this.user.itemMeta.hasPermanentItem("TeleportKey") && this.user.itemMeta.hasPermanentItem("BreakableGroundKey") && this.user.itemMeta.hasPermanentItem("WallJumpKey")) {
                        var var861: String;
                        var861 = GetText.inlineL113(Lang.t, "Seed fixe", null);
                        var var866: String;
                        var866 = GetText.inlineL113(Lang.t, "La génération des niveaux ne sera plus aléatoire.\nLes salles de lore seront désactivés.", null);
                        this.createNumberWidget(var861,var866,this.cgData.fixedSeed,6,this.cgData.fixedSeed != -1,function(v: Int): Int {
                            this.cgData.fixedSeed = v;
                            return v;
                        });
                    } else {
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en obtenant les 4 Runes.", null), __anon_36623);
                            var v02: Null<Float>;
                            var rpGuiKey = "op_paddingLeftMain";
                            v02 = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v02 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey;
                            }
                            var var888: Float;
                            var888 = cast(v02, Float) * 0.01;
                            var padding = var888 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                    }
                    {                 var var898: String;
                        var898 = GetText.inlineL113(Lang.t, "Timer par défaut", null);
                        var var903: String;
                        var903 = GetText.inlineL113(Lang.t, "Le timer s'arrêtera dans les salles spéciales et quand les interfaces sont ouvertes.", null);
                        var var62: (Void -> Int);
                        var62 = function(): Int {
                            this.cgData.timerPermanent = 0;
                            return 0;
                        };
                        var var904: (Void -> Void);
                        var904 = var62;
                        this.createRadioWidget(var898, var903, var904, this.cgData.timerPermanent == 0);
                        var var912: String;
                        var912 = GetText.inlineL113(Lang.t, "Timer semi-permanent", null);
                        var var917: String;
                        var917 = GetText.inlineL113(Lang.t, "Le timer ne s'arrêtera plus dans les salles spéciales.", null);
                        var var918: (Void -> Int);
                        var918 = function(): Int {
                            this.cgData.timerPermanent = 1;
                            return 1;
                        };
                        var var919: (Void -> Void);
                        var919 = var918;
                        this.createRadioWidget(var912, var917, var919, this.cgData.timerPermanent == 1);
                        var var927: String;
                        var927 = GetText.inlineL113(Lang.t, "Timer permanent", null);
                        var var932: String;
                        var932 = GetText.inlineL113(Lang.t, "Le timer ne s'arrêtera plus dans les salles spéciales et quand les interfaces seront ouvertes.", null);
                        var var933: (Void -> Int);
                        var933 = function(): Int {
                            this.cgData.timerPermanent = 2;
                            return 2;
                        };
                        var var934: (Void -> Void);
                        var934 = var933;
                        this.createRadioWidget(var927, var932, var934, this.cgData.timerPermanent == 2);
                        var var942: String;
                        var942 = GetText.inlineL113(Lang.t, "Nombre de Cellules de Boss activés", null);
                        var var955: Array<h2d.Tile>;
                        var955 = [Assets.getItem("BossRune1"), Assets.getItem("BossRune2"), Assets.getItem("BossRune3"), Assets.getItem("BossRune4"), Assets.getItem("BossRune5")];
                        var var957: Bool;
                        var957 = this.cgData.numBossCells >= 0;
                        this.createCustomSlider(var942, var955, var957, this.cgData.numBossCells, this.user.br_numGot(), function(v: Int): Int {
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
                        var var1015: ((Bool) -> Bool);
                        var1015 = function(b: Bool): Bool {
                            this.cgData.colorless = b;
                            return b;
                        };
                        var var1016: ((Bool) -> Void);
                        var1016 = var1015;
                        this.createToggleWidget(get10, desc, cgDataColorless, var1016).disableAchievement();
                        var get11: String;
                        get11 = Lang.t.get("U30_CUSTOM_MODE_LEGENDARY_OPTION", null);
                        var cgDataLegendary: Bool;
                        var desc:String = null;                 cgDataLegendary = this.cgData.legendary;
                        var var1026: ((Bool) -> Bool);
                        var1026 = function(b: Bool): Bool {
                            this.cgData.legendary = b;
                            return b;
                        };
                        var var1027: ((Bool) -> Void);
                        var1027 = var1026;
                        this.createToggleWidget(get11, desc, cgDataLegendary, var1027).disableAchievement();
                        var get12: String;
                        get12 = Lang.t.get("Autoriser le maniement de deux armes ou actifs de même type", null);
                        var cgDataAuthorizeDoublons: Bool;
                        var desc:String = null;                 cgDataAuthorizeDoublons = this.cgData.authorizeDoublons;
                        var var1037: ((Bool) -> Bool);
                        var1037 = function(b: Bool): Bool {
                            this.cgData.authorizeDoublons = b;
                            return b;
                        };
                        var var1038: ((Bool) -> Void);
                        var1038 = var1037;
                        this.createToggleWidget(get12, desc, cgDataAuthorizeDoublons, var1038).disableAchievement(); }
                    if (this.user.itemMeta.hasUnlockedItem("ShopCategories")) {
                        var get13: String;
                        get13 = Lang.t.get("Utiliser les anciennes catégories pour les magasins.", null);
                        var var1053: String;
                        var1053 = GetText.inlineL113(Lang.t, "Les magasins vous laisserons choisir le type d'objet à vendre plutôt que leur couleur.", null);
                        var cgDataOldShopCategories: Bool;
                        cgDataOldShopCategories = this.cgData.oldShopCategories;
                        var var1056: ((Bool) -> Bool);
                        var1056 = function(b: Bool): Bool {
                            this.cgData.oldShopCategories = b;
                            return b;
                        };
                        var var1057: ((Bool) -> Void);
                        var1057 = var1056;
                        this.createToggleWidget(get13, var1053, cgDataOldShopCategories, var1057);
                    } else {
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en terminant la recherche \"::researchName::\".", { _researchName: Lang.t.get((cast Data.item.byId.get("ShopCategories") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).name, null) }), __anon_36635);
                            var v03: Null<Float>;
                            var rpGuiKey2 = "op_paddingLeftMain";
                            v03 = (cast Data.gui.byId.get(rpGuiKey2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v03 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey2;
                            }
                            var var1088: Float;
                            var1088 = cast(v03, Float) * 0.01;
                            var padding = var1088 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                    }
                    { var from=1; var last=4; while(from<last) { var i=from++;
                            if (this.user.itemMeta.f_getUnlockedLootRatio(i) > 0.0) {
                                var langT3: GetText;
                                langT3 = Lang.t;
                                var var1105: String;
                                var1105 = GetText.inlineL113(langT3, "Pourcentage des objets trouvés de qualité ::q::", { _q: Lang.getRawItemUpgradeSuffix(i,false) });
                                var langT4: GetText;
                                langT4 = Lang.t;
                                var var1110: String;
                                var1110 = GetText.inlineL113(langT4, "Maximum basé sur votre sauvegarde actuelle", null);
                                var var1119: Bool;
                                var1119 = this.cgData.prctForge[i - 1] >= 0.0;
                                var var1140: Float;
                                if (this.cgData.prctForge[i-1] >= 0.0) {
                                    var1140 = this.cgData.prctForge[i - 1] * 100.0;
                                } else {
                                    var1140 = this.user.itemMeta.f_getUnlockedLootRatio(i) * 100.0;
                                }
                                var var1145: Int;
                                var1145 = Std.int(var1140);
                                var f_getUnlockedLootRatio2: Float;
                                f_getUnlockedLootRatio2 = this.user.itemMeta.f_getUnlockedLootRatio(i);
                                var high = f_getUnlockedLootRatio2 * 100.0;
                                this.createSliderWidget(var1105,var1110,var1119,var1145,0,Std.int(high),5,function(v:Int):Float {
                                    return this.cgData.prctForge[i-1] = (v == -1 ? v : v / 100.0);
                                });
                            }
                        }
                    } if (this.user.br_numGot() >= 1) {
                        var var1157: String;
                        var1157 = GetText.inlineL113(Lang.t, "Désactiver les Armes Légendaires", null);
                        var cgDataLegendariesDisabled: Bool;
                        var desc:String = null;                     cgDataLegendariesDisabled = this.cgData.legendariesDisabled;
                        var var1161: ((Bool) -> Bool);
                        var1161 = function(b: Bool): Bool {
                            this.cgData.legendariesDisabled = b;
                            return b;
                        };
                        var var1162: ((Bool) -> Void);
                        var1162 = var1161;
                        this.createToggleWidget(var1157, desc, cgDataLegendariesDisabled, var1162);
                        var var1168: String;
                        var1168 = GetText.inlineL113(Lang.t, "Désactiver la Forge Mineure", null);
                        var cgDataForgeUndergroundDisabled: Bool;
                        var desc:String = null;                     cgDataForgeUndergroundDisabled = this.cgData.forgeUndergroundDisabled;
                        var var1172: ((Bool) -> Bool);
                        var1172 = function(b: Bool): Bool {
                            this.cgData.forgeUndergroundDisabled = b;
                            return b;
                        };
                        var var1173: ((Bool) -> Void);
                        var1173 = var1172;
                        this.createToggleWidget(var1168, desc, cgDataForgeUndergroundDisabled, var1173);
                        var get14: String;
                        get14 = Lang.t.get("Fontaine de soin permanente", null);
                        var var1184: String;
                        var1184 = GetText.inlineL113(Lang.t, "La fontaine de soin sera toujours disponible dans les parties de difficulté \"::diff::\" et plus.", { _diff: Lang.getDifficultyName(1) });
                        var cgDataUnlockFountain: Bool;
                        cgDataUnlockFountain = this.cgData.unlockFountain;
                        var var1187: ((Bool) -> Bool);
                        var1187 = function(b: Bool): Bool {
                            this.cgData.unlockFountain = b;
                            return b;
                        };
                        var var1188: ((Bool) -> Void);
                        var1188 = var1187;
                        this.createToggleWidget(get14, var1184, cgDataUnlockFountain, var1188).disableAchievement();
                    } else {
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(0) }), __anon_36641);
                            var v04: Null<Float>;
                            var rpGuiKey3 = "op_paddingLeftMain";
                            v04 = (cast Data.gui.byId.get(rpGuiKey3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v04 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey3;
                            }
                            var var1212: Float;
                            var1212 = cast(v04, Float) * 0.01;
                            var padding = var1212 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(0) }), __anon_36642);
                            var v05: Null<Float>;
                            var rpGuiKey4 = "op_paddingLeftMain";
                            v05 = (cast Data.gui.byId.get(rpGuiKey4) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v05 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey4;
                            }
                            var var1242: Float;
                            var1242 = cast(v05, Float) * 0.01;
                            var padding = var1242 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(0) }), __anon_36643);
                            var v06: Null<Float>;
                            var rpGuiKey5 = "op_paddingLeftMain";
                            v06 = (cast Data.gui.byId.get(rpGuiKey5) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v06 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey5;
                            }
                            var var1272: Float;
                            var1272 = cast(v06, Float) * 0.01;
                            var padding = var1272 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                    }
                    if (this.user.br_numGot() >= 2) {
                        var var1285: String;
                        var1285 = GetText.inlineL113(Lang.t, "Curses left you at 1hp instead of killing you", null);
                        var var1290: String;
                        var1290 = GetText.inlineL113(Lang.t, "Curses won't kill you in a single hit", null);
                        var cgDataCurseHitOnePercent: Bool;
                        cgDataCurseHitOnePercent = this.cgData.curseHitOnePercent;
                        var var1293: ((Bool) -> Bool);
                        var1293 = function(b: Bool): Bool {
                            this.cgData.curseHitOnePercent = b;
                            return b;
                        };
                        var var1294: ((Bool) -> Void);
                        var1294 = var1293;
                        this.createToggleWidget(var1285, var1290, cgDataCurseHitOnePercent, var1294).disableAchievement();
                        var get15: String;
                        get15 = Lang.t.get("Munitions illimitées", null);
                        var cgDataUnlimitedAmmo: Bool;
                        var desc:String = null;                     cgDataUnlimitedAmmo = this.cgData.unlimitedAmmo;
                        var var1304: ((Bool) -> Bool);
                        var1304 = function(b: Bool): Bool {
                            this.cgData.unlimitedAmmo = b;
                            return b;
                        };
                        var var1305: ((Bool) -> Void);
                        var1305 = var1304;
                        this.createToggleWidget(get15, desc, cgDataUnlimitedAmmo, var1305).disableAchievement();
                        var var1311: String;
                        var1311 = GetText.inlineL113(Lang.t, "Désactiver les Équipements Payants", null);
                        var var1316: String;
                        var1316 = GetText.inlineL113(Lang.t, "Magasins, objets derrière portes dorées.", null);
                        var cgDataChargedObjectDisabled: Bool;
                        cgDataChargedObjectDisabled = this.cgData.chargedObjectDisabled;
                        var var1319: ((Bool) -> Bool);
                        var1319 = function(b: Bool): Bool {
                            this.cgData.chargedObjectDisabled = b;
                            return b;
                        };
                        var var1320: ((Bool) -> Void);
                        var1320 = var1319;
                        this.createToggleWidget(var1311, var1316, cgDataChargedObjectDisabled, var1320);
                        var var1326: String;
                        var1326 = GetText.inlineL113(Lang.t, "Désactiver les Équipements Gratuits", null);
                        var var1331: String;
                        var1331 = GetText.inlineL113(Lang.t, "Objets au sol, coffres normaux et maudits, salle de lore, et autels.", null);
                        var cgDataFreeObjectDisabled: Bool;
                        cgDataFreeObjectDisabled = this.cgData.freeObjectDisabled;
                        var var1334: ((Bool) -> Bool);
                        var1334 = function(b: Bool): Bool {
                            this.cgData.freeObjectDisabled = b;
                            return b;
                        };
                        var var1335: ((Bool) -> Void);
                        var1335 = var1334;
                        this.createToggleWidget(var1326, var1331, cgDataFreeObjectDisabled, var1335);
                    } else {
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(1) }), __anon_36648);
                            var v07: Null<Float>;
                            var rpGuiKey6 = "op_paddingLeftMain";
                            v07 = (cast Data.gui.byId.get(rpGuiKey6) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v07 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey6;
                            }
                            var var1359: Float;
                            var1359 = cast(v07, Float) * 0.01;
                            var padding = var1359 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(1) }), __anon_36649);
                            var v08: Null<Float>;
                            var rpGuiKey7 = "op_paddingLeftMain";
                            v08 = (cast Data.gui.byId.get(rpGuiKey7) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v08 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey7;
                            }
                            var var1389: Float;
                            var1389 = cast(v08, Float) * 0.01;
                            var padding = var1389 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(1) }), __anon_36650);
                            var v09: Null<Float>;
                            var rpGuiKey8 = "op_paddingLeftMain";
                            v09 = (cast Data.gui.byId.get(rpGuiKey8) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v09 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey8;
                            }
                            var var1419: Float;
                            var1419 = cast(v09, Float) * 0.01;
                            var padding = var1419 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(1) }), __anon_36651);
                            var v010: Null<Float>;
                            var rpGuiKey9 = "op_paddingLeftMain";
                            v010 = (cast Data.gui.byId.get(rpGuiKey9) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v010 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey9;
                            }
                            var var1449: Float;
                            var1449 = cast(v010, Float) * 0.01;
                            var padding = var1449 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                    }
                    if (this.user.br_numGot() >= 3) {
                        var var1462: String;
                        var1462 = GetText.inlineL113(Lang.t, "Désactiver les Modificateurs", null);
                        var cgDataAffixesDisabled: Bool;
                        var desc:String = null;                     cgDataAffixesDisabled = this.cgData.affixesDisabled;
                        var var1466: ((Bool) -> Bool);
                        var1466 = function(b: Bool): Bool {
                            this.cgData.affixesDisabled = b;
                            return b;
                        };
                        var var1467: ((Bool) -> Void);
                        var1467 = var1466;
                        this.createToggleWidget(var1462, desc, cgDataAffixesDisabled, var1467);
                        var var1473: String;
                        var1473 = GetText.inlineL113(Lang.t, "Désactiver Protection Anti-OneShot", null);
                        var cgDataOneShotProtectionDisabled: Bool;
                        var desc:String = null;                     cgDataOneShotProtectionDisabled = this.cgData.oneShotProtectionDisabled;
                        var var1477: ((Bool) -> Bool);
                        var1477 = function(b: Bool): Bool {
                            this.cgData.oneShotProtectionDisabled = b;
                            return b;
                        };
                        var var1478: ((Bool) -> Void);
                        var1478 = var1477;
                        this.createToggleWidget(var1473, desc, cgDataOneShotProtectionDisabled, var1478);
                        var var1484: String;
                        var1484 = GetText.inlineL113(Lang.t, "Désactiver Mutations", null);
                        var cgDataPerkDisabled: Bool;
                        var desc:String = null;                     cgDataPerkDisabled = this.cgData.perkDisabled;
                        var var1488: ((Bool) -> Bool);
                        var1488 = function(b: Bool): Bool {
                            this.cgData.perkDisabled = b;
                            return b;
                        };
                        var var1489: ((Bool) -> Void);
                        var1489 = var1488;
                        this.createToggleWidget(var1484, desc, cgDataPerkDisabled, var1489);
                    } else {
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(2) }), __anon_36655);
                            var v011: Null<Float>;
                            var rpGuiKey10 = "op_paddingLeftMain";
                            v011 = (cast Data.gui.byId.get(rpGuiKey10) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v011 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey10;
                            }
                            var var1513: Float;
                            var1513 = cast(v011, Float) * 0.01;
                            var padding = var1513 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(2) }), __anon_36656);
                            var v012: Null<Float>;
                            var rpGuiKey11 = "op_paddingLeftMain";
                            v012 = (cast Data.gui.byId.get(rpGuiKey11) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v012 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey11;
                            }
                            var var1543: Float;
                            var1543 = cast(v012, Float) * 0.01;
                            var padding = var1543 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                        {                     cgw = this.createButtonWidget(Lang.t.untranslated("???"), GetText.inlineL113(Lang.t, "Débloquez cette option en finissant le jeu en difficulté \"::diff::\".", { _diff: Lang.getDifficultyName(2) }), __anon_36657);
                            var v013: Null<Float>;
                            var rpGuiKey12 = "op_paddingLeftMain";
                            v013 = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                            if (v013 == null) {
                                throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                            }
                            var var1573: Float;
                            var1573 = cast(v013, Float) * 0.01;
                            var padding = var1573 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 1.5; cgw.set_paddingLeft(Std.int(padding)); }
                    }
                    this.createSimpleText(null, GetText.inlineL113(Lang.t, "Modificateurs de l'Infection", null));
                    var get16: String;
                    get16 = Lang.t.get("Enable malaise", null);
                    var var1598: String;
                    var1598 = GetText.inlineL113(Lang.t, "This impacts all difficulties except \"Hell\".", null);
                    var cgDataHasInfectionForEasyDifficulties: Bool;
                    cgDataHasInfectionForEasyDifficulties = this.cgData.hasInfectionForEasyDifficulties;
                    var var1601: ((Bool) -> Bool);
                    var1601 = function(b: Bool): Bool {
                        this.cgData.hasInfectionForEasyDifficulties = b;
                        return b;
                    };
                    var var1602: ((Bool) -> Void);
                    var1602 = var1601;
                    this.createToggleWidget(get16, var1598, cgDataHasInfectionForEasyDifficulties, var1602);
                    var get17: String;
                    get17 = Lang.t.get("Désactiver le malaise", null);
                    var var1613: String;
                    var1613 = GetText.inlineL113(Lang.t, "This only impacts \"Hell\" difficulty.", null);
                    var cgDataHasInfection: Bool;
                    cgDataHasInfection = !this.cgData.hasInfection;
                    var var1617: ((Bool) -> Bool);
                    var1617 = function(b: Bool): Bool {
                        var value = !b; this.cgData.hasInfection = value;
                        return value;
                    };
                    var var1618: ((Bool) -> Void);
                    var1618 = var1617;
                    this.createToggleWidget(get17, var1613, cgDataHasInfection, var1618).disableAchievement();
                    var get18: String;
                    get18 = Lang.t.get("La potion ne soigne plus l'infection", null);
                    var cgDataPotionHealInfectionDisabled: Bool;
                    var desc:String = null;                 cgDataPotionHealInfectionDisabled = this.cgData.potionHealInfectionDisabled;
                    var var1628: ((Bool) -> Bool);
                    var1628 = function(b: Bool): Bool {
                        this.cgData.potionHealInfectionDisabled = b;
                        return b;
                    };
                    var var1629: ((Bool) -> Void);
                    var1629 = var1628;
                    this.createToggleWidget(get18, desc, cgDataPotionHealInfectionDisabled, var1629).disableAchievement();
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
                        var gpCanBeUsedInCustom2: Bool;
                        gpCanBeUsedInCustom2 = CustomGameData.gpCanBeUsedInCustom(e);
                        if (!gpCanBeUsedInCustom2) {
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
                        var var1712: ((Bool) -> Bool);
                        var1712 = function(b: Bool): Bool {
                            this.cgData.useCustomBindings = b;
                            return b;
                        };
                        var var1713: ((Bool) -> Void);
                        var1713 = var1712;
                        this.createToggleWidget(get20, desc, cgDataUseCustomBindings, var1713).disableAchievement();
                        var get21: String;
                        get21 = Lang.t.get("Manette", null);
                        var desc:String = null;                     var var1721: (Void -> Void) = ((() -> new Options(null, OptionsSection.S_Gamepad, true)) == null ? null : () -> new Options(null, OptionsSection.S_Gamepad, true));
                        this.createButtonWidget(get21, desc, var1721);
                        var var1727: String;
                        var1727 = GetText.inlineL113(Lang.t, "Clavier - Souris", null);
                        var desc:String = null;                     var var1730: (Void -> Void) = ((() -> new Options(null, OptionsSection.S_Keyboard, true)) == null ? null : () -> new Options(null, OptionsSection.S_Keyboard, true));
                        this.createButtonWidget(var1727, desc, var1730);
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
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        this.widgets.push(cgw);
        if (pr_ != null) {
            var zzSmooth3: Null<Bool> = null;
            var bmp: HSprite = new HSprite(Assets.ui, (this.cgData.getPreset() == pr_ ? "radioButtonOn" : "radioButtonOff"), 0, null);
            if (cgw != null) {
                cgw.addChild(bmp);
            }
            var bmpPivot: SpritePivot = bmp.pivot;
            bmpPivot.centerFactorX = 0.0;
            bmpPivot.centerFactorY = 0.0;
            bmpPivot.usingFactor = true;
            bmpPivot.isUndefined = false;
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
        text.maxWidthWanted = Std.int((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.6);
        text.onResize();
        var var79: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        subText.maxWidthWanted = Std.int(var79 * 0.6);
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
                    var var101: Bool;
                    var rtInputAction146: Int = 20;
                    if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                        var parent2: tool.Controller = controller2.parent;
                        if (!parent2.padIsPressed(parent2.get_bindings().padA[rtInputAction146]) && !parent2.padIsPressed(parent2.get_bindings().padB[rtInputAction146]) && !parent2.padIsPressed(parent2.get_bindings().padC[rtInputAction146])) {
                            var var67: Int = parent2.get_bindings().primary[rtInputAction146];
                            var var75: Bool = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var67 < 0 ? false : hxd.Key.isPressed(var67));
                            var var19: Bool;
                            if (!var75) {
                                var var79: Int = parent2.get_bindings().secondary[rtInputAction146];
                                if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var79 < 0) {
                                    var19 = false;
                                } else {
                                    var19 = hxd.Key.isPressed(var79);
                                }
                            } else {
                                var19 = true;
                            }
                            if (!var19) {
                                var var91: Int = parent2.get_bindings().third[rtInputAction146];
                                var101 = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var91 < 0 ? false : hxd.Key.isPressed(var91));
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
                        this.customPresetNameCache[(cast(slotCustom, Int) : Int) - 1] = this.cgData.customName;
                        this.cgData.save(slotCustom);
                        this.cgData.setPreset(pr_);
                        this.redraw();
                        this.flash();
                    } else {
                        var controller3: tool.Controller.ControllerAccess = this.controller;
                        var var197: Bool;
                        var rtInputAction2640: Int = 21;
                        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                            var parent3: tool.Controller = controller3.parent;
                            if (!parent3.padIsPressed(parent3.get_bindings().padA[rtInputAction2640]) && !parent3.padIsPressed(parent3.get_bindings().padB[rtInputAction2640]) && !parent3.padIsPressed(parent3.get_bindings().padC[rtInputAction2640])) {
                                var var160: Int = parent3.get_bindings().primary[rtInputAction2640];
                                var var170: Bool = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var160 < 0 ? false : hxd.Key.isPressed(var160));
                                var var183: Bool;
                                if (!var170) {
                                    var var174: Int = parent3.get_bindings().secondary[rtInputAction2640];
                                    if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var174 < 0) {
                                        var183 = false;
                                    } else {
                                        var183 = hxd.Key.isPressed(var174);
                                    }
                                } else {
                                    var183 = true;
                                }
                                if (!var183) {
                                    var var187: Int = parent3.get_bindings().third[rtInputAction2640];
                                    var197 = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var187 < 0 ? false : hxd.Key.isPressed(var187));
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
                            var var202: String;
                            var202 = GetText.inlineL113(Lang.t, "Quel nom pour cette présélection personnalisée ?", null);
                            var var207: String;
                            var207 = GetText.inlineL113(Lang.t, "Laissez le champ vide pour réinitialiser le nom.", null);
                            var ti: TextInput;
                            ti = new TextInput(this, var202, var207, this.cgData.customName, function(slotCustom_: String) {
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
        flow.set_verticalAlign(h2d.FlowAlign.Middle);
        var v02: Null<Float> = (cast Data.gui.byId.get("op_paddingLeftMain") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "op_paddingLeftMain";
        }
        var var41: Float = cast(v02, Float) * 0.01;
        var var44: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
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
        var var56: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        text.maxWidthWanted = Std.int(var56 * 0.75);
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
        var var34: Float = cast(v02, Float) * 0.01;
        var var36: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        cgw.set_paddingLeft(Std.int(var34 * var36));
        var subFlow: h2d.Flow = new h2d.Flow(cgw);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        subFlow.set_paddingLeft(Std.int(this.get_pixelScale() * 24.0));
        var text: Text = Assets.makeText(str, null, true, subFlow);
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        var var60: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        text.maxWidthWanted = Std.int(var60 * 0.75);
        text.onResize();
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), false, subFlow);
            var var75: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            st.maxWidthWanted = Std.int(var75 * 0.75);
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
        cgw.set_verticalAlign(h2d.FlowAlign.Middle);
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
        var zzSmooth5: Null<Bool> = null;
        var zzParent1: h2d.Object<Dynamic> = null;
        if (var48 == null) {
            var48 = 0.0;
        }
        if (var47 == null) {
            var47 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite2);
        }
        var pivot5: SpritePivot = hSprite2.pivot;
        pivot5.centerFactorX = cast(var47, Float);
        pivot5.centerFactorY = cast(var48, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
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
        var zzSmooth6: Null<Bool> = null;
        var zzParent2: h2d.Object<Dynamic> = null;
        if (var55 == null) {
            var55 = 0.0;
        }
        if (var148 == null) {
            var148 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (zzParent2 != null) {
            zzParent2.addChild(hSprite3);
        }
        var pivot6: SpritePivot = hSprite3.pivot;
        pivot6.centerFactorX = cast(var148, Float);
        pivot6.centerFactorY = cast(var55, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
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
        var curNum: Int = value;
        var nums: Array<h2d.Bitmap> = ([] : Array<h2d.Bitmap>);
        iconFlow.set_visible(isEnable);
        text.set_textColor((cgw.isEnable ? 16777215 : 7829367));
        for (i in 0...tiles.length) {
            var bitmap: h2d.Bitmap = new h2d.Bitmap(tiles[i], iconFlow);
            var pixelScale4: Float = this.get_pixelScale();
            bitmap.posChanged = true;
            bitmap.scaleX = pixelScale4;
            bitmap.posChanged = true;
            bitmap.scaleY = pixelScale4;
            nums.push(bitmap);
            var inter: h2d.Interactive = new h2d.Interactive(bitmap.tile.width, bitmap.tile.height, bitmap, null);
            inter.onClick = function(rtLiftedArg0: hxd.Event): Void {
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
                statusIcon.posChanged = true;
                statusIcon.scaleX = pixelScale5;
                statusIcon.posChanged = true;
                statusIcon.scaleY = pixelScale5;
                iconFlow.getProperties(statusIcon).set_isAbsolute(true);
                var x2: Float = nums[i].x;
                var y2: Float = nums[i].y;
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
        {
            var rpLib: libs.heaps.slib.AnimManager.SpriteLib = null;
            var var3: String = (cgw.isEnable ? "checkOn" : "checkOff");
            var rpFrame = 0;
            if (rpLib != null) {
                if (rpLib.pages == null || rpLib.pages.length == 0) {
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
            if (var3 != null && var3 != bmp.groupName) {
                bmp.groupName = var3;
            }
            if (!bmp.destroyed && bmp.lib != null && bmp.groupName != null) {

                var lib3: libs.heaps.slib.AnimManager.SpriteLib = bmp.lib;
                var groupName2: String = bmp.groupName;
                var var54: libs.heaps.slib.SpriteLib.LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                bmp.group = var54;
                var lib2: libs.heaps.slib.AnimManager.SpriteLib = bmp.lib;
                var groupName3: String = bmp.groupName;
                var var56: libs.heaps.slib.SpriteLib.LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                bmp.frameData = (var56 == null ? null : var56.frames[rpFrame]);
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
        var var131: Bool = controller2.isPressedDir(11);
        if (var131) {
            if (!cgw.isEnable) {
                cgw.set_isEnable(true);
            } else {
                var var140: Int = curNum;
                if (var140 > 0) {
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
        var var273: Bool = controller3.isPressedDir(13);
        if (var273) {
            if (!cgw.isEnable) {
                cgw.set_isEnable(true);
            } else {
                var var283: Int = curNum;
                if (var283 < userMetaValue) {
                    var var291: Int = curNum;
                    if (nums.length - 1 >= var291) {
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
        cgw.getGlobalY = function(rtLiftedArg0: h2d.Object<Dynamic>): Float {
            return rtLiftedArg0.globalToLocal(cgw.localToGlobal(null)).y + bmp.y;
        };
        return cgw;
    }

    public function createToggleWidget(str: String, subStr: String, isEnable: Bool, onUpdateValue: ((Bool) -> Void)): Pkg_ui_CustomGame_CGWidget {
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, isEnable, this.mainFlow);
        var zzSmooth8: Null<Bool> = null;
        var bmp: HSprite = new HSprite(Assets.ui, (isEnable ? "checkOn" : "checkOff"), 0, null);
        if (cgw != null) {
            cgw.addChild(bmp);
        }
        var bmpPivot: SpritePivot = bmp.pivot;
        bmpPivot.centerFactorX = 0.0;
        bmpPivot.centerFactorY = 0.0;
        bmpPivot.usingFactor = true;
        bmpPivot.isUndefined = false;
        if (zzSmooth8 != null) {
            bmp.smooth = zzSmooth8;
        }
        {
            var pixelScale: Float = this.get_pixelScale();
            bmp.posChanged = true;
            bmp.scaleX = pixelScale;
            bmp.posChanged = true;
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
                    var pivot2: SpritePivot;
                    pivot2 = bmp.pivot;
                    pivot2.centerFactorX = bmp.lib.defaultCenterX;
                    pivot2.centerFactorY = centerY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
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
                var var54: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                bmp.group = var54;
                var lib2: SpriteLib = bmp.lib;
                var groupName3: String = bmp.groupName;
                var var56: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                bmp.frameData = (var56 == null ? null : var56.frames[frame]);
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
        var zzSmooth9: Null<Bool> = null;
        var bmp: HSprite = new HSprite(Assets.ui, (isEnable ? "radioButtonOn" : "radioButtonOff"), 0);
        if (cgw != null) {
            cgw.addChild(bmp);
        }
        var bmpPivot: SpritePivot = bmp.pivot;
        bmpPivot.centerFactorX = 0.0;
        bmpPivot.centerFactorY = 0.0;
        bmpPivot.usingFactor = true;
        bmpPivot.isUndefined = false;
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
        bmp.posChanged = true;
        bmp.scaleX = pixelScale;
        bmp.posChanged = true;
        bmp.scaleY = pixelScale;
        var subFlow: h2d.Flow = new h2d.Flow(cgw);
        subFlow.set_isVertical(true);
        subFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var text: Text = Assets.makeText(str, null, true, subFlow);
        var var89: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var91: Float = var89 * 0.4;
        var var92: Int = Std.int(var91);
        subFlow.getProperties(text).minWidth = var92;
        if (subStr != null) {
            var st: Text = Assets.makeText(subStr, Text.COLORS.get("ST"), false, subFlow);
            { var var100: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var var103: Float = var100 * 0.4;
            var var104: Int = Std.int(var103);
            subFlow.getProperties(st).minWidth = var104; }
            var var42: Int = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            if (var42 > 0) {
                var42 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var42 = hxd.Window.getInstance().get_width();
            }
            var rpMaxSt: Float = Std.int(var42 * 0.75);
            st.maxWidthWanted = rpMaxSt;
            st.onResize();
        }
        cgw.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        var box: UIBox = UIBox.drawBoxMain(50.0 * this.get_pixelScale(), 10.0 * this.get_pixelScale(), 0, 0, 856613, null);
        cgw.addChild(box);
        var var127: Null<Int> = 0;
        var var50: Null<Float> = 0.5;
        var var51: Null<Float> = 0.5;
        var zzSmooth11: Null<Bool> = null;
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
        valueText.set_text(Std.string(v));
        var updatePos: (Void -> Void) = () -> {
            v = v < min ? min : v > max ? max : v;
        if (cgw.isEnable) {
            onUpdateValue(v);
        } else {
            onUpdateValue(-1);
        }
        var string2: String = Std.string(v);
        valueText.set_text(string2);
        var var83: Float = box.x + (box.wid + Std.int(box.padH * box.get_pixelScale()) * 2) * (v / max);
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
        var lib2: SpriteLib;
        var groupName3: String;
        var var24: LibGroup;
        var var93: HSprite;
        var var94: FrameData;
        var lastPage2: Int;
        var frameData2: FrameData;
        cgw.set_isEnable(!cgw.isEnable);
        {
            var rpLib: libs.heaps.slib.AnimManager.SpriteLib = null;
            var var6: String = (cgw.isEnable ? "checkOn" : "checkOff");
            var rpFrame = 0;
            if (rpLib != null) {
                if (rpLib.pages == null || rpLib.pages.length == 0) {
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
            if (var6 != null && var6 != bmp.groupName) {
                bmp.groupName = var6;
            }
            if (!bmp.destroyed && bmp.lib != null && bmp.groupName != null) {

                var lib3: libs.heaps.slib.AnimManager.SpriteLib = bmp.lib;
                var groupName2: String = bmp.groupName;
                var var54: libs.heaps.slib.SpriteLib.LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                bmp.group = var54;
                var lib2: libs.heaps.slib.AnimManager.SpriteLib = bmp.lib;
                var groupName3: String = bmp.groupName;
                var var56: libs.heaps.slib.SpriteLib.LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                bmp.frameData = (var56 == null ? null : var56.frames[rpFrame]);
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
        var var86: LibGroup;
        var var86: Bool;
        if (!cgw.isEnable) {
            return;
        }
        var var138: Bool;
        if (v < max) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var var132: Bool = controller2.isDownDir(13);
            var138 = var132 && !this.cd.fastCheck.exists(272629760);
        } else {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var138 = controller4.isPressedDir(13);
        }
        if (var138) {
            v = v + step;
            var cd3: Cooldown = this.cd;
            var cd2: Cooldown = this.cd;
            cd3._setCd(272629760, (this.cd.fastCheck.exists(276824064) ? 0.06 : 0.2) * cd2.baseFps, false, null);
            var cd4: Cooldown = this.cd;
            cd4._setCd(276824064, 0.3 * this.cd.baseFps, false, null);
            updatePos();
        }
        var var466: Bool;
        if (v > min) {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var var458: Bool = controller5.isDownDir(11);
            var466 = var458 && !this.cd.fastCheck.exists(272629760);
        } else {
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var466 = controller6.isPressedDir(11);
        }
        if (var466) {
            v = v - step;
            var cd5: Cooldown = this.cd;
            var cd6: Cooldown = this.cd;
            cd5._setCd(272629760, (this.cd.fastCheck.exists(276824064) ? 0.06 : 0.2) * cd6.baseFps, false, null);
            var cd7: Cooldown = this.cd;
            cd7._setCd(276824064, 0.3 * this.cd.baseFps, false, null);
            updatePos();
        }
        var controller7: tool.Controller.ControllerAccess = this.controller;
        var var788: Bool = controller7.isDownDir(13);
        var var891: Bool;
        if (!var788) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var var888: Bool = controller3.isDownDir(11);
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
        var mouseIsDown: Bool = false;
        inter.onMove = function(rtLiftedArg0: hxd.Event): Void {
            var var6: Bool = mouseIsDown;
            if (var6) {
                var var27: Int = Std.int(rtLiftedArg0.relX / 50.0 * (max - min) / step) * step;
                v = min + var27;
                updatePos();
            }
        };
        inter.onPush = function(rtLiftedArg0: hxd.Event): Void {
            var var25: Int = Std.int(rtLiftedArg0.relX / 50.0 * (max - min) / step) * step;
            v = min + var25;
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
        var var34: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        wrapper.set_maxWidth(var34);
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
        var var37: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        wrapper.set_maxWidth(var37);
        wrapper.isItem = true;
        this.widgets.push(wrapper);
        var metas: Array<String> = ["RandomCC", "RandomBow", "RandomShield", "ShopRerolls", "ShopCategories", "PokebombUnlock", "ArmoryUnlock", "ExploKey"];
        var var20: ((String, String) -> Int) = (a, b) -> (this.user.itemMeta.hasUnlockedItem(a) && !this.user.itemMeta.hasUnlockedItem(b) ? -1 : 1);
        metas.sort(var20);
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
        var var50: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        wrapper.set_maxWidth(var50);
        wrapper.isItem = true;
        this.widgets.push(wrapper);
        var groupItems: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }> = (cast Data.item.all : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>).copy();
        var var23: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }> = ([] : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
        var all = groupItems;
        for (var27 in all) {
            var var34: Bool;
            if (var27.group == group) {
                var var26: Array<{ var tag: String; }>;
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
        groupItems.sort(function(a: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }, b: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Int {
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
        var var1: Array<String> = ([] : Array<String>);
        var captured = groupItems;
        for (var9 in captured) {
            var1.push(var9.id);
        }
        new CustomItemManager(this, null, var1);
        return;
    };
    }

    public function createItemWrapper(group: Int): Void {
        var groupName: Text = this.createSimpleText(null, Lang.getGroupName(group, true));
        var items: Array<Pkg_ui_CustomGame_CGWidget> = ([] : Array<Pkg_ui_CustomGame_CGWidget>);
        var wrapper: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, this.mainFlow);
        wrapper.set_multiline(true);
        wrapper.set_horizontalSpacing(wrapper.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0)));
        var var49: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        wrapper.set_maxWidth(var49);
        wrapper.isItem = true;
        this.widgets.push(wrapper);
        var all: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }> = (cast Data.item.all : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>).copy();
        all.sort(function(a: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }, b: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Int {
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
                var var71: Int;
                var71 = Std.int(this.get_pixelScale() * 24.0);
                wrapper.getProperties(iw).minWidth = var71;
                items.push(iw);
            }
        }
        wrapper.reflow();
        wrapper.onValidate = function(): Void { new CustomItemManager(this, group, null); };
    }

    public function createItemWidget(id: String, parent: h2d.Object<Dynamic>): Pkg_ui_CustomGame_CGWidget {
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, true, parent);
        cgw.set_paddingLeft(0);
        cgw.isItem = true;
        var isLocked: Bool = !this.user.itemMeta.hasUnlockedItem(id);
        var bmp: h2d.Drawable;
        if (isLocked) {
            var zzSmooth12: Null<Bool> = null;
            var hSprite: HSprite = new HSprite(Assets.ui, "locked", 0, null);
            if (cgw != null) {
                cgw.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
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
        cgw.onBeforeReflow = function(): Void {
            var scale: Float = this.get_pixelScale();
            bmp.posChanged = true;
            bmp.scaleX = scale;
            bmp.posChanged = true;
            bmp.scaleY = scale;
            bmp.alpha = (this.cgData.itemIsLocked(id) && !isLocked) ? 0.2 : 1.0;
        };
        cgw.set_enableInteractive(false);
        cgw.reflow();
        return cgw;
    }

    public function createNumberWidget(str: String, subStr: String, value: Int, numDigit: Int, isEnable: Bool, onUpdateValue: ((Int) -> Void)): Pkg_ui_CustomGame_CGWidget {
        var cgw: Pkg_ui_CustomGame_CGWidget = new Pkg_ui_CustomGame_CGWidget(this, isEnable, this.mainFlow);
        cgw.set_verticalAlign(h2d.FlowAlign.Top);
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
        bmp.posChanged = true;
        bmp.scaleX = pixelScale;
        bmp.posChanged = true;
        bmp.scaleY = pixelScale;
        var mainFlow: h2d.Flow = new h2d.Flow(cgw);
        mainFlow.set_isVertical(true);
        mainFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var var114: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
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
        var curNum: Int = 0;
        var sel: h2d.TileGroup.ScaleGrid = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        numFlow.addChild(sel);
        numFlow.getProperties(sel).set_isAbsolute(true);
        sel.set_width(Std.int(this.get_pixelScale() * 12.0));
        sel.set_height(Std.int(this.get_pixelScale() * 19.0));
        sel.set_visible(false);
        var var57: Null<Float> = 0.5;
        var var58: Null<Float> = 0.5;
        var zzSmooth14: Null<Bool> = null;
        var zzParent3: h2d.Object<Dynamic> = null;
        if (var58 == null) {
            var58 = 0.0;
        }
        if (var57 == null) {
            var57 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (zzParent3 != null) {
            zzParent3.addChild(hSprite2);
        }
        var pivot5: SpritePivot = hSprite2.pivot;
        pivot5.centerFactorX = cast(var57, Float);
        pivot5.centerFactorY = cast(var58, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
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
        var zzSmooth15: Null<Bool> = null;
        var zzParent4: h2d.Object<Dynamic> = null;
        if (var66 == null) {
            var66 = 0.0;
        }
        if (var196 == null) {
            var196 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (zzParent4 != null) {
            zzParent4.addChild(hSprite3);
        }
        var pivot6: SpritePivot = hSprite3.pivot;
        pivot6.centerFactorX = cast(var196, Float);
        pivot6.centerFactorY = cast(var66, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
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
            var nText: Text = new Text(numFlow, true, null);
            var var76: Int = Std.int(this.get_pixelScale() * 8.0);
            numFlow.getProperties(nText).minWidth = var76;
            nText.set_textAlign(h2d.Align.Center);
            nText.set_text(valueText.charAt(i));
            nums.push(nText);
            var inter: h2d.Interactive = new h2d.Interactive(nText.maxWidthWanted, nText.get_textHeight(), nText, null);
            inter.onClick = function(rtLiftedArg0: hxd.Event): Void {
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
        var var250: String = (isEnable ? (str : LocaleString).add(Lang.t.untranslated(" : ")) : str);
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
        {
            var rpLib: libs.heaps.slib.AnimManager.SpriteLib = null;
            var var3: String = (cgw.isEnable ? "checkOn" : "checkOff");
            var rpFrame = 0;
            if (rpLib != null) {
                if (rpLib.pages == null || rpLib.pages.length == 0) {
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
            if (var3 != null && var3 != bmp.groupName) {
                bmp.groupName = var3;
            }
            if (!bmp.destroyed && bmp.lib != null && bmp.groupName != null) {

                var lib3: libs.heaps.slib.AnimManager.SpriteLib = bmp.lib;
                var groupName2: String = bmp.groupName;
                var var54: libs.heaps.slib.SpriteLib.LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                bmp.group = var54;
                var lib2: libs.heaps.slib.AnimManager.SpriteLib = bmp.lib;
                var groupName3: String = bmp.groupName;
                var var56: libs.heaps.slib.SpriteLib.LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                bmp.frameData = (var56 == null ? null : var56.frames[rpFrame]);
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
            var var148: Int = getNum();
            onUpdateValue(var148);
        }
        var var156: String;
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
        var pivot4: Bool;
        var var187: Int;
        var var196: Bool;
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
            var var128: Bool = controller2.isPressed(20);
            var var230: Bool;
            if (!var128) {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                var230 = controller3.isPressedDir(11);
            } else {
                var230 = true;
            }
            var var333: Bool;
            if (!var230) {
                var controller7: tool.Controller.ControllerAccess = this.controller;
                var333 = controller7.isPressedDir(13);
            } else {
                var333 = true;
            }
            if (var333) {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                var var436: Bool = controller8.isPressedDir(11);
                curNum = var436 ? nums.length - 1 : 0;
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
                var var464: Int = 48 + i;
                var var507: Bool;
                    if ((!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer) && (controller9.parent.mode & tool.Controller.ENABLE_KEY == 0 || var464 < 0 ? false : hxd.Key.isPressed(var464))) || { var var485 = this.controller; var var487 = 96 + i; (!var485.manualLock && !var485.parent.isLocked && (var485.parent.exclusiveId == null || var485.parent.exclusiveId == var485.id) && !(Sys.time() < var485.parent.suspendTimer) && (var485.parent.mode & tool.Controller.ENABLE_KEY == 0 || var487 < 0 ? false : hxd.Key.isPressed(var487))); }) { var507 = true; } else { var507 = false; }
                    if (var507) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                    var var513: Int = curNum;
                    var string2: String = Std.string(i);
                    nums[var513].set_text(string2);
                    var var525: Int = curNum;
                    if (var525 < nums.length - 1) {
                        curNum++;
                    } else {
                        this.waitingForSeed = !this.waitingForSeed;
                        var visible3: Bool = sel.set_visible(false);
                        var visible4: Bool = upArrow.set_visible(visible3);
                        downArrow.set_visible(visible4);
                        var var551: Int = getNum();
                        onUpdateValue(var551);
                        curNum = 0;
                        indexOf3 = this.widgets.indexOf(cgw, null);
                        this.select(indexOf3);
                        numFlow.set_visible(true);
                    }
                }
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var var668: Bool = controller10.isPressedDir(11);
            if (var668) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                curNum--;
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var var789: Bool = controller11.isPressedDir(13);
            if (var789) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                curNum++;
            }
            var var812: Int = curNum;
            if (var812 >= nums.length) {
                curNum = 0;
            }
            var var828: Int = curNum;
            if (var828 < 0) {
                curNum = nums.length - 1;
            }
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var943: Bool = controller4.isPressedDir(10);
            var var34: Null<Int>;
            if (var943) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                n = Std.parseInt(nums[curNum].text);
                n++;
                    if (n > 9) n = 0;
                    var var976: Int = curNum;
                var string3: String = Std.string(n);
                nums[var976].set_text(string3);
            }
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var var1087: Bool = controller5.isPressedDir(12);
            if (var1087) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                n = Std.parseInt(nums[curNum].text);
                n--;
                    if (n < 0) n = 9;
                    var var1121: Int = curNum;
                var string4: String = Std.string(n);
                nums[var1121].set_text(string4);
            }
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var var1211: Bool = controller6.isPressed(16);
            if (var1211) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                this.waitingForSeed = !this.waitingForSeed;
                var visible5: Bool = sel.set_visible(false);
                var visible6: Bool = upArrow.set_visible(visible5);
                downArrow.set_visible(visible6);
                var var1236: Int = getNum();
                onUpdateValue(var1236);
                curNum = 0;
                var indexOf4: Int = this.widgets.indexOf(cgw, null);
                this.select(indexOf4);
                numFlow.set_visible(true);
            }
        }
        var var1272: Float = nums[curNum].x - Std.int(this.get_pixelScale() * 6.0);
        var var1290: Float = nums[curNum].y - Std.int(this.get_pixelScale() * 2.0);
        sel.posChanged = true;
        sel.x = var1272;
        sel.posChanged = true;
        sel.y = var1290;
        var x2: Float = nums[curNum].x;
        var y2: Float = nums[curNum].y;
        var var1332: Text = nums[curNum];
        var var1358: Float = y2 + (Std.int(var1332.get_textHeight() * var1332.scaleY) >> 1) - Std.int(this.get_pixelScale() * 15.0) + Math.cos(this.ftime / 10.0) * 3.0;
        upArrow.posChanged = true;
        upArrow.x = x2;
        upArrow.posChanged = true;
        upArrow.y = var1358;
        var x3: Float = nums[curNum].x;
        var y3: Float = nums[curNum].y;
        var var1400: Text = nums[curNum];
        var var1427: Float = y3 + (Std.int(var1400.get_textHeight() * var1400.scaleY) >> 1) + Std.int(this.get_pixelScale() * 15.0) - Math.cos(this.ftime / 10.0) * 3.0;
        downArrow.posChanged = true;
        downArrow.x = x3;
        downArrow.posChanged = true;
        downArrow.y = var1427;
        return;
    };
        downArrow.set_visible(upArrow.set_visible(sel.set_visible(this.waitingForSeed)));
        var var98: (Void -> Bool) = () -> cgw.set_isEnable(!cgw.isEnable);
        var var255: (Void -> Void);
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
        var items = (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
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
        var items = (cast Data.item.all : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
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
        var items = (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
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
        var items = (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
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
        var items = (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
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
        var var34: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        fl.posChanged = true;
        fl.scaleX = var34;
        var var41: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fl.posChanged = true;
        fl.scaleY = var41;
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
                var var124: Float;
                var124 = curY + this.widgets[this.curWidgetId].get_outerHeight();
                if (this.mask.height * 0.75 < var124) {
                    var mainFlow2: h2d.Flow;
                    mainFlow2 = this.mainFlow;
                    var var141: Float;
                    var141 = this.mask.height - this.mainFlow.get_outerHeight() - Std.int(this.get_pixelScale() * 5.0);
                    var var167: Float;
                    var167 = -(this.mainFlow.globalToLocal(this.widgets[this.curWidgetId].localToGlobal(null)).y + this.widgets[this.curWidgetId].get_outerHeight() - this.mask.height * 0.75);
                    mainFlow2.posChanged = true;
                    var var169: Float = (var167 < var141 ? var141 : var167);
                    mainFlow2.y = var169;
                } else {
                    if (curY < this.mask.height * 0.25) {
                        var mainFlow3: h2d.Flow;
                        mainFlow3 = this.mainFlow;
                        var var181: Float;
                        var181 = Std.int(this.get_pixelScale() * 5.0);
                        var var199: Float;
                        var199 = -(this.mainFlow.globalToLocal(this.widgets[this.curWidgetId].localToGlobal(null)).y - this.mask.height * 0.25);
                        mainFlow3.posChanged = true;
                        var var201: Float = (var181 < var199 ? var181 : var199);
                        mainFlow3.y = var201;
                    }
                }
                if (this.curWidgetId == 0) {
                    var mainFlow4: h2d.Flow;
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
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.sliderScroller.x; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.x = cast(_setV, Float);
    }, null, boxScrollerX + (wid2 + Std.int(var88) * 2 >> 1), 200.0);
        var tw3: Tweenie = this.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller3: UIBox = this.boxScroller;
        var var110: Int = boxScroller3.hei + Std.int(boxScroller3.padV * boxScroller3.get_pixelScale()) * 2;
        var var118: Float = -(this.mainFlow.y / (this.mainFlow.get_outerHeight() - this.mask.height));
        _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    }, null, boxScrollerY + var110 * (var118 < 0.0 ? 0.0 : (var118 > 1.0 ? 1.0 : var118)), 200.0);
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
        var var74: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg4: BG = this.bg;
        var var9: String = (bg4.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v02: Null<Float> = (cast Data.gui.byId.get(var9) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + var9;
        }
        var process2: Process = bg4.process;
        var var81: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg2: BG = this.bg;
        var var84: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v03: Null<Float> = (cast Data.gui.byId.get(var84) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + var84;
        }
        var process3: Process = bg2.process;
        this.mask.height = (Std.int(((var74 - cast(v02, Float) * 0.01 * var81) - (cast(v03, Float) * 0.01) * ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()))))) - (Std.int(this.get_pixelScale() * 10.0));
        {
            var mask2: h2d.Mask = this.mask;
            var bg3: BG = this.bg;
            var var114: String = (bg3.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v04: Null<Float> = (cast Data.gui.byId.get(var114) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + var114;
            }
            var process4: Process = bg3.process;
            var var135: Float = cast(v04, Float) * 0.01 * ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())) + Std.int((this.get_pixelScale() * 5.0));
            mask2.posChanged = true;
            mask2.y = var135;
        }
        var inter2: h2d.Interactive = this.inter;
        inter2.width = this.mask.width;
        var inter3: h2d.Interactive = this.inter;
        inter3.height = this.mask.height;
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
        var var157: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var title2: Text = this.title;
        var var167: Int = Std.int(var157 - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
        var titleX: Float = var167;
        title3.posChanged = true;
        title3.x = titleX;
        {
            var title4: Text = this.title;
            var bg5: BG = this.bg;
            var var173: String = (bg5.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v05: Null<Float> = (cast Data.gui.byId.get(var173) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + var173;
            }
            var process5: Process = bg5.process;
            var var187: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var title5: Text = this.title;
            var var201: Float = cast(v05, Float) * 0.01 * var187 - Std.int((title5.get_textHeight() * title5.scaleY));
            var titleY: Float = var201 * 0.5;
            title4.posChanged = true;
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
            var var240: Int = Std.int((cast(v06, Float) * 0.01) * ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())));
            var boxScroller3: UIBox = this.boxScroller;
            var var248: Int = var240 - (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2);
            var var252: Int = Std.int(this.get_pixelScale() * 20.0);
            var boxX: Float = var248 - var252;
            boxScroller2.posChanged = true;
            boxScroller2.x = boxX;
            boxScroller2.posChanged = true;
            boxScroller2.y = this.mask.height * 0.05;
        }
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
        var58[0] = cast { acts: [11, 13], label: ((this.waitingForSeed ? Lang.t.get("Choisir", null) : Lang.t.get("Modifier", null))), cond: function(): Bool {
        if (!this.waitingForSeed) {
            if (this.widgets[this.curWidgetId] != null) {
                if (this.widgets[this.curWidgetId].isSlider) {
                    return this.widgets[this.curWidgetId].isEnable;
                }
            }
        }
        return false;
    } };
        var58[1] = cast { acts: [10, 12], label: Lang.t.get("Modifier", null), cond: () -> this.waitingForSeed };
        var58[2] = cast { acts: [22], label: (this.curPage == CGPage.CGPresets ? Lang.t.get("Alternate binding profile || Alt binding label", null) : (this.curPage == CGPage.CGItems ? Lang.t.get("Présélection", null) : (this.curPage == CGPage.CGDetails ? Lang.t.get("Équipement", null) : Lang.t.get("Options avancées", null)))), cond: () -> !this.waitingForSeed && this.curPage != CGPage.CGMain };
        var58[3] = cast { acts: [23], label: (this.curPage == CGPage.CGPresets ? Lang.t.get("Équipement", null) : (this.curPage == CGPage.CGItems ? Lang.t.get("Options avancées", null) : (this.curPage == CGPage.CGDetails ? Lang.t.get("Alternate binding profile || Alt binding label 2", null) : Lang.t.get("Présélection", null)))), cond: () -> !this.waitingForSeed && this.curPage != CGPage.CGMain };
        var58[4] = cast { acts: [14], label: Lang.t.get("Activer", null), cond: () -> !this.waitingForSeed && this.curPage != CGPage.CGMain };
        var58[5] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: () -> this.curPage == CGPage.CGMain };
        var58[6] = cast { acts: [20], label: ((this.curPage == CGPage.CGPresets ? Lang.t.get("Enregistrer", null) : Lang.t.get("Modifier", null))), cond: function(): Bool {
        if (!this.waitingForSeed) {
            if (this.widgets[this.curWidgetId] != null) {
                if (this.widgets[this.curWidgetId].isEnable) {
                    return this.widgets[this.curWidgetId].hasAlt;
                }
            }
        }
        return false;
    } };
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
        var58[8] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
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
        super.update();
        if (this.controller != null && !this.waitingForSeed) {
            var var155: Bool;
            if (this.curWidgetId < this.widgets.length - 1) {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                var var150: Bool = controller6.isDownDir(12);
                var155 = var150 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                var155 = controller7.isPressedDir(12);
            }
            if (var155) {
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
            var var465: Bool;
            if (this.curWidgetId > 0) {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                var var458: Bool = controller8.isDownDir(10);
                var465 = var458 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller9: tool.Controller.ControllerAccess;
                controller9 = this.controller;
                var465 = controller9.isPressedDir(10);
            }
            if (var465) {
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
            var var784: Bool = controller10.isDownDir(12);
            var var886: Bool;
            if (!var784) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var var883: Bool = controller2.isDownDir(10);
                var886 = !var883;
            } else {
                var886 = false;
            }
            if (var886) {
                var cd6: Cooldown;
                cd6 = this.cd;
                for (var893 in cd6.cdList) {
                    if (var893.k == 218103808) {
                        var cdList2: Array<CdInst>;
                        cdList2 = cast cd6.cdList;
                        cdList2.remove(var893);
                        var893.frames = 0.0;
                        var893.cb = null;
                        cd6.fastCheck.remove(var893.k);
                        break;
                    }
                }
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var var982: Bool = controller11.isPressed(14);
            if (var982) {
                if (this.curPage == CGPage.CGMain || this.curPage == CGPage.CGPresets || this.curPage == CGPage.CGItems) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                } else {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click4.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                }
                this.widgets[this.curWidgetId].onValidate();
            } else {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var var1091: Bool = controller3.isPressed(23);
                if (var1091 && this.curPage != CGPage.CGMain) {
                    var var1098: Int;
                    var1098 = Type.enumIndex(this.curPage);
                    var var1099: CGPage;
                    var var1100: Int;
                    var var1101: CGPage;
                    var var1103: Int;
                    var var1104: CGPage;
                    var var1106: Int;
                    var var1107: CGPage;
                    var var1109: Int;
                    switch (var1098) {
                        case 0:
                        case 1:
                            var var1099 = CGPage.CGItems;
                            this.curPage = var1099;
                            this.curWidgetId = (var1099 == CGPage.CGMain ? this.curWidgetIdMain : 0);
                            this.onResize();
                        case 2:
                            var var1101 = CGPage.CGDetails;
                            this.curPage = var1101;
                            this.curWidgetId = (var1101 == CGPage.CGMain ? this.curWidgetIdMain : 0);
                            this.onResize();
                        case 3:
                            var var1104 = CGPage.CGBindings;
                            this.curPage = var1104;
                            this.curWidgetId = (var1104 == CGPage.CGMain ? this.curWidgetIdMain : 0);
                            this.onResize();
                        case 4:
                            var var1107 = CGPage.CGPresets;
                            this.curPage = var1107;
                            this.curWidgetId = (var1107 == CGPage.CGMain ? this.curWidgetIdMain : 0);
                            this.onResize();
                    }
                    this.curWidgetId = 0;
                    this.onResize();
                } else {
                    var controller4: tool.Controller.ControllerAccess;
                    controller4 = this.controller;
                    var var1188: Bool = controller4.isPressed(22);
                    if (var1188 && this.curPage != CGPage.CGMain) {
                        var var1195: Int;
                        var1195 = Type.enumIndex(this.curPage);
                        var var1196: CGPage;
                        var var1198: Int;
                        var var1199: CGPage;
                        var var1201: Int;
                        var var1202: CGPage;
                        var var1204: Int;
                        var var1205: CGPage;
                        var var1207: Int;
                        switch (var1195) {
                            case 0:
                            case 1:
                                var var1196 = CGPage.CGBindings;
                                this.curPage = var1196;
                                this.curWidgetId = (var1196 == CGPage.CGMain ? this.curWidgetIdMain : 0);
                                this.onResize();
                            case 2:
                                var var1199 = CGPage.CGPresets;
                                this.curPage = var1199;
                                this.curWidgetId = (var1199 == CGPage.CGMain ? this.curWidgetIdMain : 0);
                                this.onResize();
                            case 3:
                                var var1202 = CGPage.CGItems;
                                this.curPage = var1202;
                                this.curWidgetId = (var1202 == CGPage.CGMain ? this.curWidgetIdMain : 0);
                                this.onResize();
                            case 4:
                                var var1205 = CGPage.CGDetails;
                                this.curPage = var1205;
                                this.curWidgetId = (var1205 == CGPage.CGMain ? this.curWidgetIdMain : 0);
                                this.onResize();
                        }
                        this.curWidgetId = 0;
                        this.onResize();
                    } else {
                        var controller5: tool.Controller.ControllerAccess;
                        controller5 = this.controller;
                        var var1286: Bool = controller5.isPressed(16);
                        if (var1286) {
                            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                            var var1300: Int;
                            var1300 = Type.enumIndex(this.curPage);
                            if (var1300 == 0) {
                                this.close(false);
                            } else {
                                var var1303: CGPage;
                                var1303 = CGPage.CGMain;
                                this.curPage = var1303;
                                var var1305: Int = (var1303 == CGPage.CGMain ? this.curWidgetIdMain : 0);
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
        var var3: String = (var1 == null ? null : Std.string(var1));
        var var4: String = (var2 == null ? null : Std.string(var2));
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
        var cgDataPrctForge: Array<Float> = (switch (arg0) { case __ClosureCtx_23812.Ctx(__param, _): __param; }).cgData.prctForge;
        var var12: Int = (switch (arg0) { case __ClosureCtx_23812.Ctx(_, __param): __param; }) - 1;
        var var7: Float = (i == -1 ? i : i / 100.0);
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
        var controller2: tool.Controller.ControllerAccess = (switch (pr_) { case __ClosureCtx_23828.Ctx(_, _, __param): __param; }).controller;
        var var101: Bool;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[20]) && !parent2.padIsPressed(parent2.get_bindings().padB[20]) && !parent2.padIsPressed(parent2.get_bindings().padC[20])) {
                var var67: Int;
                var67 = parent2.get_bindings().primary[20];
                var var75: Bool = (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var67 >= 0 ? hxd.Key.isPressed(var67) : false);
                var var19: Bool;
                if (!var75) {
                    var var79: Int;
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
                    var var91: Int;
                    var91 = parent2.get_bindings().third[20];
                    var var21: Bool = (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var91 >= 0 ? hxd.Key.isPressed(var91) : false);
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
            var var197: Bool;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                var parent3: tool.Controller;
                parent3 = controller3.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[21]) && !parent3.padIsPressed(parent3.get_bindings().padB[21]) && !parent3.padIsPressed(parent3.get_bindings().padC[21])) {
                    var var160: Int;
                    var160 = parent3.get_bindings().primary[21];
                    var var170: Bool = (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var160 >= 0 ? hxd.Key.isPressed(var160) : false);
                    var var183: Bool;
                    if (!var170) {
                        var var174: Int;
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
                        var var187: Int;
                        var187 = parent3.get_bindings().third[21];
                        var var28: Bool = (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var187 >= 0 ? hxd.Key.isPressed(var187) : false);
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
                var var202: String;
                var202 = GetText.inlineL113(Lang.t, "Quel nom pour cette présélection personnalisée ?", null);
                var var207: String;
                var207 = GetText.inlineL113(Lang.t, "Laissez le champ vide pour réinitialiser le nom.", null);
                var ti: TextInput;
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
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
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
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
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
