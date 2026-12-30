// This file has been completely decompiled.
package ui;

import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import ui.UIBox;
import ui.icon.Icon;

import libs.Process as Pkg_libs_Process;
import libs.misc.TType;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.TierSelect.TierInfo as Pkg_ui_TierSelect_TierInfo;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_24360;
enum __ClosureCtx_24352 {
    Ctx(arg0: Int, arg1: Float, arg2: Array<Float>, arg3: Array<Int>, arg4: Array<Int>, arg5: Array<Float>, arg6: TierInfo);
}

class TierInfo {
    public var hero: en.Hero;
    public var wrapper: h2d.Layers;
    public var box: UIBox;
    public var fName: h2d.Flow;
    public var wid: Int;
    public var hei: Int;
    public var ii: tool.InventItem;
    public var tier: String;
    public var inter: h2d.Interactive;
    public var brutIncrease: Int;
    public var tactIncrease: Int;
    public var survIncrease: Int;
    public var scroll: HSprite;
    public var mainInfo: Text;
    public var descInfo: Text;

    public function new(parent: h2d.Flow, hero: en.Hero, wid: Int, hei: Int, ii: tool.InventItem, mainTier: String) {
        var var2548: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var2572: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var icon: Icon;
        this.survIncrease = 1;
        this.tactIncrease = 1;
        this.brutIncrease = 1;
        this.hero = hero;
        this.wid = wid;
        this.hei = hei;
        this.ii = ii;
        this.tier = mainTier;
        this.wrapper = new h2d.Layers(parent);
        var wrapper2: h2d.Layers = this.wrapper;
        this.box = UIBox.drawBoxMain(wid, hei, 0, 0, 0, null);
        this.box.alpha = 0.25;
        this.wrapper.addChild(this.box);
        var outlineColor: Int = 6052956;
        if (ii == null) {
            outlineColor = 2109002;
        } else {
            if (this.tier != null) {
                outlineColor = Main.ME.options.getTierColor(this.tier);
            }
        }
        var outlineBox: UIBox = UIBox.drawBoxOutline(wid, hei, 0, 0, outlineColor, null);
        this.wrapper.addChild(outlineBox);
        this.fName = new h2d.Flow(this.wrapper);
        this.fName.set_minWidth(this.fName.set_maxWidth(wid));
        this.fName.set_horizontalSpacing(Std.int(this.get_pixelScale() * 2.0));
        this.fName.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.fName.set_verticalAlign(h2d.FlowAlign.Middle);
        {
            var fName2: h2d.Flow = this.fName;
            var var22: Int = Std.int(this.get_pixelScale() * 5.0);
            fName2.set_paddingTop(var22);
            fName2.set_paddingBottom(var22);
        }
        var iiKind: tool.InventItemKind = ii.kind;
        var var33: String;
        switch (iiKind) {
            case Weapon(enumParam2643):
                var33 = enumParam2643;
            case Active(enumParam2644):
                var33 = enumParam2644;
            case Talisman(enumParam2645):
                var33 = enumParam2645;
            case BagItem(enumParam2646):
                var33 = enumParam2646;
            case __D_Passive:
                var33 = null;
            case Consumable(enumParam2647):
                var33 = enumParam2647;
            case PreciousLoot(enumParam2648):
                var33 = enumParam2648;
            case Meta(enumParam2649):
                var33 = enumParam2649;
            case Perk(enumParam2650):
                var33 = enumParam2650;
            case Skin(enumParam2651):
                var33 = enumParam2651;
            case Head(enumParam2652):
                var33 = enumParam2652;
            case Aspect(enumParam2653):
                var33 = enumParam2653;
            case BossRushStatueUnlock(enumParam2654):
                var33 = enumParam2654;
        }
        var iconWeapon: Icon = Icon.createItemIcon(var33, this.fName);
        var pixelScale: Float = this.get_pixelScale();
        iconWeapon.posChanged = true;
        iconWeapon.scaleX = pixelScale;
        iconWeapon.posChanged = true;
        iconWeapon.scaleY = pixelScale;
        var nameText: Text = new Text(this.fName, true, null);
        var tier3: String = this.tier;
        var rpShortName:Bool = false;
        var var49: String;
        var t: Text;
        var var34:String;
        if (ii.hasAffix("Legendary")) {
            var langT: GetText = Lang.t;
            var iiKind2: tool.InventItemKind = ii.kind;
            switch (iiKind2) {
                case Weapon(_):
                    var onlyName: String = ii.getOnlyName(rpShortName);
                    if (ii.hasLevels()) {
                        var49 = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        var49 = "";
                    }
                    var49 = (onlyName : LocaleString).add(var49);
                case Active(_):
                    var onlyName2: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    var49 = (onlyName2 : LocaleString).add(suffixText);
                case Talisman(_):
                    var onlyName3: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    var49 = (onlyName3 : LocaleString).add(suffixText);
                case BagItem(_):
                    var onlyName4: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    var49 = (onlyName4 : LocaleString).add(suffixText);
                case __D_Passive:
                    var49 = "";
                case Consumable(_):
                    var onlyName5: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    var49 = (onlyName5 : LocaleString).add(suffixText);
                case PreciousLoot(_):
                    var onlyName6: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    var49 = (onlyName6 : LocaleString).add(suffixText);
                case Meta(_):
                    var onlyName7: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    var49 = (onlyName7 : LocaleString).add(suffixText);
                case Perk(_):
                    var onlyName8: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    var49 = (onlyName8 : LocaleString).add(suffixText);
                case Skin(_):
                    var onlyName9: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    var49 = (onlyName9 : LocaleString).add(suffixText);
                case Head(_):
                    var onlyName10: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    var49 = (onlyName10 : LocaleString).add(suffixText);
                case Aspect(_):
                    var onlyName11: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    var49 = (onlyName11 : LocaleString).add(suffixText);
                case BossRushStatueUnlock(_):
                    var onlyName12: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    var49 = (onlyName12 : LocaleString).add(suffixText);
            }
            var34 = langT.untranslated("{" + var49 + "@LE}");
        } else {
            var var50: String;
            if (ii.hasAffix("Colorless")) {
                var langT2: GetText = Lang.t;
                var iiKind3: tool.InventItemKind = ii.kind;
                switch (iiKind3) {
                    case Weapon(_):
                        var onlyName13: String = ii.getOnlyName(rpShortName);
                        if (ii.hasLevels()) {
                            var50 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var50 = "";
                        }
                        var50 = (onlyName13 : LocaleString).add(var50);
                    case Active(_):
                        var onlyName14: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var50 = (onlyName14 : LocaleString).add(suffixText);
                    case Talisman(_):
                        var onlyName15: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var50 = (onlyName15 : LocaleString).add(suffixText);
                    case BagItem(_):
                        var onlyName16: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var50 = (onlyName16 : LocaleString).add(suffixText);
                    case __D_Passive:
                        var50 = "";
                    case Consumable(_):
                        var onlyName17: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var50 = (onlyName17 : LocaleString).add(suffixText);
                    case PreciousLoot(_):
                        var onlyName18: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var50 = (onlyName18 : LocaleString).add(suffixText);
                    case Meta(_):
                        var onlyName19: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var50 = (onlyName19 : LocaleString).add(suffixText);
                    case Perk(_):
                        var onlyName20: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var50 = (onlyName20 : LocaleString).add(suffixText);
                    case Skin(_):
                        var onlyName21: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var50 = (onlyName21 : LocaleString).add(suffixText);
                    case Head(_):
                        var onlyName22: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var50 = (onlyName22 : LocaleString).add(suffixText);
                    case Aspect(_):
                        var onlyName23: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var50 = (onlyName23 : LocaleString).add(suffixText);
                    case BossRushStatueUnlock(_):
                        var onlyName24: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var50 = (onlyName24 : LocaleString).add(suffixText);
                }
                var49 = "@CL}";
                var34 = langT2.untranslated("{" + var50 + var49);
            } else {
                var var83: Bool;
                if (tier3 == null) {
                    if (ii._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iiKind4: tool.InventItemKind = ii.kind;
                        switch (iiKind4) {
                            case Weapon(var538):
                                var50 = var538;
                                var49 = var538;
                            case Active(var539):
                                var50 = var539;
                                var49 = var539;
                            case Talisman(var540):
                                var50 = var540;
                                var49 = var540;
                            case BagItem(var541):
                                var50 = var541;
                                var49 = var541;
                            case __D_Passive:
                                var49 = null;
                            case Consumable(var543):
                                var50 = var543;
                                var49 = var543;
                            case PreciousLoot(var544):
                                var50 = var544;
                                var49 = var544;
                            case Meta(var545):
                                var50 = var545;
                                var49 = var545;
                            case Perk(var546):
                                var50 = var546;
                                var49 = var546;
                            case Skin(var547):
                                var50 = var547;
                                var49 = var547;
                            case Head(var548):
                                var50 = var548;
                                var49 = var548;
                            case Aspect(var549):
                                var50 = var549;
                                var49 = var549;
                            case BossRushStatueUnlock(var550):
                                var50 = var550;
                                var49 = var550;
                        }
                        ii._itemData = dataItem.byId.get(var49);
                    }
                    var83 = ii._itemData.tier1 != (var49 = null);
                } else {
                    var83 = false;
                }
                if (var83) {
                    if (ii._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iiKind5: tool.InventItemKind = ii.kind;
                        switch (iiKind5) {
                            case Weapon(var558):
                                var50 = var558;
                                var49 = var558;
                            case Active(var559):
                                var50 = var559;
                                var49 = var559;
                            case Talisman(var560):
                                var50 = var560;
                                var49 = var560;
                            case BagItem(var561):
                                var50 = var561;
                                var49 = var561;
                            case __D_Passive:
                                var49 = null;
                            case Consumable(var563):
                                var50 = var563;
                                var49 = var563;
                            case PreciousLoot(var564):
                                var50 = var564;
                                var49 = var564;
                            case Meta(var565):
                                var50 = var565;
                                var49 = var565;
                            case Perk(var566):
                                var50 = var566;
                                var49 = var566;
                            case Skin(var567):
                                var50 = var567;
                                var49 = var567;
                            case Head(var568):
                                var50 = var568;
                                var49 = var568;
                            case Aspect(var569):
                                var50 = var569;
                                var49 = var569;
                            case BossRushStatueUnlock(var570):
                                var50 = var570;
                                var49 = var570;
                        }
                        ii._itemData = dataItem2.byId.get(var49);
                    }
                    var tier12: String = ii._itemData.tier1;
                    var rpNested:Bool = false;
                    var var51: String;
                    if (ii.hasAffix("Legendary")) {
                        var langT3: GetText = Lang.t;
                        var iiKind6: tool.InventItemKind = ii.kind;
                        switch (iiKind6) {
                            case Weapon(_):
                                var onlyName25: String = ii.getOnlyName(rpNested);
                                if (ii.hasLevels()) {
                                    var51 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var51 = "";
                                }
                                var51 = (onlyName25 : LocaleString).add(var51);
                            case Active(_):
                                var onlyName26: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var51 = (onlyName26 : LocaleString).add(suffixText);
                            case Talisman(_):
                                var onlyName27: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var51 = (onlyName27 : LocaleString).add(suffixText);
                            case BagItem(_):
                                var onlyName28: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var51 = (onlyName28 : LocaleString).add(suffixText);
                            case __D_Passive:
                                var51 = "";
                            case Consumable(_):
                                var onlyName29: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var51 = (onlyName29 : LocaleString).add(suffixText);
                            case PreciousLoot(_):
                                var onlyName30: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var51 = (onlyName30 : LocaleString).add(suffixText);
                            case Meta(_):
                                var onlyName31: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var51 = (onlyName31 : LocaleString).add(suffixText);
                            case Perk(_):
                                var onlyName32: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var51 = (onlyName32 : LocaleString).add(suffixText);
                            case Skin(_):
                                var onlyName33: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var51 = (onlyName33 : LocaleString).add(suffixText);
                            case Head(_):
                                var onlyName34: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var51 = (onlyName34 : LocaleString).add(suffixText);
                            case Aspect(_):
                                var onlyName35: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var51 = (onlyName35 : LocaleString).add(suffixText);
                            case BossRushStatueUnlock(_):
                                var onlyName36: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var51 = (onlyName36 : LocaleString).add(suffixText);
                        }
                        var49 = langT3.untranslated("{" + var51 + "@LE}");
                        var34 = var49;
                    } else {
                        if (ii.hasAffix("Colorless")) {
                            var langT4: GetText = Lang.t;
                            var iiKind7: tool.InventItemKind = ii.kind;
                            switch (iiKind7) {
                                case Weapon(_):
                                    var onlyName37: String = ii.getOnlyName(rpNested);
                                    if (ii.hasLevels()) {
                                        var51 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var51 = "";
                                    }
                                    var51 = (onlyName37 : LocaleString).add(var51);
                                case Active(_):
                                    var onlyName38: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var51 = (onlyName38 : LocaleString).add(suffixText);
                                case Talisman(_):
                                    var onlyName39: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var51 = (onlyName39 : LocaleString).add(suffixText);
                                case BagItem(_):
                                    var onlyName40: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var51 = (onlyName40 : LocaleString).add(suffixText);
                                case __D_Passive:
                                    var51 = "";
                                case Consumable(_):
                                    var onlyName41: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var51 = (onlyName41 : LocaleString).add(suffixText);
                                case PreciousLoot(_):
                                    var onlyName42: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var51 = (onlyName42 : LocaleString).add(suffixText);
                                case Meta(_):
                                    var onlyName43: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var51 = (onlyName43 : LocaleString).add(suffixText);
                                case Perk(_):
                                    var onlyName44: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var51 = (onlyName44 : LocaleString).add(suffixText);
                                case Skin(_):
                                    var onlyName45: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var51 = (onlyName45 : LocaleString).add(suffixText);
                                case Head(_):
                                    var onlyName46: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var51 = (onlyName46 : LocaleString).add(suffixText);
                                case Aspect(_):
                                    var onlyName47: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var51 = (onlyName47 : LocaleString).add(suffixText);
                                case BossRushStatueUnlock(_):
                                    var onlyName48: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var51 = (onlyName48 : LocaleString).add(suffixText);
                            }
                            var49 = langT4.untranslated("{" + var51 + "@CL}");
                            var34 = var49;
                        } else {
                            var var110: Bool;
                            if (tier12 == null) {
                                if (ii._itemData == null) {
                                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var iiKind8: tool.InventItemKind = ii.kind;
                                    switch (iiKind8) {
                                        case Weapon(var813):
                                            var51 = var813;
                                            var50 = var813;
                                        case Active(var814):
                                            var51 = var814;
                                            var50 = var814;
                                        case Talisman(var815):
                                            var51 = var815;
                                            var50 = var815;
                                        case BagItem(var816):
                                            var51 = var816;
                                            var50 = var816;
                                        case __D_Passive:
                                            var50 = null;
                                        case Consumable(var818):
                                            var51 = var818;
                                            var50 = var818;
                                        case PreciousLoot(var819):
                                            var51 = var819;
                                            var50 = var819;
                                        case Meta(var820):
                                            var51 = var820;
                                            var50 = var820;
                                        case Perk(var821):
                                            var51 = var821;
                                            var50 = var821;
                                        case Skin(var822):
                                            var51 = var822;
                                            var50 = var822;
                                        case Head(var823):
                                            var51 = var823;
                                            var50 = var823;
                                        case Aspect(var824):
                                            var51 = var824;
                                            var50 = var824;
                                        case BossRushStatueUnlock(var825):
                                            var51 = var825;
                                            var50 = var825;
                                    }
                                    ii._itemData = dataItem3.byId.get(var50);
                                }
                                var110 = ii._itemData.tier1 != (var50 = null);
                            } else {
                                var110 = false;
                            }
                            if (var110) {
                                if (ii._itemData == null) {
                                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var iiKind9: tool.InventItemKind = ii.kind;
                                    switch (iiKind9) {
                                        case Weapon(enumParam2655):
                                            var50 = enumParam2655;
                                        case Active(enumParam2656):
                                            var50 = enumParam2656;
                                        case Talisman(enumParam2657):
                                            var50 = enumParam2657;
                                        case BagItem(enumParam2658):
                                            var50 = enumParam2658;
                                        case __D_Passive:
                                            var50 = null;
                                        case Consumable(enumParam2659):
                                            var50 = enumParam2659;
                                        case PreciousLoot(enumParam2660):
                                            var50 = enumParam2660;
                                        case Meta(enumParam2661):
                                            var50 = enumParam2661;
                                        case Perk(enumParam2662):
                                            var50 = enumParam2662;
                                        case Skin(enumParam2663):
                                            var50 = enumParam2663;
                                        case Head(enumParam2664):
                                            var50 = enumParam2664;
                                        case Aspect(enumParam2665):
                                            var50 = enumParam2665;
                                        case BossRushStatueUnlock(enumParam2666):
                                            var50 = enumParam2666;
                                    }
                                    ii._itemData = dataItem4.byId.get(var50);
                                }
                                var49 = ii.getHtmlName(ii._itemData.tier1);
                                var34 = var49;
                            } else {
                                if (tier12 == "Brutality") {
                                    var langT5: GetText = Lang.t;
                                    var iiKind10: tool.InventItemKind = ii.kind;
                                    switch (iiKind10) {
                                        case Weapon(_):
                                            var onlyName49: String = ii.getOnlyName(rpNested);
                                            if (ii.hasLevels()) {
                                                var51 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var51 = "";
                                            }
                                            var51 = (onlyName49 : LocaleString).add(var51);
                                        case Active(_):
                                            var onlyName50: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var51 = (onlyName50 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName51: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var51 = (onlyName51 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName52: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var51 = (onlyName52 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            var51 = "";
                                        case Consumable(_):
                                            var onlyName53: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var51 = (onlyName53 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName54: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var51 = (onlyName54 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName55: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var51 = (onlyName55 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName56: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var51 = (onlyName56 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName57: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var51 = (onlyName57 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName58: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var51 = (onlyName58 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName59: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var51 = (onlyName59 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName60: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var51 = (onlyName60 : LocaleString).add(suffixText);
                                    }
                                    var49 = langT5.untranslated("{" + var51 + "@BR}");
                                    var34 = var49;
                                } else {
                                    if (tier12 == "Tactic") {
                                        var langT6: GetText = Lang.t;
                                        var iiKind11: tool.InventItemKind = ii.kind;
                                        switch (iiKind11) {
                                            case Weapon(_):
                                                var onlyName61: String = ii.getOnlyName(rpNested);
                                                if (ii.hasLevels()) {
                                                    var51 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var51 = "";
                                                }
                                                var51 = (onlyName61 : LocaleString).add(var51);
                                            case Active(_):
                                                var onlyName62: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var51 = (onlyName62 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName63: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var51 = (onlyName63 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName64: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var51 = (onlyName64 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                var51 = "";
                                            case Consumable(_):
                                                var onlyName65: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var51 = (onlyName65 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName66: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var51 = (onlyName66 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName67: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var51 = (onlyName67 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName68: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var51 = (onlyName68 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName69: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var51 = (onlyName69 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName70: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var51 = (onlyName70 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName71: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var51 = (onlyName71 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName72: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var51 = (onlyName72 : LocaleString).add(suffixText);
                                        }
                                        var49 = langT6.untranslated("{" + var51 + "@TA}");
                                        var34 = var49;
                                    } else {
                                        var49 = tier12;
                                        if (tier12 == "Survival") {
                                            var langT7: GetText = Lang.t;
                                            var iiKind12: tool.InventItemKind = ii.kind;
                                            switch (iiKind12) {
                                                case Weapon(_):
                                                    var onlyName73: String = ii.getOnlyName(rpNested);
                                                    if (ii.hasLevels()) {
                                                        var51 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var51 = "";
                                                    }
                                                    var51 = (onlyName73 : LocaleString).add(var51);
                                                case Active(_):
                                                    var onlyName74: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var51 = (onlyName74 : LocaleString).add(suffixText);
                                                case Talisman(_):
                                                    var onlyName75: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var51 = (onlyName75 : LocaleString).add(suffixText);
                                                case BagItem(_):
                                                    var onlyName76: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var51 = (onlyName76 : LocaleString).add(suffixText);
                                                case __D_Passive:
                                                    var51 = "";
                                                case Consumable(_):
                                                    var onlyName77: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var51 = (onlyName77 : LocaleString).add(suffixText);
                                                case PreciousLoot(_):
                                                    var onlyName78: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var51 = (onlyName78 : LocaleString).add(suffixText);
                                                case Meta(_):
                                                    var onlyName79: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var51 = (onlyName79 : LocaleString).add(suffixText);
                                                case Perk(_):
                                                    var onlyName80: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var51 = (onlyName80 : LocaleString).add(suffixText);
                                                case Skin(_):
                                                    var onlyName81: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var51 = (onlyName81 : LocaleString).add(suffixText);
                                                case Head(_):
                                                    var onlyName82: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var51 = (onlyName82 : LocaleString).add(suffixText);
                                                case Aspect(_):
                                                    var onlyName83: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var51 = (onlyName83 : LocaleString).add(suffixText);
                                                case BossRushStatueUnlock(_):
                                                    var onlyName84: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var51 = (onlyName84 : LocaleString).add(suffixText);
                                            }
                                            var49 = langT7.untranslated("{" + var51 + "@SU}");
                                            var34 = var49;
                                        } else {
                                            var iiKind13: tool.InventItemKind = ii.kind;
                                            switch (iiKind13) {
                                                case Weapon(enumParam2667):
                                                    var49 = enumParam2667;
                                                    var onlyName85: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var34 = (onlyName85 : LocaleString).add(suffixText);
                                                case Active(enumParam2668):
                                                    var49 = enumParam2668;
                                                    var onlyName86: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var34 = (onlyName86 : LocaleString).add(suffixText);
                                                case Talisman(enumParam2669):
                                                    var49 = enumParam2669;
                                                    var onlyName87: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var34 = (onlyName87 : LocaleString).add(suffixText);
                                                case BagItem(enumParam2670):
                                                    var49 = enumParam2670;
                                                    var onlyName88: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var34 = (onlyName88 : LocaleString).add(suffixText);
                                                case __D_Passive:
                                                    var49 = "";
                                                    var34 = var49;
                                                case Consumable(enumParam2671):
                                                    var49 = enumParam2671;
                                                    var onlyName89: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var34 = (onlyName89 : LocaleString).add(suffixText);
                                                case PreciousLoot(enumParam2672):
                                                    var49 = enumParam2672;
                                                    var onlyName90: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var34 = (onlyName90 : LocaleString).add(suffixText);
                                                case Meta(enumParam2673):
                                                    var49 = enumParam2673;
                                                    var onlyName91: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var34 = (onlyName91 : LocaleString).add(suffixText);
                                                case Perk(enumParam2674):
                                                    var49 = enumParam2674;
                                                    var onlyName92: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var34 = (onlyName92 : LocaleString).add(suffixText);
                                                case Skin(enumParam2675):
                                                    var49 = enumParam2675;
                                                    var onlyName93: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var34 = (onlyName93 : LocaleString).add(suffixText);
                                                case Head(enumParam2676):
                                                    var49 = enumParam2676;
                                                    var onlyName94: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var34 = (onlyName94 : LocaleString).add(suffixText);
                                                case Aspect(enumParam2677):
                                                    var49 = enumParam2677;
                                                    var onlyName95: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var34 = (onlyName95 : LocaleString).add(suffixText);
                                                case BossRushStatueUnlock(enumParam2678):
                                                    var49 = enumParam2678;
                                                    var onlyName96: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var34 = (onlyName96 : LocaleString).add(suffixText);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    if (tier3 == "Brutality") {
                        var langT8: GetText = Lang.t;
                        var iiKind14: tool.InventItemKind = ii.kind;
                        switch (iiKind14) {
                            case Weapon(_):
                                var onlyName97: String = ii.getOnlyName(rpShortName);
                                if (ii.hasLevels()) {
                                    var50 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var50 = "";
                                }
                                var50 = (onlyName97 : LocaleString).add(var50);
                            case Active(_):
                                var onlyName98: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var50 = (onlyName98 : LocaleString).add(suffixText);
                            case Talisman(_):
                                var onlyName99: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var50 = (onlyName99 : LocaleString).add(suffixText);
                            case BagItem(_):
                                var onlyName100: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var50 = (onlyName100 : LocaleString).add(suffixText);
                            case __D_Passive:
                                var50 = "";
                            case Consumable(_):
                                var onlyName101: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var50 = (onlyName101 : LocaleString).add(suffixText);
                            case PreciousLoot(_):
                                var onlyName102: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var50 = (onlyName102 : LocaleString).add(suffixText);
                            case Meta(_):
                                var onlyName103: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var50 = (onlyName103 : LocaleString).add(suffixText);
                            case Perk(_):
                                var onlyName104: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var50 = (onlyName104 : LocaleString).add(suffixText);
                            case Skin(_):
                                var onlyName105: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var50 = (onlyName105 : LocaleString).add(suffixText);
                            case Head(_):
                                var onlyName106: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var50 = (onlyName106 : LocaleString).add(suffixText);
                            case Aspect(_):
                                var onlyName107: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var50 = (onlyName107 : LocaleString).add(suffixText);
                            case BossRushStatueUnlock(_):
                                var onlyName108: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                var50 = (onlyName108 : LocaleString).add(suffixText);
                        }
                        var49 = "@BR}";
                        var34 = langT8.untranslated("{" + var50 + var49);
                    } else {
                        if (tier3 == "Tactic") {
                            var langT9: GetText = Lang.t;
                            var iiKind15: tool.InventItemKind = ii.kind;
                            switch (iiKind15) {
                                case Weapon(_):
                                    var onlyName109: String = ii.getOnlyName(rpShortName);
                                    if (ii.hasLevels()) {
                                        var50 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var50 = "";
                                    }
                                    var50 = (onlyName109 : LocaleString).add(var50);
                                case Active(_):
                                    var onlyName110: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var50 = (onlyName110 : LocaleString).add(suffixText);
                                case Talisman(_):
                                    var onlyName111: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var50 = (onlyName111 : LocaleString).add(suffixText);
                                case BagItem(_):
                                    var onlyName112: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var50 = (onlyName112 : LocaleString).add(suffixText);
                                case __D_Passive:
                                    var50 = "";
                                case Consumable(_):
                                    var onlyName113: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var50 = (onlyName113 : LocaleString).add(suffixText);
                                case PreciousLoot(_):
                                    var onlyName114: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var50 = (onlyName114 : LocaleString).add(suffixText);
                                case Meta(_):
                                    var onlyName115: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var50 = (onlyName115 : LocaleString).add(suffixText);
                                case Perk(_):
                                    var onlyName116: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var50 = (onlyName116 : LocaleString).add(suffixText);
                                case Skin(_):
                                    var onlyName117: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var50 = (onlyName117 : LocaleString).add(suffixText);
                                case Head(_):
                                    var onlyName118: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var50 = (onlyName118 : LocaleString).add(suffixText);
                                case Aspect(_):
                                    var onlyName119: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var50 = (onlyName119 : LocaleString).add(suffixText);
                                case BossRushStatueUnlock(_):
                                    var onlyName120: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var50 = (onlyName120 : LocaleString).add(suffixText);
                            }
                            var49 = "@TA}";
                            var34 = langT9.untranslated("{" + var50 + var49);
                        } else {
                            var49 = "Survival";
                            if (tier3 == var49) {
                                var langT10: GetText = Lang.t;
                                var iiKind16: tool.InventItemKind = ii.kind;
                                switch (iiKind16) {
                                    case Weapon(_):
                                        var onlyName121: String = ii.getOnlyName(rpShortName);
                                        if (ii.hasLevels()) {
                                            var50 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var50 = "";
                                        }
                                        var50 = (onlyName121 : LocaleString).add(var50);
                                    case Active(_):
                                        var onlyName122: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var50 = (onlyName122 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName123: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var50 = (onlyName123 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName124: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var50 = (onlyName124 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        var50 = "";
                                    case Consumable(_):
                                        var onlyName125: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var50 = (onlyName125 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName126: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var50 = (onlyName126 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName127: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var50 = (onlyName127 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName128: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var50 = (onlyName128 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName129: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var50 = (onlyName129 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName130: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var50 = (onlyName130 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName131: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var50 = (onlyName131 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName132: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var50 = (onlyName132 : LocaleString).add(suffixText);
                                }
                                var49 = "@SU}";
                                var34 = langT10.untranslated("{" + var50 + var49);
                            } else {
                                var iiKind17: tool.InventItemKind = ii.kind;
                                switch (iiKind17) {
                                    case Weapon(_):
                                        var49 = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var34 = (var49 : LocaleString).add(suffixText);
                                    case Active(_):
                                        var49 = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var34 = (var49 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var49 = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var34 = (var49 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var49 = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var34 = (var49 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        var49 = "";
                                        var34 = var49;
                                    case Consumable(_):
                                        var49 = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var34 = (var49 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var49 = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var34 = (var49 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var49 = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var34 = (var49 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var49 = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var34 = (var49 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var49 = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var34 = (var49 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var49 = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var34 = (var49 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var49 = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var34 = (var49 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var49 = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var34 = (var49 : LocaleString).add(suffixText);
                                }
                            }
                        }
                    }
                }
            }
        }
        nameText.set_text(var34);
        this.fName.reflow();
        var zzSmooth0: Null<Bool> = null;
        var wrapper3: h2d.Object<Dynamic> = this.wrapper;
        var line: HSprite = new HSprite(Assets.ui, "walterWhite",0);
        if (wrapper3 != null) {
            wrapper3.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        if (zzSmooth0 != null) {
            line.smooth = zzSmooth0;
        }
        {
            var var29: Int = wid - Std.int(this.get_pixelScale() * 6.0);
            var var221: h2d.col.IPoint;
            if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
                var lineFrameData: FrameData = line.frameData;
                line.rawTile.setPosition(lineFrameData.x, lineFrameData.y);
                line.rawTile.setSize(lineFrameData.wid, lineFrameData.hei);
                var realX2: Float = lineFrameData.realX;
                var realY2: Float = lineFrameData.realY;
                var realWid2: Float = lineFrameData.realWid;
                var realHei2: Float = lineFrameData.realHei;
                var221 = new h2d.col.IPoint();
                var rpPivot = line.pivot;
                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                    var221.x = -Std.int(line.pivot.coordX + realX2);
                    var221.y = -Std.int(line.pivot.coordY + realY2);
                } else {
                    var rpPivot2 = line.pivot;
                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                        var221.x = -Std.int(realWid2 * line.pivot.centerFactorX + realX2);
                        var221.y = -Std.int(realHei2 * line.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = line.rawTile.width;
                var rawTileHeight: Float = line.rawTile.height;
                var221 = new h2d.col.IPoint();
                var rpPivot3 = line.pivot;
                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                    var221.x = -Std.int(line.pivot.coordX);
                    var221.y = -Std.int(line.pivot.coordY);
                } else {
                    var rpPivot4 = line.pivot;
                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                        var221.x = -Std.int(rawTileWidth * line.pivot.centerFactorX);
                        var221.y = -Std.int(rawTileHeight * line.pivot.centerFactorY);
                    }
                }
            }
            line.rawTile.dx = var221.x;
            line.rawTile.dy = var221.y;
            line.posChanged = true;
            line.scaleX = var29 / line.rawTile.width;
        }
        var pixelScale2: Float = this.get_pixelScale();
        line.posChanged = true;
        line.scaleY = pixelScale2;
        line.alpha = 0.2;
        var var1819: Float = Std.int(this.get_pixelScale() * 3.0);
        var var1829: Float = this.fName.y + this.fName.get_outerHeight() + Std.int(this.get_pixelScale() * 2.0);
        line.posChanged = true;
        line.x = var1819;
        line.posChanged = true;
        line.y = var1829;
        var zzSmooth1: Null<Bool> = null;
        var wrapper4: h2d.Object<Dynamic> = this.wrapper;
        var mainInfoBg: HSprite = new HSprite(Assets.ui, "walterWhite",0);
        if (wrapper4 != null) {
            wrapper4.addChild(mainInfoBg);
        }
        var mainInfoBgPivot: SpritePivot = mainInfoBg.pivot;
        mainInfoBgPivot.centerFactorX = 0.0;
        mainInfoBgPivot.centerFactorY = 0.0;
        mainInfoBgPivot.usingFactor = true;
        mainInfoBgPivot.isUndefined = false;
        if (zzSmooth1 != null) {
            mainInfoBg.smooth = zzSmooth1;
        }
        {
            var var213: Int = wid - Std.int(this.get_pixelScale() * 2.0);
            var var1857: h2d.col.IPoint;
            if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                var mainInfoBgFrameData: FrameData = mainInfoBg.frameData;
                mainInfoBg.rawTile.setPosition(mainInfoBgFrameData.x, mainInfoBgFrameData.y);
                mainInfoBg.rawTile.setSize(mainInfoBgFrameData.wid, mainInfoBgFrameData.hei);
                var realX3: Float = mainInfoBgFrameData.realX;
                var realY3: Float = mainInfoBgFrameData.realY;
                var realWid3: Float = mainInfoBgFrameData.realWid;
                var realHei3: Float = mainInfoBgFrameData.realHei;
                var1857 = new h2d.col.IPoint();
                var rpPivot5 = mainInfoBg.pivot;
                if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                    var1857.x = -Std.int(mainInfoBg.pivot.coordX + realX3);
                    var1857.y = -Std.int(mainInfoBg.pivot.coordY + realY3);
                } else {
                    var rpPivot6 = mainInfoBg.pivot;
                    if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                        var1857.x = -Std.int(realWid3 * mainInfoBg.pivot.centerFactorX + realX3);
                        var1857.y = -Std.int(realHei3 * mainInfoBg.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float = mainInfoBg.rawTile.width;
                var rawTileHeight2: Float = mainInfoBg.rawTile.height;
                var1857 = new h2d.col.IPoint();
                var rpPivot7 = mainInfoBg.pivot;
                if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                    var1857.x = -Std.int(mainInfoBg.pivot.coordX);
                    var1857.y = -Std.int(mainInfoBg.pivot.coordY);
                } else {
                    var rpPivot8 = mainInfoBg.pivot;
                    if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                        var1857.x = -Std.int(rawTileWidth2 * mainInfoBg.pivot.centerFactorX);
                        var1857.y = -Std.int(rawTileHeight2 * mainInfoBg.pivot.centerFactorY);
                    }
                }
            }
            mainInfoBg.rawTile.dx = var1857.x;
            mainInfoBg.rawTile.dy = var1857.y;
            mainInfoBg.posChanged = true;
            mainInfoBg.scaleX = var213 / mainInfoBg.rawTile.width;
        }
        {
            var var213 = Std.int(this.get_pixelScale() * 40.0);
            var var1923: h2d.col.IPoint;
            if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                var mainInfoBgFrameData2: FrameData = mainInfoBg.frameData;
                mainInfoBg.rawTile.setPosition(mainInfoBgFrameData2.x, mainInfoBgFrameData2.y);
                mainInfoBg.rawTile.setSize(mainInfoBgFrameData2.wid, mainInfoBgFrameData2.hei);
                var realX4: Float = mainInfoBgFrameData2.realX;
                var realY4: Float = mainInfoBgFrameData2.realY;
                var realWid4: Float = mainInfoBgFrameData2.realWid;
                var realHei4: Float = mainInfoBgFrameData2.realHei;
                var1923 = new h2d.col.IPoint();
                var rpPivot9 = mainInfoBg.pivot;
                if (!rpPivot9.isUndefined && !rpPivot9.usingFactor) {
                    var1923.x = -Std.int(mainInfoBg.pivot.coordX + realX4);
                    var1923.y = -Std.int(mainInfoBg.pivot.coordY + realY4);
                } else {
                    var rpPivot10 = mainInfoBg.pivot;
                    if (!rpPivot10.isUndefined && rpPivot10.usingFactor) {
                        var1923.x = -Std.int(realWid4 * mainInfoBg.pivot.centerFactorX + realX4);
                        var1923.y = -Std.int(realHei4 * mainInfoBg.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                var rawTileWidth3: Float = mainInfoBg.rawTile.width;
                var rawTileHeight3: Float = mainInfoBg.rawTile.height;
                var1923 = new h2d.col.IPoint();
                var rpPivot11 = mainInfoBg.pivot;
                if (!rpPivot11.isUndefined && !rpPivot11.usingFactor) {
                    var1923.x = -Std.int(mainInfoBg.pivot.coordX);
                    var1923.y = -Std.int(mainInfoBg.pivot.coordY);
                } else {
                    var rpPivot12 = mainInfoBg.pivot;
                    if (!rpPivot12.isUndefined && rpPivot12.usingFactor) {
                        var1923.x = -Std.int(rawTileWidth3 * mainInfoBg.pivot.centerFactorX);
                        var1923.y = -Std.int(rawTileHeight3 * mainInfoBg.pivot.centerFactorY);
                    }
                }
            }
            mainInfoBg.rawTile.dx = var1923.x;
            mainInfoBg.rawTile.dy = var1923.y;
            mainInfoBg.posChanged = true;
            mainInfoBg.scaleY = var213 / mainInfoBg.rawTile.height;
        }
        mainInfoBg.alpha = 0.15;
        var var213: Float = Std.int(this.get_pixelScale());
        mainInfoBg.posChanged = true;
        mainInfoBg.x = var213;
        mainInfoBg.posChanged = true;
        mainInfoBg.y = line.y;
        var view = this;
        if (view.tier == null) {
            var mainInfoBgColor: h3d.Vector = mainInfoBg.color;
            var var232: Null<Float> = 1.0;
            if (var232 == null) {
                var232 = 1.0;
            }
            var var213 = Std.int(cast(var232, Float) * 255.0) << 24 | 12566463;
            mainInfoBgColor.x = (var213 >> 16 & 255) / 255.0;
            mainInfoBgColor.y = (var213 >> 8 & 255) / 255.0;
            mainInfoBgColor.z = (var213 & 255) / 255.0;
            mainInfoBgColor.w = (var213 >>> 24) / 255.0;
        } else {
            var var213 = Main.ME.options.getTierColor(view.tier);
            var mainInfoBgColor2: h3d.Vector = mainInfoBg.color;
            var var2005: Null<Float> = 1.0;
            if (var2005 == null) {
                var2005 = 1.0;
            }
            var var217 = Std.int(cast(var2005, Float) * 255.0) << 24 | var213;
            mainInfoBgColor2.x = (var217 >> 16 & 255) / 255.0;
            mainInfoBgColor2.y = (var217 >> 8 & 255) / 255.0;
            mainInfoBgColor2.z = (var217 & 255) / 255.0;
            mainInfoBgColor2.w = (var217 >>> 24) / 255.0;
        }
        var var2028: Null<Int> = 0;
        var var2030: Null<Float> = cast 1;
        var var2032: Null<Float> = cast 1;
        var zzSmooth2: Null<Bool> = null;
        var wrapper5: h2d.Object<Dynamic> = this.wrapper;
        if (var2032 == null) {
            var2032 = 0.0;
        }
        if (var2030 == null) {
            var2030 = 0.0;
        }
        if (var2028 == null) {
            var2028 = 0;
        }
        var affixBg: HSprite = new HSprite(Assets.ui, "gradientBot", var2028);
        if (wrapper5 != null) {
            wrapper5.addChild(affixBg);
        }
        var affixBgPivot: SpritePivot = affixBg.pivot;
        affixBgPivot.centerFactorX = cast(var2030, Float);
        affixBgPivot.centerFactorY = cast(var2032, Float);
        affixBgPivot.usingFactor = true;
        affixBgPivot.isUndefined = false;
        if (zzSmooth2 != null) {
            affixBg.smooth = zzSmooth2;
        }
        var var2058: h2d.col.IPoint;
        if (!affixBg.destroyed && affixBg.lib != null && affixBg.groupName != null && affixBg.frameData != null) {
            var affixBgFrameData: FrameData = affixBg.frameData;
            affixBg.rawTile.setPosition(affixBgFrameData.x, affixBgFrameData.y);
            affixBg.rawTile.setSize(affixBgFrameData.wid, affixBgFrameData.hei);
            var realX5: Float = affixBgFrameData.realX;
            var realY5: Float = affixBgFrameData.realY;
            var realWid5: Float = affixBgFrameData.realWid;
            var realHei5: Float = affixBgFrameData.realHei;
            var2058 = new h2d.col.IPoint();
            var rpPivot13 = affixBg.pivot;
            if (!rpPivot13.isUndefined && !rpPivot13.usingFactor) {
                var2058.x = -Std.int(affixBg.pivot.coordX + realX5);
                var2058.y = -Std.int(affixBg.pivot.coordY + realY5);
            } else {
                var rpPivot14 = affixBg.pivot;
                if (!rpPivot14.isUndefined && rpPivot14.usingFactor) {
                    var2058.x = -Std.int(realWid5 * affixBg.pivot.centerFactorX + realX5);
                    var2058.y = -Std.int(realHei5 * affixBg.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = affixBg.rawTile.width;
            var rawTileHeight4: Float = affixBg.rawTile.height;
            var2058 = new h2d.col.IPoint();
            var rpPivot15 = affixBg.pivot;
            if (!rpPivot15.isUndefined && !rpPivot15.usingFactor) {
                var2058.x = -Std.int(affixBg.pivot.coordX);
                var2058.y = -Std.int(affixBg.pivot.coordY);
            } else {
                var rpPivot16 = affixBg.pivot;
                if (!rpPivot16.isUndefined && rpPivot16.usingFactor) {
                    var2058.x = -Std.int(rawTileWidth4 * affixBg.pivot.centerFactorX);
                    var2058.y = -Std.int(rawTileHeight4 * affixBg.pivot.centerFactorY);
                }
            }
        }
        affixBg.rawTile.dx = var2058.x;
        affixBg.rawTile.dy = var2058.y;
        affixBg.posChanged = true;
        affixBg.scaleX = wid / affixBg.rawTile.width;
        {
            var var217 = Std.int(this.get_pixelScale() * 56.0);
            var var2126: h2d.col.IPoint;
            if (!affixBg.destroyed && affixBg.lib != null && affixBg.groupName != null && affixBg.frameData != null) {
                var affixBgFrameData2: FrameData = affixBg.frameData;
                affixBg.rawTile.setPosition(affixBgFrameData2.x, affixBgFrameData2.y);
                affixBg.rawTile.setSize(affixBgFrameData2.wid, affixBgFrameData2.hei);
                var realX6: Float = affixBgFrameData2.realX;
                var realY6: Float = affixBgFrameData2.realY;
                var realWid6: Float = affixBgFrameData2.realWid;
                var realHei6: Float = affixBgFrameData2.realHei;
                var2126 = new h2d.col.IPoint();
                var rpPivot17 = affixBg.pivot;
                if (!rpPivot17.isUndefined && !rpPivot17.usingFactor) {
                    var2126.x = -Std.int(affixBg.pivot.coordX + realX6);
                    var2126.y = -Std.int(affixBg.pivot.coordY + realY6);
                } else {
                    var rpPivot18 = affixBg.pivot;
                    if (!rpPivot18.isUndefined && rpPivot18.usingFactor) {
                        var2126.x = -Std.int(realWid6 * affixBg.pivot.centerFactorX + realX6);
                        var2126.y = -Std.int(realHei6 * affixBg.pivot.centerFactorY + realY6);
                    }
                }
            } else {
                var rawTileWidth5: Float = affixBg.rawTile.width;
                var rawTileHeight5: Float = affixBg.rawTile.height;
                var2126 = new h2d.col.IPoint();
                var rpPivot19 = affixBg.pivot;
                if (!rpPivot19.isUndefined && !rpPivot19.usingFactor) {
                    var2126.x = -Std.int(affixBg.pivot.coordX);
                    var2126.y = -Std.int(affixBg.pivot.coordY);
                } else {
                    var rpPivot20 = affixBg.pivot;
                    if (!rpPivot20.isUndefined && rpPivot20.usingFactor) {
                        var2126.x = -Std.int(rawTileWidth5 * affixBg.pivot.centerFactorX);
                        var2126.y = -Std.int(rawTileHeight5 * affixBg.pivot.centerFactorY);
                    }
                }
            }
            affixBg.rawTile.dx = var2126.x;
            affixBg.rawTile.dy = var2126.y;
            affixBg.posChanged = true;
            affixBg.scaleY = var217 / affixBg.rawTile.height;
        }
        affixBg.alpha = 0.15;
        var var2180: Float = wid - Std.int(this.get_pixelScale());
        var targetY:Float = hei - Std.int(this.get_pixelScale());
        affixBg.posChanged = true;
        affixBg.x = var2180;
        affixBg.posChanged = true;
        affixBg.y = targetY;
        if (view.tier == null) {
            var affixBgColor: h3d.Vector = affixBg.color;
            var var2188: Null<Float> = 1.0;
            if (var2188 == null) {
                var2188 = 1.0;
            }
            var var217 = Std.int(cast(var2188, Float) * 255.0) << 24 | 12566463;
            affixBgColor.x = (var217 >> 16 & 255) / 255.0;
            affixBgColor.y = (var217 >> 8 & 255) / 255.0;
            affixBgColor.z = (var217 & 255) / 255.0;
            affixBgColor.w = (var217 >>> 24) / 255.0;
        } else {
            var var217 = Main.ME.options.getTierColor(view.tier);
            var affixBgColor2: h3d.Vector = affixBg.color;
            var var2217: Null<Float> = 1.0;
            if (var2217 == null) {
                var2217 = 1.0;
            }
            var var230 = Std.int(cast(var2217, Float) * 255.0) << 24 | var217;
            affixBgColor2.x = (var230 >> 16 & 255) / 255.0;
            affixBgColor2.y = (var230 >> 8 & 255) / 255.0;
            affixBgColor2.z = (var230 & 255) / 255.0;
            affixBgColor2.w = (var230 >>> 24) / 255.0;
        }
        var var2247: Null<Int> = 0;
        var var2249: Null<Float> = cast 1;
        var var2251: Null<Float> = cast 1;
        var zzSmooth3: Null<Bool> = null;
        var wrapper6: h2d.Object<Dynamic> = this.wrapper;
        if (var2251 == null) {
            var2251 = 0.0;
        }
        if (var2249 == null) {
            var2249 = 0.0;
        }
        if (var2247 == null) {
            var2247 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "iconTacticBig", var2247);
        if (wrapper6 != null) {
            wrapper6.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var2249, Float);
        pivot2.centerFactorY = cast(var2251, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth3 != null) {
            hSprite.smooth = zzSmooth3;
        }
        this.scroll = hSprite;
        var scroll2: HSprite = this.scroll;
        scroll2.posChanged = true;
        scroll2.x = wid;
        scroll2.posChanged = true;
        scroll2.y = hei;
        var scroll3: HSprite = this.scroll;
        var pixelScale3: Float = this.get_pixelScale();
        scroll3.posChanged = true;
        scroll3.scaleX = pixelScale3;
        scroll3.posChanged = true;
        scroll3.scaleY = pixelScale3;
        this.mainInfo = new Text(this.wrapper, true, null);
        var mainInfo3: Text = this.mainInfo;
        var requestedWidth: Float = wid - Std.int(this.get_pixelScale() * 6.0);
        mainInfo3.maxWidthWanted = requestedWidth;
        mainInfo3.onResize();
        this.mainInfo.set_textColor(16777215);
        this.descInfo = new Text(this.wrapper, true, null);
        var descInfo2: Text = this.descInfo;
        var requestedWidth: Float = wid - Std.int(this.get_pixelScale() * 6.0);
        descInfo2.maxWidthWanted = requestedWidth;
        descInfo2.onResize();
        this.descInfo.set_textColor(16777215);
        this.updateTexts();
        var scroll4: HSprite = this.scroll;
        {
            var var230 = Main.ME.options.getTierColor(this.tier);
            var color3: h3d.Vector = scroll4.color;
            var var2308: Null<Float> = 1.0;
            if (var2308 == null) {
                var2308 = 1.0;
            }
            var var2316: Int = Std.int(cast(var2308, Float) * 255.0) << 24 | var230;
            color3.x = (var2316 >> 16 & 255) / 255.0;
            color3.y = (var2316 >> 8 & 255) / 255.0;
            color3.z = (var2316 & 255) / 255.0;
            color3.w = (var2316 >>> 24) / 255.0;
        }
        {
            var mainInfo4: Text = this.mainInfo;
            var var2344: Float = Std.int(this.get_pixelScale() * 3.0);
            var var230 = Std.int(this.get_pixelScale() * 40.0);
            var mainInfo2: Text = this.mainInfo;
            var var2351: Float = mainInfo2.get_textHeight() * mainInfo2.scaleY;
            var var2358: Float = mainInfoBg.y + (var230 - Std.int(var2351)) * 0.5;
            mainInfo4.posChanged = true;
            mainInfo4.x = var2344;
            mainInfo4.posChanged = true;
            mainInfo4.y = var2358;
        }
        var descInfo3: Text = this.descInfo;
        var var2365: Float = Std.int(this.get_pixelScale() * 3.0);
        var var2368: Float = this.get_pixelScale() * 40.0;
        var var2376: Float = mainInfoBg.y + Std.int(var2368) + Std.int(this.get_pixelScale() * 2.0);
        descInfo3.posChanged = true;
        descInfo3.x = var2365;
        descInfo3.posChanged = true;
        descInfo3.y = var2376;
        var zzSmooth4: Null<Bool> = null;
        var wrapper7: h2d.Object<Dynamic> = this.wrapper;
        line = new HSprite(Assets.ui, "walterWhite",0);
        if (wrapper7 != null) {
            wrapper7.addChild(line);
        }
        var linePivot2: SpritePivot = line.pivot;
        linePivot2.centerFactorX = 0.0;
        linePivot2.centerFactorY = 0.0;
        linePivot2.usingFactor = true;
        linePivot2.isUndefined = false;
        if (zzSmooth4 != null) {
            line.smooth = zzSmooth4;
        }
        var var2394: Int = wid - Std.int(this.get_pixelScale() * 6.0);
        var var2414: h2d.col.IPoint;
        if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
            var lineFrameData2: FrameData = line.frameData;
            line.rawTile.setPosition(lineFrameData2.x, lineFrameData2.y);
            line.rawTile.setSize(lineFrameData2.wid, lineFrameData2.hei);
            var realX7: Float = lineFrameData2.realX;
            var realY7: Float = lineFrameData2.realY;
            var realWid7: Float = lineFrameData2.realWid;
            var realHei7: Float = lineFrameData2.realHei;
            var2414 = new h2d.col.IPoint();
            var rpPivot21 = line.pivot;
            if (!rpPivot21.isUndefined && !rpPivot21.usingFactor) {
                var2414.x = -Std.int(line.pivot.coordX + realX7);
                var2414.y = -Std.int(line.pivot.coordY + realY7);
            } else {
                var rpPivot22 = line.pivot;
                if (!rpPivot22.isUndefined && rpPivot22.usingFactor) {
                    var2414.x = -Std.int(realWid7 * line.pivot.centerFactorX + realX7);
                    var2414.y = -Std.int(realHei7 * line.pivot.centerFactorY + realY7);
                }
            }
        } else {
            var rawTileWidth6: Float = line.rawTile.width;
            var rawTileHeight6: Float = line.rawTile.height;
            var2414 = new h2d.col.IPoint();
            var rpPivot23 = line.pivot;
            if (!rpPivot23.isUndefined && !rpPivot23.usingFactor) {
                var2414.x = -Std.int(line.pivot.coordX);
                var2414.y = -Std.int(line.pivot.coordY);
            } else {
                var rpPivot24 = line.pivot;
                if (!rpPivot24.isUndefined && rpPivot24.usingFactor) {
                    var2414.x = -Std.int(rawTileWidth6 * line.pivot.centerFactorX);
                    var2414.y = -Std.int(rawTileHeight6 * line.pivot.centerFactorY);
                }
            }
        }
        line.rawTile.dx = var2414.x;
        line.rawTile.dy = var2414.y;
        line.posChanged = true;
        line.scaleX = var2394 / line.rawTile.width;
        var pixelScale4: Float = this.get_pixelScale();
        line.posChanged = true;
        line.scaleY = pixelScale4;
        line.alpha = 0.2;
        var var2493: Float = Std.int(this.get_pixelScale() * 3.0);
        var descInfoY: Float = this.descInfo.y;
        var descInfo4: Text = this.descInfo;
        var var2509: Float = descInfoY + Std.int(descInfo4.get_textHeight() * descInfo4.scaleY) + Std.int(this.get_pixelScale() * 2.0);
        line.posChanged = true;
        line.x = var2493;
        line.posChanged = true;
        line.y = var2509;
        var fPerk: h2d.Flow = new h2d.Flow(this.wrapper);
        fPerk.set_isVertical(true);
        var var2517: Float = this.get_pixelScale() * 2.0;
        var var2521: Float = line.y + Std.int(var2517);
        fPerk.posChanged = true;
        fPerk.y = var2521;
        for (p in hero.inventory.getAllPerks()) {
            if (ii._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iiKind18: tool.InventItemKind = ii.kind;
                switch (iiKind18) {
                    case Weapon(enumParam2691):
                        var49 = enumParam2691;
                    case Active(enumParam2692):
                        var49 = enumParam2692;
                    case Talisman(enumParam2693):
                        var49 = enumParam2693;
                    case BagItem(enumParam2694):
                        var49 = enumParam2694;
                    case __D_Passive:
                        var49 = null;
                    case Consumable(enumParam2695):
                        var49 = enumParam2695;
                    case PreciousLoot(enumParam2696):
                        var49 = enumParam2696;
                    case Meta(enumParam2697):
                        var49 = enumParam2697;
                    case Perk(enumParam2698):
                        var49 = enumParam2698;
                    case Skin(enumParam2699):
                        var49 = enumParam2699;
                    case Head(enumParam2700):
                        var49 = enumParam2700;
                    case Aspect(enumParam2701):
                        var49 = enumParam2701;
                    case BossRushStatueUnlock(enumParam2702):
                        var49 = enumParam2702;
                }
                var byId2: haxe.ds.StringMap<Dynamic> = dataItem5.byId;
                ii._itemData = byId2.get(var49);
            }
            var isAffectedByTier2: Bool = p.isAffectedByTier(hero, ii._itemData.tier1);
            var var2575: Bool;
            if (!isAffectedByTier2) {
                if (ii._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iiKind19: tool.InventItemKind = ii.kind;
                    switch (iiKind19) {
                        case Weapon(enumParam2703):
                            var49 = enumParam2703;
                        case Active(enumParam2704):
                            var49 = enumParam2704;
                        case Talisman(enumParam2705):
                            var49 = enumParam2705;
                        case BagItem(enumParam2706):
                            var49 = enumParam2706;
                        case __D_Passive:
                            var49 = null;
                        case Consumable(enumParam2707):
                            var49 = enumParam2707;
                        case PreciousLoot(enumParam2708):
                            var49 = enumParam2708;
                        case Meta(enumParam2709):
                            var49 = enumParam2709;
                        case Perk(enumParam2710):
                            var49 = enumParam2710;
                        case Skin(enumParam2711):
                            var49 = enumParam2711;
                        case Head(enumParam2712):
                            var49 = enumParam2712;
                        case Aspect(enumParam2713):
                            var49 = enumParam2713;
                        case BossRushStatueUnlock(enumParam2714):
                            var49 = enumParam2714;
                    }
                    var byId3: haxe.ds.StringMap<Dynamic> = dataItem6.byId;
                    ii._itemData = byId3.get(var49);
                }
                var2575 = !p.isAffectedByTier(hero, ii._itemData.tier2);
            } else {
                var2575 = false;
            }
            if (var2575) {
                continue;
            }
            var f: h2d.Flow = new h2d.Flow(fPerk);
            f.set_minHeight(Std.int((hei - fPerk.y) / 3.0));
            var var2584: h2d.FlowAlign = h2d.FlowAlign.Middle;
            f.set_verticalAlign(var2584);
            var pixelScale5: Float = this.get_pixelScale();
            f.set_horizontalSpacing(Std.int(pixelScale5 * 3.0));
            var pixelScale6: Float = this.get_pixelScale();
            var var2594: Int = Std.int(pixelScale6 * 5.0);
            f.set_paddingLeft(var2594);
            f.set_paddingRight(var2594);
            f.set_maxWidth(wid);
            var pKind: tool.InventItemKind = p.kind;
            switch (pKind) {
                case Weapon(enumParam2679):
                    var49 = enumParam2679;
                case Active(enumParam2680):
                    var49 = enumParam2680;
                case Talisman(enumParam2681):
                    var49 = enumParam2681;
                case BagItem(enumParam2682):
                    var49 = enumParam2682;
                case __D_Passive:
                    var49 = null;
                case Consumable(enumParam2683):
                    var49 = enumParam2683;
                case PreciousLoot(enumParam2684):
                    var49 = enumParam2684;
                case Meta(enumParam2685):
                    var49 = enumParam2685;
                case Perk(enumParam2686):
                    var49 = enumParam2686;
                case Skin(enumParam2687):
                    var49 = enumParam2687;
                case Head(enumParam2688):
                    var49 = enumParam2688;
                case Aspect(enumParam2689):
                    var49 = enumParam2689;
                case BossRushStatueUnlock(enumParam2690):
                    var49 = enumParam2690;
            }
            icon = Icon.createItemIcon(var49, f);
            var pixelScale7: Float = this.get_pixelScale();
            icon.posChanged = true;
            icon.scaleX = pixelScale7;
            icon.posChanged = true;
            icon.scaleY = pixelScale7;
            var gameplayDesc2: String = p.getGameplayDesc(1);
            t = Assets.makeText(gameplayDesc2, null, null, f);
            var iconTile: h2d.Tile = icon.tile;
            var tileWidth: Float = iconTile.width;
            var pixelScale8: Float = this.get_pixelScale();
            var var2628: Int = wid - Std.int(pixelScale8 * tileWidth);
            var fHorizontalSpacing: Int = f.horizontalSpacing;
            var var2630: Int = var2628 - fHorizontalSpacing;
            var fPaddingLeft: Int = f.paddingLeft;
            var requestedWidth: Float = var2630 - fPaddingLeft * 2;
            t.maxWidthWanted = requestedWidth;
            t.onResize();
        }
        this.inter = new h2d.Interactive(wid, hei, this.wrapper, null);
    }

    public function get_brutTier(): Int {
        return this.hero.brutalityTier;
    }

    public function get_tactTier(): Int {
        return this.hero.tacticTier;
    }

    public function get_survTier(): Int {
        return this.hero.survivalTier;
    }

    public function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public function getBaseLife(): Int {
        var heroInventory: tool.Inventory = this.hero.inventory;
        var brutTier: Int = this.get_brutTier();
        var tactTier: Int = this.get_tactTier();
        var survTier: Int = this.get_survTier();
        return Const.scaleHeroLifeToTier(cast 100, heroInventory, brutTier, tactTier, survTier);
    }

    public function updateTexts(): Void {
        var baseLife: Int = this.getBaseLife();
        var scaleFactor: Float = 1.15;
        var var26: Float = 100.0 * (scaleFactor - 1.0);
        var roundedScaleFactor: Int = Std.int(var26 > 0.0 ? var26 + 0.5 : (var26 < 0.0 ? var26 - 0.5 : 0.0));
        var totalScale: Array<Float> = ([] : Array<Float>);
        var scaledLife: Array<Int> = ([] : Array<Int>);
        var lifeDelta: Array<Int> = ([] : Array<Int>);
        var lifeDeltaPct: Array<Float> = ([] : Array<Float>);
        var calculateScale: ((Int, Int, Int, Int) -> Void) = function(tier: Int, brutIncrease: Int, tactIncrease: Int, survIncrease: Int): Void {
            var var25: Float = 100.0 * (Math.pow(scaleFactor, tier) - 1.0);
            var var7: Int = Std.int(var25 > 0.0 ? var25 + 0.5 : (var25 < 0.0 ? var25 - 0.5 : 0.0));
            totalScale[0] = var7;
            var heroInventory: tool.Inventory = this.hero.inventory;
            var var38: Int = this.get_brutTier() + brutIncrease;
            var var41: Int = this.get_tactTier() + tactIncrease;
            var survTier: Int = this.get_survTier();
            var scaleHeroLifeToTier2: Int = Const.scaleHeroLifeToTier(cast 100, heroInventory, var38, var41, survTier + survIncrease);
            scaledLife[0] = scaleHeroLifeToTier2;
            lifeDelta[0] = scaledLife[0] - baseLife;
            var var75: Float = 100 * lifeDelta[0] / baseLife;
            var var80: Int = Std.int(var75 > 0.0 ? var75 + 0.5 : (var75 < 0.0 ? var75 - 0.5 : 0.0));
            lifeDeltaPct[0] = var80;
        };
        var tier2: String = this.tier;
        switch (tier2) {
            case "Brutality":
                calculateScale(this.get_brutTier(), this.brutIncrease, 0, 0);
                this.mainInfo.set_text(GetText.inlineL113(Lang.t, "+::prct::% damage on {BRUTALITY@BR} objects (Total: +::total::%). || Stat damage desc", { _prct: roundedScaleFactor, _total: totalScale[0] }));
            case "Survival":
                calculateScale(this.get_survTier(), 0, 0, this.survIncrease);
                this.mainInfo.set_text(GetText.inlineL113(Lang.t, "+::prct::% damage on {SURVIVAL@SU} objects (Total: +::total::%).", { _prct: roundedScaleFactor, _total: totalScale[0] }));
            case "Tactic":
                calculateScale(this.get_tactTier(), 0, this.tactIncrease, 0);
                this.mainInfo.set_text(GetText.inlineL113(Lang.t, "+::prct::% damage on {TACTIC@TA} objects (Total: +::total::%).", { _prct: roundedScaleFactor, _total: totalScale[0] }));
        }
        if (lifeDeltaPct[0] > 0.0) {
            this.descInfo.set_text(GetText.inlineL113(Lang.t, "+::prct::% PV.", { _prct: lifeDeltaPct[0] }));
        }
    }

    public function setSelected(tw: Tweenie, selected: Bool, instant: Bool = false): Void {
        var wrapperAlpha: Float = (selected ? 1.0 : 0.55);
        if (instant) {
            this.wrapper.alpha = wrapperAlpha;
        } else {
            var v02: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            
            
            var _tween: Tween = tw.create_(function(): Dynamic { return cast this.wrapper.alpha; }, function(_setV: Dynamic) { this.wrapper.alpha = cast(_setV, Float); }, null, wrapperAlpha, null, cast(v02, Float) * 1000.0);
        }
    }

    public static function __anon_37607(baseLife: __ClosureCtx_24352, scaleFactor: Int, totalScale: Int, scaledLife: Int, lifeDelta: Int): Void {
        var var25: Float = 100.0 * (Math.pow((switch (baseLife) { case __ClosureCtx_24352.Ctx(_, __param, _, _, _, _, _): __param; }), scaleFactor) - 1.0);
        var var7: Int = Std.int((var25 > 0.0 ? var25 + 0.5 : (var25 < 0.0 ? var25 - 0.5 : 0.0)));
        var var10: Array<Float> = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, __param, _, _, _, _): __param; });
        var10[0] = var7;
        var heroInventory: tool.Inventory = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, _, _, __param): __param; }).hero.inventory;
        var var38: Int = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, _, _, __param): __param; }).get_brutTier() + totalScale;
        var var41: Int = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, _, _, __param): __param; }).get_tactTier() + scaledLife;
        var survTier: Int = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, _, _, __param): __param; }).get_survTier();
        var scaleHeroLifeToTier2: Int = Const.scaleHeroLifeToTier(cast 100, heroInventory, var38, var41, survTier + lifeDelta);
        var var19: Array<Int> = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, __param, _, _, _): __param; });
        var19[0] = scaleHeroLifeToTier2;
        var var49: Array<Int> = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, __param, _, _): __param; });
        var49[0] = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, __param, _, _, _): __param; })[0] - (switch (baseLife) { case __ClosureCtx_24352.Ctx(__param, _, _, _, _, _, _): __param; });
        var var75: Float = 100 * (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, __param, _, _): __param; })[0] / (switch (baseLife) { case __ClosureCtx_24352.Ctx(__param, _, _, _, _, _, _): __param; });
        var var80: Int = Std.int((var75 > 0.0 ? var75 + 0.5 : (var75 < 0.0 ? var75 - 0.5 : 0.0)));
        var var81: Array<Float> = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, _, __param, _): __param; });
        var81[0] = var80;
    }
}

class TierSelect extends Process {
    public var controller: tool.Controller.ControllerAccess;
    public var sourceEnt: Entity;
    public var hero: en.Hero;
    public var fb: FlowBox;
    public var title: Text;
    public var line: HSprite;
    public var selection: h2d.TileGroup.ScaleGrid;
    public var selectionAlphaOverride: Null<Float>;
    public var selectionBlinkTime: Float;
    public var fTier: h2d.Flow;
    public var tiers: Array<Pkg_ui_TierSelect_TierInfo>;
    public var curTierId: Int;
    public var ii: tool.InventItem;
    public var closing: Bool;
    public var hasPerkAffected: Bool;
    public var tiersWid: Int;
    public var tiersHei: Int;

    public function new(hero: en.Hero, sourceEnt: Entity, i: tool.InventItem) {
        var var61: String;
        var var65: Bool;
        var var66: Bool;
        var hasBr: Bool;
        var var70: Bool;
        var var71: Bool;
        var hasTa: Bool;
        var var74: Bool;
        var var75: Bool;
        var hasSu: Bool;
        var var357: Int;
        
        
        var var369: Int;
        this.hasPerkAffected = false;
        super(Main.ME);
        this.ii = i;
        this.sourceEnt = sourceEnt;
        this.hero = hero;
        this.closing = false;
        pr.Game.ME.modalPause();
        pr.Game.ME.hud.hideRightAndPerks(null);
        this.controller = Boot.ME.controller.createAccess("modal", true);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 5, cast 7);
        this.root.addChildAt(this.fb, 0);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "CHOISISSEZ 1 AMÉLIORATION", null), null, this.fb, null);
        this.title.set_textAlign(h2d.Align.MultilineCenter);
        var zzSmooth5: Null<Bool> = null;
        var fb2: h2d.Object<Dynamic> = this.fb;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fb2 != null) {
            fb2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth5 != null) {
            hSprite.smooth = zzSmooth5;
        }
        this.line = hSprite;
        this.line.alpha = 0.2;
        var var45: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(1);
        var45[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var45));
        this.fTier = new h2d.Flow(this.fb);
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        switch (this.ii.kind) {
            case Weapon(enumParam381):
                var61 = enumParam381;
            case Active(enumParam382):
                var61 = enumParam382;
            case Talisman(enumParam383):
                var61 = enumParam383;
            case BagItem(enumParam384):
                var61 = enumParam384;
            case __D_Passive:
                var61 = null;
            case Consumable(enumParam385):
                var61 = enumParam385;
            case PreciousLoot(enumParam386):
                var61 = enumParam386;
            case Meta(enumParam387):
                var61 = enumParam387;
            case Perk(enumParam388):
                var61 = enumParam388;
            case Skin(enumParam389):
                var61 = enumParam389;
            case Head(enumParam390):
                var61 = enumParam390;
            case Aspect(enumParam391):
                var61 = enumParam391;
            case BossRushStatueUnlock(enumParam392):
                var61 = enumParam392;
        }
        var var62: String = "AnyUp";
        if (var61 != "AnyUp") {
            switch (this.ii.kind) {
                case Weapon(enumParam417):
                    var62 = enumParam417;
                case Active(enumParam418):
                    var62 = enumParam418;
                case Talisman(enumParam419):
                    var62 = enumParam419;
                case BagItem(enumParam420):
                    var62 = enumParam420;
                case __D_Passive:
                    var62 = null;
                case Consumable(enumParam421):
                    var62 = enumParam421;
                case PreciousLoot(enumParam422):
                    var62 = enumParam422;
                case Meta(enumParam423):
                    var62 = enumParam423;
                case Perk(enumParam424):
                    var62 = enumParam424;
                case Skin(enumParam425):
                    var62 = enumParam425;
                case Head(enumParam426):
                    var62 = enumParam426;
                case Aspect(enumParam427):
                    var62 = enumParam427;
                case BossRushStatueUnlock(enumParam428):
                    var62 = enumParam428;
            }
            var65 = var62 == "BTUp";
        } else {
            var65 = true;
        }
        if (!var65) {
            switch (this.ii.kind) {
                case Weapon(enumParam429):
                    var62 = enumParam429;
                case Active(enumParam430):
                    var62 = enumParam430;
                case Talisman(enumParam431):
                    var62 = enumParam431;
                case BagItem(enumParam432):
                    var62 = enumParam432;
                case __D_Passive:
                    var62 = null;
                case Consumable(enumParam433):
                    var62 = enumParam433;
                case PreciousLoot(enumParam434):
                    var62 = enumParam434;
                case Meta(enumParam435):
                    var62 = enumParam435;
                case Perk(enumParam436):
                    var62 = enumParam436;
                case Skin(enumParam437):
                    var62 = enumParam437;
                case Head(enumParam438):
                    var62 = enumParam438;
                case Aspect(enumParam439):
                    var62 = enumParam439;
                case BossRushStatueUnlock(enumParam440):
                    var62 = enumParam440;
            }
            var66 = var62 == "BSUp";
        } else {
            var66 = true;
        }
        if (!var66) {
            switch (this.ii.kind) {
                case Weapon(enumParam441):
                    var62 = enumParam441;
                case Active(enumParam442):
                    var62 = enumParam442;
                case Talisman(enumParam443):
                    var62 = enumParam443;
                case BagItem(enumParam444):
                    var62 = enumParam444;
                case __D_Passive:
                    var62 = null;
                case Consumable(enumParam445):
                    var62 = enumParam445;
                case PreciousLoot(enumParam446):
                    var62 = enumParam446;
                case Meta(enumParam447):
                    var62 = enumParam447;
                case Perk(enumParam448):
                    var62 = enumParam448;
                case Skin(enumParam449):
                    var62 = enumParam449;
                case Head(enumParam450):
                    var62 = enumParam450;
                case Aspect(enumParam451):
                    var62 = enumParam451;
                case BossRushStatueUnlock(enumParam452):
                    var62 = enumParam452;
            }
            hasBr = var62 == "QuarterUp";
        } else {
            hasBr = true;
        }
        switch (this.ii.kind) {
            case Weapon(enumParam393):
                var62 = enumParam393;
            case Active(enumParam394):
                var62 = enumParam394;
            case Talisman(enumParam395):
                var62 = enumParam395;
            case BagItem(enumParam396):
                var62 = enumParam396;
            case __D_Passive:
                var62 = null;
            case Consumable(enumParam397):
                var62 = enumParam397;
            case PreciousLoot(enumParam398):
                var62 = enumParam398;
            case Meta(enumParam399):
                var62 = enumParam399;
            case Perk(enumParam400):
                var62 = enumParam400;
            case Skin(enumParam401):
                var62 = enumParam401;
            case Head(enumParam402):
                var62 = enumParam402;
            case Aspect(enumParam403):
                var62 = enumParam403;
            case BossRushStatueUnlock(enumParam404):
                var62 = enumParam404;
        }
        var var220: String = "AnyUp";
        if (var62 != "AnyUp") {
            switch (this.ii.kind) {
                case Weapon(enumParam453):
                    var220 = enumParam453;
                case Active(enumParam454):
                    var220 = enumParam454;
                case Talisman(enumParam455):
                    var220 = enumParam455;
                case BagItem(enumParam456):
                    var220 = enumParam456;
                case __D_Passive:
                    var220 = null;
                case Consumable(enumParam457):
                    var220 = enumParam457;
                case PreciousLoot(enumParam458):
                    var220 = enumParam458;
                case Meta(enumParam459):
                    var220 = enumParam459;
                case Perk(enumParam460):
                    var220 = enumParam460;
                case Skin(enumParam461):
                    var220 = enumParam461;
                case Head(enumParam462):
                    var220 = enumParam462;
                case Aspect(enumParam463):
                    var220 = enumParam463;
                case BossRushStatueUnlock(enumParam464):
                    var220 = enumParam464;
            }
            var70 = var220 == "BTUp";
        } else {
            var70 = true;
        }
        if (!var70) {
            switch (this.ii.kind) {
                case Weapon(enumParam465):
                    var220 = enumParam465;
                case Active(enumParam466):
                    var220 = enumParam466;
                case Talisman(enumParam467):
                    var220 = enumParam467;
                case BagItem(enumParam468):
                    var220 = enumParam468;
                case __D_Passive:
                    var220 = null;
                case Consumable(enumParam469):
                    var220 = enumParam469;
                case PreciousLoot(enumParam470):
                    var220 = enumParam470;
                case Meta(enumParam471):
                    var220 = enumParam471;
                case Perk(enumParam472):
                    var220 = enumParam472;
                case Skin(enumParam473):
                    var220 = enumParam473;
                case Head(enumParam474):
                    var220 = enumParam474;
                case Aspect(enumParam475):
                    var220 = enumParam475;
                case BossRushStatueUnlock(enumParam476):
                    var220 = enumParam476;
            }
            var71 = var220 == "TSUp";
        } else {
            var71 = true;
        }
        if (!var71) {
            switch (this.ii.kind) {
                case Weapon(enumParam477):
                    var220 = enumParam477;
                case Active(enumParam478):
                    var220 = enumParam478;
                case Talisman(enumParam479):
                    var220 = enumParam479;
                case BagItem(enumParam480):
                    var220 = enumParam480;
                case __D_Passive:
                    var220 = null;
                case Consumable(enumParam481):
                    var220 = enumParam481;
                case PreciousLoot(enumParam482):
                    var220 = enumParam482;
                case Meta(enumParam483):
                    var220 = enumParam483;
                case Perk(enumParam484):
                    var220 = enumParam484;
                case Skin(enumParam485):
                    var220 = enumParam485;
                case Head(enumParam486):
                    var220 = enumParam486;
                case Aspect(enumParam487):
                    var220 = enumParam487;
                case BossRushStatueUnlock(enumParam488):
                    var220 = enumParam488;
            }
            hasTa = var220 == "QuarterUp";
        } else {
            hasTa = true;
        }
        switch (this.ii.kind) {
            case Weapon(enumParam405):
                var220 = enumParam405;
            case Active(enumParam406):
                var220 = enumParam406;
            case Talisman(enumParam407):
                var220 = enumParam407;
            case BagItem(enumParam408):
                var220 = enumParam408;
            case __D_Passive:
                var220 = null;
            case Consumable(enumParam409):
                var220 = enumParam409;
            case PreciousLoot(enumParam410):
                var220 = enumParam410;
            case Meta(enumParam411):
                var220 = enumParam411;
            case Perk(enumParam412):
                var220 = enumParam412;
            case Skin(enumParam413):
                var220 = enumParam413;
            case Head(enumParam414):
                var220 = enumParam414;
            case Aspect(enumParam415):
                var220 = enumParam415;
            case BossRushStatueUnlock(enumParam416):
                var220 = enumParam416;
        }
        var var287: String = "AnyUp";
        if (var220 != "AnyUp") {
            switch (this.ii.kind) {
                case Weapon(enumParam489):
                    var287 = enumParam489;
                case Active(enumParam490):
                    var287 = enumParam490;
                case Talisman(enumParam491):
                    var287 = enumParam491;
                case BagItem(enumParam492):
                    var287 = enumParam492;
                case __D_Passive:
                    var287 = null;
                case Consumable(enumParam493):
                    var287 = enumParam493;
                case PreciousLoot(enumParam494):
                    var287 = enumParam494;
                case Meta(enumParam495):
                    var287 = enumParam495;
                case Perk(enumParam496):
                    var287 = enumParam496;
                case Skin(enumParam497):
                    var287 = enumParam497;
                case Head(enumParam498):
                    var287 = enumParam498;
                case Aspect(enumParam499):
                    var287 = enumParam499;
                case BossRushStatueUnlock(enumParam500):
                    var287 = enumParam500;
            }
            var74 = var287 == "TSUp";
        } else {
            var74 = true;
        }
        if (!var74) {
            switch (this.ii.kind) {
                case Weapon(enumParam501):
                    var287 = enumParam501;
                case Active(enumParam502):
                    var287 = enumParam502;
                case Talisman(enumParam503):
                    var287 = enumParam503;
                case BagItem(enumParam504):
                    var287 = enumParam504;
                case __D_Passive:
                    var287 = null;
                case Consumable(enumParam505):
                    var287 = enumParam505;
                case PreciousLoot(enumParam506):
                    var287 = enumParam506;
                case Meta(enumParam507):
                    var287 = enumParam507;
                case Perk(enumParam508):
                    var287 = enumParam508;
                case Skin(enumParam509):
                    var287 = enumParam509;
                case Head(enumParam510):
                    var287 = enumParam510;
                case Aspect(enumParam511):
                    var287 = enumParam511;
                case BossRushStatueUnlock(enumParam512):
                    var287 = enumParam512;
            }
            var75 = var287 == "BSUp";
        } else {
            var75 = true;
        }
        if (!var75) {
            switch (this.ii.kind) {
                case Weapon(enumParam513):
                    var287 = enumParam513;
                case Active(enumParam514):
                    var287 = enumParam514;
                case Talisman(enumParam515):
                    var287 = enumParam515;
                case BagItem(enumParam516):
                    var287 = enumParam516;
                case __D_Passive:
                    var287 = null;
                case Consumable(enumParam517):
                    var287 = enumParam517;
                case PreciousLoot(enumParam518):
                    var287 = enumParam518;
                case Meta(enumParam519):
                    var287 = enumParam519;
                case Perk(enumParam520):
                    var287 = enumParam520;
                case Skin(enumParam521):
                    var287 = enumParam521;
                case Head(enumParam522):
                    var287 = enumParam522;
                case Aspect(enumParam523):
                    var287 = enumParam523;
                case BossRushStatueUnlock(enumParam524):
                    var287 = enumParam524;
            }
            hasSu = var287 == "QuarterUp";
        } else {
            hasSu = true;
        }
        for (p in hero.inventory.getAllPerks()) {
            if (p.isAffectedByTier(hero, "Brutality") && hasBr || p.isAffectedByTier(hero, "Tactic") && hasTa || p.isAffectedByTier(hero, "Survival") && hasSu) {
                this.hasPerkAffected = true;
                break;
            }
        }
        this.fTier.onBeforeReflow = function(): Void {
            var var17: String;
            var var26: Bool;
            this.fTier.removeChildren();
            var fTier3: h2d.Flow = this.fTier;
            var fTier2: h2d.Flow = this.fTier;
            var var42: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var v02: Null<Float> = (cast Data.gui.byId.get("co_windowWid") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_windowWid";
            }
            var var45: Float = var42 * (cast(v02, Float) * 0.01);
            switch (this.ii.kind) {
                case Weapon(enumParam128):
                    var17 = enumParam128;
                case Active(enumParam129):
                    var17 = enumParam129;
                case Talisman(enumParam130):
                    var17 = enumParam130;
                case BagItem(enumParam131):
                    var17 = enumParam131;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam132):
                    var17 = enumParam132;
                case PreciousLoot(enumParam133):
                    var17 = enumParam133;
                case Meta(enumParam134):
                    var17 = enumParam134;
                case Perk(enumParam135):
                    var17 = enumParam135;
                case Skin(enumParam136):
                    var17 = enumParam136;
                case Head(enumParam137):
                    var17 = enumParam137;
                case Aspect(enumParam138):
                    var17 = enumParam138;
                case BossRushStatueUnlock(enumParam139):
                    var17 = enumParam139;
            }
            var var24: String = "AnyUp";
            if (var17 != "AnyUp") {
                switch (this.ii.kind) {
                    case Weapon(enumParam140):
                        var24 = enumParam140;
                    case Active(enumParam141):
                        var24 = enumParam141;
                    case Talisman(enumParam142):
                        var24 = enumParam142;
                    case BagItem(enumParam143):
                        var24 = enumParam143;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam144):
                        var24 = enumParam144;
                    case PreciousLoot(enumParam145):
                        var24 = enumParam145;
                    case Meta(enumParam146):
                        var24 = enumParam146;
                    case Perk(enumParam147):
                        var24 = enumParam147;
                    case Skin(enumParam148):
                        var24 = enumParam148;
                    case Head(enumParam149):
                        var24 = enumParam149;
                    case Aspect(enumParam150):
                        var24 = enumParam150;
                    case BossRushStatueUnlock(enumParam151):
                        var24 = enumParam151;
                }
                var26 = var24 == "QuarterUp";
            } else {
                var26 = true;
            }
            var tierWid: Float;
            tierWid = var45 * (var26 ? 1.0 : 0.6666666666666666);
            fTier3.set_minWidth(fTier2.set_maxWidth(Std.int(tierWid)));
            this.fTier.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
            this.tiers = ([] : Array<Pkg_ui_TierSelect_TierInfo>);
            if (hasBr) {
                this.addTier(this.get_tiersWid(), this.get_tiersHei(), tool.InventItem.fromItem("BrutalityUp", null), "Brutality");
            }
            if (hasTa) {
                this.addTier(this.get_tiersWid(), this.get_tiersHei(), tool.InventItem.fromItem("TacticUp", null), "Tactic");
            }
            if (hasSu) {
                this.addTier(this.get_tiersWid(), this.get_tiersHei(), tool.InventItem.fromItem("SurvivalUp", null), "Survival");
            }
            this.fTier.addChild(this.selection);
            this.fTier.getProperties(this.selection).set_isAbsolute(true);
        };
        this.curTierId = 0;
        this.firstOnResize();
        var fb3: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var357 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var357 = hxd.Window.getInstance().get_height();
        }
        fb3.posChanged = true;
        fb3.y -= var357;
        this.fControlLabel.alpha = 0.0;
        
        
        

        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    }, null, this.fb.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        
        
        
        

        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, 100.0);
    };
    }

    public function get_tiersWid(): Int {
        var var6: String;
        var var9: Bool;
        var iiKind: tool.InventItemKind = this.ii.kind;
        switch (iiKind) {
            case Weapon(enumParam45):
                var6 = enumParam45;
            case Active(enumParam46):
                var6 = enumParam46;
            case Talisman(enumParam47):
                var6 = enumParam47;
            case BagItem(enumParam48):
                var6 = enumParam48;
            case __D_Passive:
                var6 = null;
            case Consumable(enumParam49):
                var6 = enumParam49;
            case PreciousLoot(enumParam50):
                var6 = enumParam50;
            case Meta(enumParam51):
                var6 = enumParam51;
            case Perk(enumParam52):
                var6 = enumParam52;
            case Skin(enumParam53):
                var6 = enumParam53;
            case Head(enumParam54):
                var6 = enumParam54;
            case Aspect(enumParam55):
                var6 = enumParam55;
            case BossRushStatueUnlock(enumParam56):
                var6 = enumParam56;
        }
        var var7: String = "AnyUp";
        if (var6 != "AnyUp") {
            var iiKind2: tool.InventItemKind = this.ii.kind;
            switch (iiKind2) {
                case Weapon(enumParam57):
                    var7 = enumParam57;
                case Active(enumParam58):
                    var7 = enumParam58;
                case Talisman(enumParam59):
                    var7 = enumParam59;
                case BagItem(enumParam60):
                    var7 = enumParam60;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam61):
                    var7 = enumParam61;
                case PreciousLoot(enumParam62):
                    var7 = enumParam62;
                case Meta(enumParam63):
                    var7 = enumParam63;
                case Perk(enumParam64):
                    var7 = enumParam64;
                case Skin(enumParam65):
                    var7 = enumParam65;
                case Head(enumParam66):
                    var7 = enumParam66;
                case Aspect(enumParam67):
                    var7 = enumParam67;
                case BossRushStatueUnlock(enumParam68):
                    var7 = enumParam68;
            }
            var9 = var7 == "QuarterUp";
        } else {
            var9 = true;
        }
        return Std.int(cast(this.fTier.minWidth, Int) / (var9 ? 3 : 2));
    }

    public function get_tiersHei(): Int {
        var var18: Float = pr.Game.ME.hud.leftFlowT.localToGlobal(null).y - Std.int(this.get_pixelScale() * 30.0) * 2;
        var var19: Int = (this.hasPerkAffected ? 0 : Std.int(this.get_pixelScale() * 40.0));
        return Std.int(var18 - var19);
    }

    public function firstOnResize(): Void {
        this.onResize();
    }

    public function addTier(wid: Int, hei: Int, ii: tool.InventItem, mainTier: String): Void {
        var tierInfo: Pkg_ui_TierSelect_TierInfo = new Pkg_ui_TierSelect_TierInfo(this.fTier, this.hero, wid, hei, ii, mainTier);
        tierInfo.inter.onMove = (this_) -> {
        var curTierId2: Int = this.curTierId;
        if (curTierId2 != this.tiers.indexOf(tierInfo, null)) {
            var indexOf2: Int = this.tiers.indexOf(tierInfo, null);
            this.select(indexOf2);
        }
        return;
    };
        tierInfo.inter.onClick = function(e: hxd.Event) {
        if (!this.closing) {
            this.validate();
        }
    };
        this.tiers.push(tierInfo);
        var tw2: Tweenie = this.tw;
        var curTierId3: Int = this.curTierId;
        var indexOf3: Int = this.tiers.indexOf(tierInfo, null);
        tierInfo.setSelected(tw2, curTierId3 == indexOf3, true);
    }

    public function select(id: Int, instant: Bool = false): Void {
        var layoutKey: String;
        if (id == this.tiers.length) {
            id = 0;
        }
        if (id < 0) {
            id = this.tiers.length - 1;
        }
        var prevId: Int = this.curTierId;
        this.curTierId = id;
        if (prevId != this.curTierId) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        this.tw.completeAll();
        if (instant) {
            var selection2: h2d.TileGroup.ScaleGrid = this.selection;
            var var62: Float = this.tiers[this.curTierId].wrapper.x - Std.int(this.get_pixelScale() * 4.0);
            var var74: Float = this.tiers[this.curTierId].wrapper.y - Std.int(this.get_pixelScale() * 4.0);
            selection2.posChanged = true;
            selection2.x = var62;
            selection2.posChanged = true;
            selection2.y = var74;
            var selection4: h2d.TileGroup.ScaleGrid = this.selection;
            var wid2: Int = this.tiers[this.curTierId].wid;
            var var34: Int = Std.int(this.get_pixelScale() * 7.0);
            var pixelScale: Float = this.get_pixelScale();
            selection4.set_width(Std.int((wid2 + var34) / pixelScale));
            var selection3: h2d.TileGroup.ScaleGrid = this.selection;
            var hei2: Int = this.tiers[this.curTierId].hei;
            var var35: Int = Std.int(this.get_pixelScale() * 8.0);
            var pixelScale2: Float = this.get_pixelScale();
            selection3.set_height(Std.int((hei2 + var35) / pixelScale2));
        } else {
            var tw2: Tweenie = this.tw;
            var var128: Float = this.tiers[this.curTierId].wrapper.x - Std.int(this.get_pixelScale() * 4.0);
            layoutKey = "ts_speedCursor";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            
            
            
            

            var _tween: Tween = tw2.create_(function(): Dynamic { return this.selection.x; }, function(_setV: Dynamic) {
        var arg0Selection: h2d.TileGroup.ScaleGrid = this.selection;
        arg0Selection.posChanged = true;
        arg0Selection.x = cast(_setV, Float);
    }, null, var128, TType.TEaseOut, cast(v02, Float) * 1000.0);
            var tw3: Tweenie = this.tw;
            var var152: Float = this.tiers[this.curTierId].wrapper.y - Std.int(this.get_pixelScale() * 4.0);
            layoutKey = "ts_speedCursor";
            var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            
            
            
            

            _tween = tw3.create_(function(): Dynamic { return this.selection.y; }, function(_setV: Dynamic) {
        var arg0Selection: h2d.TileGroup.ScaleGrid = this.selection;
        arg0Selection.posChanged = true;
        arg0Selection.y = cast(_setV, Float);
    }, null, var152, TType.TEaseOut, cast(v03, Float) * 1000.0);
            var tw4: Tweenie = this.tw;
            var wid3: Int = this.tiers[this.curTierId].wid;
            var var184: Int = Std.int(this.get_pixelScale() * 7.0);
            var pixelScale3: Float = this.get_pixelScale();
            var var189: Float = (wid3 + var184) / pixelScale3;
            layoutKey = "ts_speedCursor";
            var v04: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            
            
            
            

            _tween = tw4.create_(function(): Dynamic { return this.selection.width; }, function(_setV: Dynamic): Void { this.selection.set_width(cast(_setV, Int)); }, null, var189, TType.TEaseOut, cast(v04, Float) * 1000.0);
            var tw5: Tweenie = this.tw;
            var hei3: Int = this.tiers[this.curTierId].hei;
            var var221: Int = Std.int(this.get_pixelScale() * 8.0);
            var pixelScale4: Float = this.get_pixelScale();
            var var226: Float = (hei3 + var221) / pixelScale4;
            layoutKey = "ts_speedCursor";
            var v05: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            
            
            
            

            _tween = tw5.create_(function(): Dynamic { return this.selection.height; }, function(_setV: Dynamic): Void { this.selection.set_height(cast(_setV, Int)); }, null, var226, TType.TEaseOut, cast(v05, Float) * 1000.0);
        }
        for (tier in this.tiers) {
            tier.setSelected(this.tw, this.tiers[this.curTierId] == tier, instant);
        }
        this.updateCursor();
    }

    public function updateCursor(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var19: String;
        if (!this.closing && pr.Game.ME != null) {
            pr.Game.ME.hud.hideBuffs();
            var hud2: HUD = pr.Game.ME.hud;
            var hero2: en.Hero = this.hero;
            var ii2: tool.InventItem = this.tiers[this.curTierId].ii;
            if (ii2._itemData == null) {
                dataItem = Data.item;
                kind2 = ii2.kind;
                switch (kind2) {
                    case Weapon(enumParam44):
                        var19 = enumParam44;
                    case Active(enumParam45):
                        var19 = enumParam45;
                    case Talisman(enumParam46):
                        var19 = enumParam46;
                    case BagItem(enumParam47):
                        var19 = enumParam47;
                    case __D_Passive:
                        var19 = null;
                    case Consumable(enumParam48):
                        var19 = enumParam48;
                    case PreciousLoot(enumParam49):
                        var19 = enumParam49;
                    case Meta(enumParam50):
                        var19 = enumParam50;
                    case Perk(enumParam51):
                        var19 = enumParam51;
                    case Skin(enumParam52):
                        var19 = enumParam52;
                    case Head(enumParam53):
                        var19 = enumParam53;
                    case Aspect(enumParam54):
                        var19 = enumParam54;
                    case BossRushStatueUnlock(enumParam55):
                        var19 = enumParam55;
                }
                ii2._itemData = dataItem.byId.get(var19);
            }
            hud2.showBuffFor(hero2, ii2._itemData.tier1);
        }
    }

    public function validate(): Void {
        var var14: String;
        this.select(this.curTierId);
        this.hero.applyItemPickEffect(this.sourceEnt, this.tiers[this.curTierId].ii);
        var iiKind: tool.InventItemKind = this.tiers[this.curTierId].ii.kind;
        switch (iiKind) {
            case Weapon(enumParam88):
                var14 = enumParam88;
            case Active(enumParam89):
                var14 = enumParam89;
            case Talisman(enumParam90):
                var14 = enumParam90;
            case BagItem(enumParam91):
                var14 = enumParam91;
            case __D_Passive:
                var14 = null;
            case Consumable(enumParam92):
                var14 = enumParam92;
            case PreciousLoot(enumParam93):
                var14 = enumParam93;
            case Meta(enumParam94):
                var14 = enumParam94;
            case Perk(enumParam95):
                var14 = enumParam95;
            case Skin(enumParam96):
                var14 = enumParam96;
            case Head(enumParam97):
                var14 = enumParam97;
            case Aspect(enumParam98):
                var14 = enumParam98;
            case BossRushStatueUnlock(enumParam99):
                var14 = enumParam99;
        }
        pr.Game.ME.data.tierDistribution.registerPick(var14, null);
        this.closing = true;
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.hideBuffs();
            pr.Game.ME.resume();
        }
        var tween: Tween = this.tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 0.0, null, 100.0);
        var tween2: Tween = this.tw.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic): Void { var fb2: ui.FlowBox = this.fb; fb2.posChanged = true; fb2.y = cast(_setV, Float); }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
        tween2.onEnd = function(): Void { this.destroyed = true; };
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.showRightAndPerks(null);
        }
    }

    public override function onResize(): Void {
        super.onResize();
        this.fTier.reflow();
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var var55: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.title).paddingBottom = var55;
        this.title.onResize();
        var line2: HSprite = this.line;
        var fTierMinWidth: Null<Int> = this.fTier.minWidth;
        var var60: Float = this.get_pixelScale() * 12.0;
        var var61: Int = cast(fTierMinWidth, Int) - Std.int(var60);
        var line3: HSprite = this.line;
        var offset: h2d.col.IPoint;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData2: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData2.x, frameData2.y);
            line3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            offset = new h2d.col.IPoint();
            var pivot1: SpritePivot = line3.pivot;
            if (!pivot1.isUndefined && !pivot1.usingFactor) {
                offset.x = -Std.int(line3.pivot.coordX + realX2);
                offset.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                var pivot2: SpritePivot = line3.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    offset.x = -Std.int(realWid2 * line3.pivot.centerFactorX + realX2);
                    offset.y = -Std.int(realHei2 * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            offset = new h2d.col.IPoint();
            var pivot3: SpritePivot = line3.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                offset.x = -Std.int(line3.pivot.coordX);
                offset.y = -Std.int(line3.pivot.coordY);
            } else {
                var pivot4: SpritePivot = line3.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    offset.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    offset.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = offset.x;
        line3.rawTile.dy = offset.y;
        line2.posChanged = true;
        line2.scaleX = var61 / line3.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line4.posChanged = true;
        line4.scaleY = pixelScale;
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        var var135: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var fbBox: UIBox = this.fb.box;
        var var148: Float = Std.int(var135 - (fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2)) >> 1;
        var y2: Float = pr.Game.ME.hud.leftFlowT.localToGlobal(null).y;
        var fbBox2: UIBox = this.fb.box;
        var var167: Int = Std.int(y2 - (fbBox2.hei + Std.int(fbBox2.padV * fbBox2.get_pixelScale()) * 2)) >> 1;
        fb2.posChanged = true;
        fb2.x = var148;
        fb2.posChanged = true;
        fb2.y = var167;
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        var pixelScale2: Float = this.get_pixelScale();
        selection2.posChanged = true;
        selection2.scaleX = pixelScale2;
        selection2.posChanged = true;
        selection2.scaleY = pixelScale2;
        this.select(this.curTierId, true);
    }

    public override function update(): Void {
        super.update();
        if (this.controller != null) {
            var var122: Bool;
            if (this.curTierId < this.tiers.length - 1) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var rtInputAction311: Int = 13;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    var parent2: tool.Controller = controller2.parent;
                    var var102: Bool;
                    if (!parent2.padIsDown(parent2.get_bindings().padA[rtInputAction311]) && !parent2.padIsDown(parent2.get_bindings().padB[rtInputAction311]) && !parent2.padIsDown(parent2.get_bindings().padC[rtInputAction311])) {
                        var var68: Int = parent2.get_bindings().primary[rtInputAction311];
                        var var18: Bool;
                        if (!((parent2.mode & tool.Controller.ENABLE_KEY == 0 || var68 < 0 ? false : hxd.Key.isDown(var68)))) {
                            var var80: Int = parent2.get_bindings().secondary[rtInputAction311];
                            if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var80 < 0) {
                                var18 = false;
                            } else {
                                var18 = hxd.Key.isDown(var80);
                            }
                        } else {
                            var18 = true;
                        }
                        if (!var18) {
                            var var92: Int = parent2.get_bindings().third[rtInputAction311];
                            var102 = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var92 < 0 ? false : hxd.Key.isDown(var92));
                        } else {
                            var102 = true;
                        }
                    } else {
                        var102 = true;
                    }
                    var122 = var102 || parent2.padIsDown(parent2.defaultInputsForDir(rtInputAction311)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(rtInputAction311)[1]);
                } else {
                    var122 = false;
                }
            } else {
                var122 = false;
            }
            if (var122 && !this.cd.fastCheck.exists(54525952)) {
                this.select(this.curTierId + 1);
                var cdOwner1: libs.Cooldown = this.cd;
                var cdFps1: libs.Cooldown = this.cd;
                cdOwner1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var var326: Bool;
            if (this.curTierId > 0) {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var rtInputAction3146: Int = 11;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    var parent3: tool.Controller = controller3.parent;
                    var var306: Bool;
                    if (!parent3.padIsDown(parent3.get_bindings().padA[rtInputAction3146]) && !parent3.padIsDown(parent3.get_bindings().padB[rtInputAction3146]) && !parent3.padIsDown(parent3.get_bindings().padC[rtInputAction3146])) {
                        var var268: Int = parent3.get_bindings().primary[rtInputAction3146];
                        var var292: Bool;
                        if (!((parent3.mode & tool.Controller.ENABLE_KEY == 0 || var268 < 0 ? false : hxd.Key.isDown(var268)))) {
                            var var282: Int = parent3.get_bindings().secondary[rtInputAction3146];
                            if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var282 < 0) {
                                var292 = false;
                            } else {
                                var292 = hxd.Key.isDown(var282);
                            }
                        } else {
                            var292 = true;
                        }
                        if (!var292) {
                            var var296: Int = parent3.get_bindings().third[rtInputAction3146];
                            var306 = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var296 < 0 ? false : hxd.Key.isDown(var296));
                        } else {
                            var306 = true;
                        }
                    } else {
                        var306 = true;
                    }
                    var326 = var306 || parent3.padIsDown(parent3.defaultInputsForDir(rtInputAction3146)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(rtInputAction3146)[1]);
                } else {
                    var326 = false;
                }
            } else {
                var326 = false;
            }
            if (var326 && !this.cd.fastCheck.exists(54525952)) {
                this.select(this.curTierId - 1);
                var cdOwner2: libs.Cooldown = this.cd;
                var cdFps2: libs.Cooldown = this.cd;
                cdOwner2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            this.checkForFastCancel();
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var520: Bool;
            var rtInputAction5968: Int = 14;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                var parent4: tool.Controller = controller4.parent;
                if (!parent4.padIsPressed(parent4.get_bindings().padA[rtInputAction5968]) && !parent4.padIsPressed(parent4.get_bindings().padB[rtInputAction5968]) && !parent4.padIsPressed(parent4.get_bindings().padC[rtInputAction5968])) {
                    var var482: Int = parent4.get_bindings().primary[rtInputAction5968];
                    var var506: Bool;
                    if (!((parent4.mode & tool.Controller.ENABLE_KEY == 0 || var482 < 0 ? false : hxd.Key.isPressed(var482)))) {
                        var var496: Int = parent4.get_bindings().secondary[rtInputAction5968];
                        if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || var496 < 0) {
                            var506 = false;
                        } else {
                            var506 = hxd.Key.isPressed(var496);
                        }
                    } else {
                        var506 = true;
                    }
                    if (!var506) {
                        var var510: Int = parent4.get_bindings().third[rtInputAction5968];
                        var520 = (parent4.mode & tool.Controller.ENABLE_KEY == 0 || var510 < 0 ? false : hxd.Key.isPressed(var510));
                    } else {
                        var520 = true;
                    }
                } else {
                    var520 = true;
                }
            } else {
                var520 = false;
            }
            if (var520) {
                this.validate();
            }
        }
        this.selectionBlinkTime += this.tmod;
    }

    public function checkForFastCancel(): Void {
        var var18: Bool;
        var var93: Bool;
        var var178: Bool;
        var var192: Bool;
        var var212: Bool;
        var var215: Bool;
    var rtMotionDefault4497: Bool;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var var113: Bool = controller2.isDownDir(13);
        if (!var113) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction2497: Int = 11;
            var212 = controller3.isDownDir(11);
            var215 = !var212;
            var212 = var215;
        } else {
            rtMotionDefault4497 = false;
            var212 = rtMotionDefault4497;
        }
        if (var212) {
            var cd2: Cooldown = this.cd;
            for (var26 in cd2.cdList) {
                if (var26.k == 218103808) {
                    cd2.cdList.remove(var26);
                    var26.frames = 0.0;
                    var26.cb = null;
                    cd2.fastCheck.remove(var26.k);
                    break;
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.selectionAlphaOverride != null) {
            this.selection.alpha = cast(this.selectionAlphaOverride, Float);
        } else {
            var var17: Float = this.selectionBlinkTime * 0.1;
            var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
            }
            var var22: Float = 0.2 * Math.cos(var17 * cast(v02, Float));
            this.selection.alpha = 0.8 + var22;
        }
    }

    public static function __anon_37610(hasBr: __ClosureCtx_24360): Void {
        var var17: String;
        var var26: Bool;
        (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).fTier.removeChildren();
        var fTier3: h2d.Flow = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).fTier;
        var fTier2: h2d.Flow = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).fTier;
        var var42: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var v02: Null<Float> = (cast Data.gui.byId.get("co_windowWid") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_windowWid";
        }
        var var45: Float = var42 * (cast(v02, Float) * 0.01);
        var iiKind: tool.InventItemKind = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).ii.kind;
        switch (iiKind) {
            case Weapon(enumParam128):
                var17 = enumParam128;
            case Active(enumParam129):
                var17 = enumParam129;
            case Talisman(enumParam130):
                var17 = enumParam130;
            case BagItem(enumParam131):
                var17 = enumParam131;
            case __D_Passive:
                var17 = null;
            case Consumable(enumParam132):
                var17 = enumParam132;
            case PreciousLoot(enumParam133):
                var17 = enumParam133;
            case Meta(enumParam134):
                var17 = enumParam134;
            case Perk(enumParam135):
                var17 = enumParam135;
            case Skin(enumParam136):
                var17 = enumParam136;
            case Head(enumParam137):
                var17 = enumParam137;
            case Aspect(enumParam138):
                var17 = enumParam138;
            case BossRushStatueUnlock(enumParam139):
                var17 = enumParam139;
        }
        var var24: String = "AnyUp";
        if (var17 != "AnyUp") {
            var iiKind2: tool.InventItemKind = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).ii.kind;
            switch (iiKind2) {
                case Weapon(enumParam140):
                    var24 = enumParam140;
                case Active(enumParam141):
                    var24 = enumParam141;
                case Talisman(enumParam142):
                    var24 = enumParam142;
                case BagItem(enumParam143):
                    var24 = enumParam143;
                case __D_Passive:
                    var24 = null;
                case Consumable(enumParam144):
                    var24 = enumParam144;
                case PreciousLoot(enumParam145):
                    var24 = enumParam145;
                case Meta(enumParam146):
                    var24 = enumParam146;
                case Perk(enumParam147):
                    var24 = enumParam147;
                case Skin(enumParam148):
                    var24 = enumParam148;
                case Head(enumParam149):
                    var24 = enumParam149;
                case Aspect(enumParam150):
                    var24 = enumParam150;
                case BossRushStatueUnlock(enumParam151):
                    var24 = enumParam151;
            }
            var26 = var24 == "QuarterUp";
        } else {
            var26 = true;
        }
        fTier3.set_minWidth(fTier2.set_maxWidth(Std.int(var45 * (var26 ? 1.0 : 0.6666666666666666))));
        (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).fTier.set_horizontalSpacing(Std.int((switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_pixelScale() * 5.0));
        (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).tiers = ([] : Array<Pkg_ui_TierSelect_TierInfo>);
        if ((switch (hasBr) { case __ClosureCtx_24360.Ctx(__param, _, _, _): __param; })) {
            var tiersWid: Int = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_tiersWid();
            var tiersHei: Int = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_tiersHei();
            var fromItem2: tool.InventItem = tool.InventItem.fromItem("BrutalityUp", null);
            (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).addTier(tiersWid, tiersHei, fromItem2, "Brutality");
        }
        if ((switch (hasBr) { case __ClosureCtx_24360.Ctx(_, __param, _, _): __param; })) {
            var tiersWid2: Int = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_tiersWid();
            var tiersHei2: Int = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_tiersHei();
            var fromItem3: tool.InventItem = tool.InventItem.fromItem("TacticUp", null);
            (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).addTier(tiersWid2, tiersHei2, fromItem3, "Tactic");
        }
        if ((switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, __param, _): __param; })) {
            var tiersWid3: Int = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_tiersWid();
            var tiersHei3: Int = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_tiersHei();
            var fromItem4: tool.InventItem = tool.InventItem.fromItem("SurvivalUp", null);
            (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).addTier(tiersWid3, tiersHei3, fromItem4, "Survival");
        }
        (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).fTier.addChild((switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).selection);
        (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).fTier.getProperties((switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).selection).set_isAbsolute(true);
    }
}
