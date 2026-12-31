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
        var item: Rows.ItemRow2;
        var item2: Rows.ItemRow2;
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
        this.fName.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.fName.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        {
            var fName: h2d.Flow = this.fName;
            var n: Int = Std.int(this.get_pixelScale() * 5.0);
            fName.set_paddingTop(n);
            fName.set_paddingBottom(n);
        }
        var iiKind: tool.InventItemKind = ii.kind;
        var enumParam: String;
        switch (iiKind) {
            case Weapon(enumParam2643):
                enumParam = enumParam2643;
            case Active(enumParam2644):
                enumParam = enumParam2644;
            case Talisman(enumParam2645):
                enumParam = enumParam2645;
            case BagItem(enumParam2646):
                enumParam = enumParam2646;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam2647):
                enumParam = enumParam2647;
            case PreciousLoot(enumParam2648):
                enumParam = enumParam2648;
            case Meta(enumParam2649):
                enumParam = enumParam2649;
            case Perk(enumParam2650):
                enumParam = enumParam2650;
            case Skin(enumParam2651):
                enumParam = enumParam2651;
            case Head(enumParam2652):
                enumParam = enumParam2652;
            case Aspect(enumParam2653):
                enumParam = enumParam2653;
            case BossRushStatueUnlock(enumParam2654):
                enumParam = enumParam2654;
        }
        var iconWeapon: Icon = Icon.createItemIcon(enumParam, this.fName);
        var pixelScale: Float = this.get_pixelScale();
        iconWeapon.scaleX = pixelScale;
        iconWeapon.scaleY = pixelScale;
        var nameText: Text = new Text(this.fName, true, null);
        var tier3: String = this.tier;
        var rpShortName:Bool = false;
        var untranslated: String;
        var t: Text;
        var untranslated2:String;
        if (ii.hasAffix("Legendary")) {
            var langT: GetText = Lang.t;
            var iiKind2: tool.InventItemKind = ii.kind;
            switch (iiKind2) {
                case Weapon(_):
                    var onlyName: String = ii.getOnlyName(rpShortName);
                    if (ii.hasLevels()) {
                        untranslated = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        untranslated = "";
                    }
                    untranslated = (onlyName : LocaleString).add(untranslated);
                case Active(_):
                    var onlyName2: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    untranslated = (onlyName2 : LocaleString).add(suffixText);
                case Talisman(_):
                    var onlyName3: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    untranslated = (onlyName3 : LocaleString).add(suffixText);
                case BagItem(_):
                    var onlyName4: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    untranslated = (onlyName4 : LocaleString).add(suffixText);
                case __D_Passive:
                    untranslated = "";
                case Consumable(_):
                    var onlyName5: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    untranslated = (onlyName5 : LocaleString).add(suffixText);
                case PreciousLoot(_):
                    var onlyName6: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    untranslated = (onlyName6 : LocaleString).add(suffixText);
                case Meta(_):
                    var onlyName7: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    untranslated = (onlyName7 : LocaleString).add(suffixText);
                case Perk(_):
                    var onlyName8: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    untranslated = (onlyName8 : LocaleString).add(suffixText);
                case Skin(_):
                    var onlyName9: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    untranslated = (onlyName9 : LocaleString).add(suffixText);
                case Head(_):
                    var onlyName10: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    untranslated = (onlyName10 : LocaleString).add(suffixText);
                case Aspect(_):
                    var onlyName11: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    untranslated = (onlyName11 : LocaleString).add(suffixText);
                case BossRushStatueUnlock(_):
                    var onlyName12: String = ii.getOnlyName(rpShortName);
                    var suffixText: String;
                    if (ii.hasLevels()) {
                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        suffixText = "";
                    }
                    untranslated = (onlyName12 : LocaleString).add(suffixText);
            }
            untranslated2 = langT.untranslated("{" + untranslated + "@LE}");
        } else {
            var enumParam2: String;
            if (ii.hasAffix("Colorless")) {
                var langT2: GetText = Lang.t;
                var iiKind3: tool.InventItemKind = ii.kind;
                switch (iiKind3) {
                    case Weapon(_):
                        var onlyName13: String = ii.getOnlyName(rpShortName);
                        if (ii.hasLevels()) {
                            enumParam2 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            enumParam2 = "";
                        }
                        enumParam2 = (onlyName13 : LocaleString).add(enumParam2);
                    case Active(_):
                        var onlyName14: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        enumParam2 = (onlyName14 : LocaleString).add(suffixText);
                    case Talisman(_):
                        var onlyName15: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        enumParam2 = (onlyName15 : LocaleString).add(suffixText);
                    case BagItem(_):
                        var onlyName16: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        enumParam2 = (onlyName16 : LocaleString).add(suffixText);
                    case __D_Passive:
                        enumParam2 = "";
                    case Consumable(_):
                        var onlyName17: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        enumParam2 = (onlyName17 : LocaleString).add(suffixText);
                    case PreciousLoot(_):
                        var onlyName18: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        enumParam2 = (onlyName18 : LocaleString).add(suffixText);
                    case Meta(_):
                        var onlyName19: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        enumParam2 = (onlyName19 : LocaleString).add(suffixText);
                    case Perk(_):
                        var onlyName20: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        enumParam2 = (onlyName20 : LocaleString).add(suffixText);
                    case Skin(_):
                        var onlyName21: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        enumParam2 = (onlyName21 : LocaleString).add(suffixText);
                    case Head(_):
                        var onlyName22: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        enumParam2 = (onlyName22 : LocaleString).add(suffixText);
                    case Aspect(_):
                        var onlyName23: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        enumParam2 = (onlyName23 : LocaleString).add(suffixText);
                    case BossRushStatueUnlock(_):
                        var onlyName24: String = ii.getOnlyName(rpShortName);
                        var suffixText: String;
                        if (ii.hasLevels()) {
                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        enumParam2 = (onlyName24 : LocaleString).add(suffixText);
                }
                untranslated = "@CL}";
                untranslated2 = langT2.untranslated("{" + enumParam2 + untranslated);
            } else {
                var flag: Bool;
                if (tier3 == null) {
                    if (ii._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iiKind4: tool.InventItemKind = ii.kind;
                        switch (iiKind4) {
                            case Weapon(var538):
                                enumParam2 = var538;
                                untranslated = var538;
                            case Active(var539):
                                enumParam2 = var539;
                                untranslated = var539;
                            case Talisman(var540):
                                enumParam2 = var540;
                                untranslated = var540;
                            case BagItem(var541):
                                enumParam2 = var541;
                                untranslated = var541;
                            case __D_Passive:
                                untranslated = null;
                            case Consumable(var543):
                                enumParam2 = var543;
                                untranslated = var543;
                            case PreciousLoot(var544):
                                enumParam2 = var544;
                                untranslated = var544;
                            case Meta(var545):
                                enumParam2 = var545;
                                untranslated = var545;
                            case Perk(var546):
                                enumParam2 = var546;
                                untranslated = var546;
                            case Skin(var547):
                                enumParam2 = var547;
                                untranslated = var547;
                            case Head(var548):
                                enumParam2 = var548;
                                untranslated = var548;
                            case Aspect(var549):
                                enumParam2 = var549;
                                untranslated = var549;
                            case BossRushStatueUnlock(var550):
                                enumParam2 = var550;
                                untranslated = var550;
                        }
                        ii._itemData = dataItem.byId.get(untranslated);
                    }
                    flag = ii._itemData.tier1 != (untranslated = null);
                } else {
                    flag = false;
                }
                if (flag) {
                    if (ii._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iiKind5: tool.InventItemKind = ii.kind;
                        switch (iiKind5) {
                            case Weapon(var558):
                                enumParam2 = var558;
                                untranslated = var558;
                            case Active(var559):
                                enumParam2 = var559;
                                untranslated = var559;
                            case Talisman(var560):
                                enumParam2 = var560;
                                untranslated = var560;
                            case BagItem(var561):
                                enumParam2 = var561;
                                untranslated = var561;
                            case __D_Passive:
                                untranslated = null;
                            case Consumable(var563):
                                enumParam2 = var563;
                                untranslated = var563;
                            case PreciousLoot(var564):
                                enumParam2 = var564;
                                untranslated = var564;
                            case Meta(var565):
                                enumParam2 = var565;
                                untranslated = var565;
                            case Perk(var566):
                                enumParam2 = var566;
                                untranslated = var566;
                            case Skin(var567):
                                enumParam2 = var567;
                                untranslated = var567;
                            case Head(var568):
                                enumParam2 = var568;
                                untranslated = var568;
                            case Aspect(var569):
                                enumParam2 = var569;
                                untranslated = var569;
                            case BossRushStatueUnlock(var570):
                                enumParam2 = var570;
                                untranslated = var570;
                        }
                        ii._itemData = dataItem2.byId.get(untranslated);
                    }
                    var tier12: String = ii._itemData.tier1;
                    var rpNested:Bool = false;
                    var str: String;
                    if (ii.hasAffix("Legendary")) {
                        var langT3: GetText = Lang.t;
                        var iiKind6: tool.InventItemKind = ii.kind;
                        switch (iiKind6) {
                            case Weapon(_):
                                var onlyName25: String = ii.getOnlyName(rpNested);
                                if (ii.hasLevels()) {
                                    str = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    str = "";
                                }
                                str = (onlyName25 : LocaleString).add(str);
                            case Active(_):
                                var onlyName26: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                str = (onlyName26 : LocaleString).add(suffixText);
                            case Talisman(_):
                                var onlyName27: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                str = (onlyName27 : LocaleString).add(suffixText);
                            case BagItem(_):
                                var onlyName28: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                str = (onlyName28 : LocaleString).add(suffixText);
                            case __D_Passive:
                                str = "";
                            case Consumable(_):
                                var onlyName29: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                str = (onlyName29 : LocaleString).add(suffixText);
                            case PreciousLoot(_):
                                var onlyName30: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                str = (onlyName30 : LocaleString).add(suffixText);
                            case Meta(_):
                                var onlyName31: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                str = (onlyName31 : LocaleString).add(suffixText);
                            case Perk(_):
                                var onlyName32: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                str = (onlyName32 : LocaleString).add(suffixText);
                            case Skin(_):
                                var onlyName33: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                str = (onlyName33 : LocaleString).add(suffixText);
                            case Head(_):
                                var onlyName34: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                str = (onlyName34 : LocaleString).add(suffixText);
                            case Aspect(_):
                                var onlyName35: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                str = (onlyName35 : LocaleString).add(suffixText);
                            case BossRushStatueUnlock(_):
                                var onlyName36: String = ii.getOnlyName(rpNested);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                str = (onlyName36 : LocaleString).add(suffixText);
                        }
                        untranslated = langT3.untranslated("{" + str + "@LE}");
                        untranslated2 = untranslated;
                    } else {
                        if (ii.hasAffix("Colorless")) {
                            var langT4: GetText = Lang.t;
                            var iiKind7: tool.InventItemKind = ii.kind;
                            switch (iiKind7) {
                                case Weapon(_):
                                    var onlyName37: String = ii.getOnlyName(rpNested);
                                    if (ii.hasLevels()) {
                                        str = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        str = "";
                                    }
                                    str = (onlyName37 : LocaleString).add(str);
                                case Active(_):
                                    var onlyName38: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    str = (onlyName38 : LocaleString).add(suffixText);
                                case Talisman(_):
                                    var onlyName39: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    str = (onlyName39 : LocaleString).add(suffixText);
                                case BagItem(_):
                                    var onlyName40: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    str = (onlyName40 : LocaleString).add(suffixText);
                                case __D_Passive:
                                    str = "";
                                case Consumable(_):
                                    var onlyName41: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    str = (onlyName41 : LocaleString).add(suffixText);
                                case PreciousLoot(_):
                                    var onlyName42: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    str = (onlyName42 : LocaleString).add(suffixText);
                                case Meta(_):
                                    var onlyName43: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    str = (onlyName43 : LocaleString).add(suffixText);
                                case Perk(_):
                                    var onlyName44: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    str = (onlyName44 : LocaleString).add(suffixText);
                                case Skin(_):
                                    var onlyName45: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    str = (onlyName45 : LocaleString).add(suffixText);
                                case Head(_):
                                    var onlyName46: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    str = (onlyName46 : LocaleString).add(suffixText);
                                case Aspect(_):
                                    var onlyName47: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    str = (onlyName47 : LocaleString).add(suffixText);
                                case BossRushStatueUnlock(_):
                                    var onlyName48: String = ii.getOnlyName(rpNested);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    str = (onlyName48 : LocaleString).add(suffixText);
                            }
                            untranslated = langT4.untranslated("{" + str + "@CL}");
                            untranslated2 = untranslated;
                        } else {
                            var flag2: Bool;
                            if (tier12 == null) {
                                if (ii._itemData == null) {
                                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var iiKind8: tool.InventItemKind = ii.kind;
                                    switch (iiKind8) {
                                        case Weapon(var813):
                                            str = var813;
                                            enumParam2 = var813;
                                        case Active(var814):
                                            str = var814;
                                            enumParam2 = var814;
                                        case Talisman(var815):
                                            str = var815;
                                            enumParam2 = var815;
                                        case BagItem(var816):
                                            str = var816;
                                            enumParam2 = var816;
                                        case __D_Passive:
                                            enumParam2 = null;
                                        case Consumable(var818):
                                            str = var818;
                                            enumParam2 = var818;
                                        case PreciousLoot(var819):
                                            str = var819;
                                            enumParam2 = var819;
                                        case Meta(var820):
                                            str = var820;
                                            enumParam2 = var820;
                                        case Perk(var821):
                                            str = var821;
                                            enumParam2 = var821;
                                        case Skin(var822):
                                            str = var822;
                                            enumParam2 = var822;
                                        case Head(var823):
                                            str = var823;
                                            enumParam2 = var823;
                                        case Aspect(var824):
                                            str = var824;
                                            enumParam2 = var824;
                                        case BossRushStatueUnlock(var825):
                                            str = var825;
                                            enumParam2 = var825;
                                    }
                                    ii._itemData = dataItem3.byId.get(enumParam2);
                                }
                                flag2 = ii._itemData.tier1 != (enumParam2 = null);
                            } else {
                                flag2 = false;
                            }
                            if (flag2) {
                                if (ii._itemData == null) {
                                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var iiKind9: tool.InventItemKind = ii.kind;
                                    switch (iiKind9) {
                                        case Weapon(enumParam2655):
                                            enumParam2 = enumParam2655;
                                        case Active(enumParam2656):
                                            enumParam2 = enumParam2656;
                                        case Talisman(enumParam2657):
                                            enumParam2 = enumParam2657;
                                        case BagItem(enumParam2658):
                                            enumParam2 = enumParam2658;
                                        case __D_Passive:
                                            enumParam2 = null;
                                        case Consumable(enumParam2659):
                                            enumParam2 = enumParam2659;
                                        case PreciousLoot(enumParam2660):
                                            enumParam2 = enumParam2660;
                                        case Meta(enumParam2661):
                                            enumParam2 = enumParam2661;
                                        case Perk(enumParam2662):
                                            enumParam2 = enumParam2662;
                                        case Skin(enumParam2663):
                                            enumParam2 = enumParam2663;
                                        case Head(enumParam2664):
                                            enumParam2 = enumParam2664;
                                        case Aspect(enumParam2665):
                                            enumParam2 = enumParam2665;
                                        case BossRushStatueUnlock(enumParam2666):
                                            enumParam2 = enumParam2666;
                                    }
                                    ii._itemData = dataItem4.byId.get(enumParam2);
                                }
                                untranslated = ii.getHtmlName(ii._itemData.tier1);
                                untranslated2 = untranslated;
                            } else {
                                if (tier12 == "Brutality") {
                                    var langT5: GetText = Lang.t;
                                    var iiKind10: tool.InventItemKind = ii.kind;
                                    switch (iiKind10) {
                                        case Weapon(_):
                                            var onlyName49: String = ii.getOnlyName(rpNested);
                                            if (ii.hasLevels()) {
                                                str = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                str = "";
                                            }
                                            str = (onlyName49 : LocaleString).add(str);
                                        case Active(_):
                                            var onlyName50: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str = (onlyName50 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName51: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str = (onlyName51 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName52: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str = (onlyName52 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            str = "";
                                        case Consumable(_):
                                            var onlyName53: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str = (onlyName53 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName54: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str = (onlyName54 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName55: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str = (onlyName55 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName56: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str = (onlyName56 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName57: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str = (onlyName57 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName58: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str = (onlyName58 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName59: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str = (onlyName59 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName60: String = ii.getOnlyName(rpNested);
                                            var suffixText: String;
                                            if (ii.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            str = (onlyName60 : LocaleString).add(suffixText);
                                    }
                                    untranslated = langT5.untranslated("{" + str + "@BR}");
                                    untranslated2 = untranslated;
                                } else {
                                    if (tier12 == "Tactic") {
                                        var langT6: GetText = Lang.t;
                                        var iiKind11: tool.InventItemKind = ii.kind;
                                        switch (iiKind11) {
                                            case Weapon(_):
                                                var onlyName61: String = ii.getOnlyName(rpNested);
                                                if (ii.hasLevels()) {
                                                    str = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    str = "";
                                                }
                                                str = (onlyName61 : LocaleString).add(str);
                                            case Active(_):
                                                var onlyName62: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                str = (onlyName62 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName63: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                str = (onlyName63 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName64: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                str = (onlyName64 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                str = "";
                                            case Consumable(_):
                                                var onlyName65: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                str = (onlyName65 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName66: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                str = (onlyName66 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName67: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                str = (onlyName67 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName68: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                str = (onlyName68 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName69: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                str = (onlyName69 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName70: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                str = (onlyName70 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName71: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                str = (onlyName71 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName72: String = ii.getOnlyName(rpNested);
                                                var suffixText: String;
                                                if (ii.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                str = (onlyName72 : LocaleString).add(suffixText);
                                        }
                                        untranslated = langT6.untranslated("{" + str + "@TA}");
                                        untranslated2 = untranslated;
                                    } else {
                                        untranslated = tier12;
                                        if (tier12 == "Survival") {
                                            var langT7: GetText = Lang.t;
                                            var iiKind12: tool.InventItemKind = ii.kind;
                                            switch (iiKind12) {
                                                case Weapon(_):
                                                    var onlyName73: String = ii.getOnlyName(rpNested);
                                                    if (ii.hasLevels()) {
                                                        str = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        str = "";
                                                    }
                                                    str = (onlyName73 : LocaleString).add(str);
                                                case Active(_):
                                                    var onlyName74: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str = (onlyName74 : LocaleString).add(suffixText);
                                                case Talisman(_):
                                                    var onlyName75: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str = (onlyName75 : LocaleString).add(suffixText);
                                                case BagItem(_):
                                                    var onlyName76: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str = (onlyName76 : LocaleString).add(suffixText);
                                                case __D_Passive:
                                                    str = "";
                                                case Consumable(_):
                                                    var onlyName77: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str = (onlyName77 : LocaleString).add(suffixText);
                                                case PreciousLoot(_):
                                                    var onlyName78: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str = (onlyName78 : LocaleString).add(suffixText);
                                                case Meta(_):
                                                    var onlyName79: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str = (onlyName79 : LocaleString).add(suffixText);
                                                case Perk(_):
                                                    var onlyName80: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str = (onlyName80 : LocaleString).add(suffixText);
                                                case Skin(_):
                                                    var onlyName81: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str = (onlyName81 : LocaleString).add(suffixText);
                                                case Head(_):
                                                    var onlyName82: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str = (onlyName82 : LocaleString).add(suffixText);
                                                case Aspect(_):
                                                    var onlyName83: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str = (onlyName83 : LocaleString).add(suffixText);
                                                case BossRushStatueUnlock(_):
                                                    var onlyName84: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    str = (onlyName84 : LocaleString).add(suffixText);
                                            }
                                            untranslated = langT7.untranslated("{" + str + "@SU}");
                                            untranslated2 = untranslated;
                                        } else {
                                            var iiKind13: tool.InventItemKind = ii.kind;
                                            switch (iiKind13) {
                                                case Weapon(enumParam2667):
                                                    untranslated = enumParam2667;
                                                    var onlyName85: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    untranslated2 = (onlyName85 : LocaleString).add(suffixText);
                                                case Active(enumParam2668):
                                                    untranslated = enumParam2668;
                                                    var onlyName86: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    untranslated2 = (onlyName86 : LocaleString).add(suffixText);
                                                case Talisman(enumParam2669):
                                                    untranslated = enumParam2669;
                                                    var onlyName87: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    untranslated2 = (onlyName87 : LocaleString).add(suffixText);
                                                case BagItem(enumParam2670):
                                                    untranslated = enumParam2670;
                                                    var onlyName88: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    untranslated2 = (onlyName88 : LocaleString).add(suffixText);
                                                case __D_Passive:
                                                    untranslated = "";
                                                    untranslated2 = untranslated;
                                                case Consumable(enumParam2671):
                                                    untranslated = enumParam2671;
                                                    var onlyName89: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    untranslated2 = (onlyName89 : LocaleString).add(suffixText);
                                                case PreciousLoot(enumParam2672):
                                                    untranslated = enumParam2672;
                                                    var onlyName90: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    untranslated2 = (onlyName90 : LocaleString).add(suffixText);
                                                case Meta(enumParam2673):
                                                    untranslated = enumParam2673;
                                                    var onlyName91: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    untranslated2 = (onlyName91 : LocaleString).add(suffixText);
                                                case Perk(enumParam2674):
                                                    untranslated = enumParam2674;
                                                    var onlyName92: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    untranslated2 = (onlyName92 : LocaleString).add(suffixText);
                                                case Skin(enumParam2675):
                                                    untranslated = enumParam2675;
                                                    var onlyName93: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    untranslated2 = (onlyName93 : LocaleString).add(suffixText);
                                                case Head(enumParam2676):
                                                    untranslated = enumParam2676;
                                                    var onlyName94: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    untranslated2 = (onlyName94 : LocaleString).add(suffixText);
                                                case Aspect(enumParam2677):
                                                    untranslated = enumParam2677;
                                                    var onlyName95: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    untranslated2 = (onlyName95 : LocaleString).add(suffixText);
                                                case BossRushStatueUnlock(enumParam2678):
                                                    untranslated = enumParam2678;
                                                    var onlyName96: String = ii.getOnlyName(rpNested);
                                                    var suffixText: String;
                                                    if (ii.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    untranslated2 = (onlyName96 : LocaleString).add(suffixText);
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
                                    enumParam2 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    enumParam2 = "";
                                }
                                enumParam2 = (onlyName97 : LocaleString).add(enumParam2);
                            case Active(_):
                                var onlyName98: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam2 = (onlyName98 : LocaleString).add(suffixText);
                            case Talisman(_):
                                var onlyName99: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam2 = (onlyName99 : LocaleString).add(suffixText);
                            case BagItem(_):
                                var onlyName100: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam2 = (onlyName100 : LocaleString).add(suffixText);
                            case __D_Passive:
                                enumParam2 = "";
                            case Consumable(_):
                                var onlyName101: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam2 = (onlyName101 : LocaleString).add(suffixText);
                            case PreciousLoot(_):
                                var onlyName102: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam2 = (onlyName102 : LocaleString).add(suffixText);
                            case Meta(_):
                                var onlyName103: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam2 = (onlyName103 : LocaleString).add(suffixText);
                            case Perk(_):
                                var onlyName104: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam2 = (onlyName104 : LocaleString).add(suffixText);
                            case Skin(_):
                                var onlyName105: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam2 = (onlyName105 : LocaleString).add(suffixText);
                            case Head(_):
                                var onlyName106: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam2 = (onlyName106 : LocaleString).add(suffixText);
                            case Aspect(_):
                                var onlyName107: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam2 = (onlyName107 : LocaleString).add(suffixText);
                            case BossRushStatueUnlock(_):
                                var onlyName108: String = ii.getOnlyName(rpShortName);
                                var suffixText: String;
                                if (ii.hasLevels()) {
                                    suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    suffixText = "";
                                }
                                enumParam2 = (onlyName108 : LocaleString).add(suffixText);
                        }
                        untranslated = "@BR}";
                        untranslated2 = langT8.untranslated("{" + enumParam2 + untranslated);
                    } else {
                        if (tier3 == "Tactic") {
                            var langT9: GetText = Lang.t;
                            var iiKind15: tool.InventItemKind = ii.kind;
                            switch (iiKind15) {
                                case Weapon(_):
                                    var onlyName109: String = ii.getOnlyName(rpShortName);
                                    if (ii.hasLevels()) {
                                        enumParam2 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        enumParam2 = "";
                                    }
                                    enumParam2 = (onlyName109 : LocaleString).add(enumParam2);
                                case Active(_):
                                    var onlyName110: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    enumParam2 = (onlyName110 : LocaleString).add(suffixText);
                                case Talisman(_):
                                    var onlyName111: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    enumParam2 = (onlyName111 : LocaleString).add(suffixText);
                                case BagItem(_):
                                    var onlyName112: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    enumParam2 = (onlyName112 : LocaleString).add(suffixText);
                                case __D_Passive:
                                    enumParam2 = "";
                                case Consumable(_):
                                    var onlyName113: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    enumParam2 = (onlyName113 : LocaleString).add(suffixText);
                                case PreciousLoot(_):
                                    var onlyName114: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    enumParam2 = (onlyName114 : LocaleString).add(suffixText);
                                case Meta(_):
                                    var onlyName115: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    enumParam2 = (onlyName115 : LocaleString).add(suffixText);
                                case Perk(_):
                                    var onlyName116: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    enumParam2 = (onlyName116 : LocaleString).add(suffixText);
                                case Skin(_):
                                    var onlyName117: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    enumParam2 = (onlyName117 : LocaleString).add(suffixText);
                                case Head(_):
                                    var onlyName118: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    enumParam2 = (onlyName118 : LocaleString).add(suffixText);
                                case Aspect(_):
                                    var onlyName119: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    enumParam2 = (onlyName119 : LocaleString).add(suffixText);
                                case BossRushStatueUnlock(_):
                                    var onlyName120: String = ii.getOnlyName(rpShortName);
                                    var suffixText: String;
                                    if (ii.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    enumParam2 = (onlyName120 : LocaleString).add(suffixText);
                            }
                            untranslated = "@TA}";
                            untranslated2 = langT9.untranslated("{" + enumParam2 + untranslated);
                        } else {
                            untranslated = "Survival";
                            if (tier3 == untranslated) {
                                var langT10: GetText = Lang.t;
                                var iiKind16: tool.InventItemKind = ii.kind;
                                switch (iiKind16) {
                                    case Weapon(_):
                                        var onlyName121: String = ii.getOnlyName(rpShortName);
                                        if (ii.hasLevels()) {
                                            enumParam2 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            enumParam2 = "";
                                        }
                                        enumParam2 = (onlyName121 : LocaleString).add(enumParam2);
                                    case Active(_):
                                        var onlyName122: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam2 = (onlyName122 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName123: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam2 = (onlyName123 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName124: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam2 = (onlyName124 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        enumParam2 = "";
                                    case Consumable(_):
                                        var onlyName125: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam2 = (onlyName125 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName126: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam2 = (onlyName126 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName127: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam2 = (onlyName127 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName128: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam2 = (onlyName128 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName129: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam2 = (onlyName129 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName130: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam2 = (onlyName130 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName131: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam2 = (onlyName131 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName132: String = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        enumParam2 = (onlyName132 : LocaleString).add(suffixText);
                                }
                                untranslated = "@SU}";
                                untranslated2 = langT10.untranslated("{" + enumParam2 + untranslated);
                            } else {
                                var iiKind17: tool.InventItemKind = ii.kind;
                                switch (iiKind17) {
                                    case Weapon(_):
                                        untranslated = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        untranslated2 = (untranslated : LocaleString).add(suffixText);
                                    case Active(_):
                                        untranslated = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        untranslated2 = (untranslated : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        untranslated = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        untranslated2 = (untranslated : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        untranslated = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        untranslated2 = (untranslated : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        untranslated = "";
                                        untranslated2 = untranslated;
                                    case Consumable(_):
                                        untranslated = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        untranslated2 = (untranslated : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        untranslated = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        untranslated2 = (untranslated : LocaleString).add(suffixText);
                                    case Meta(_):
                                        untranslated = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        untranslated2 = (untranslated : LocaleString).add(suffixText);
                                    case Perk(_):
                                        untranslated = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        untranslated2 = (untranslated : LocaleString).add(suffixText);
                                    case Skin(_):
                                        untranslated = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        untranslated2 = (untranslated : LocaleString).add(suffixText);
                                    case Head(_):
                                        untranslated = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        untranslated2 = (untranslated : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        untranslated = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        untranslated2 = (untranslated : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        untranslated = ii.getOnlyName(rpShortName);
                                        var suffixText: String;
                                        if (ii.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        untranslated2 = (untranslated : LocaleString).add(suffixText);
                                }
                            }
                        }
                    }
                }
            }
        }
        nameText.set_text(untranslated2);
        this.fName.reflow();
        var zzSmooth0: Null<Bool> = null;
        var wrapper3: h2d.Object = this.wrapper;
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
            var n2: Int = wid - Std.int(this.get_pixelScale() * 6.0);
            var iPoint: h2d.col.IPoint;
            if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
                var lineFrameData: FrameData = line.frameData;
                line.rawTile.setPosition(lineFrameData.x, lineFrameData.y);
                line.rawTile.setSize(lineFrameData.wid, lineFrameData.hei);
                var realX2: Float = lineFrameData.realX;
                var realY2: Float = lineFrameData.realY;
                var realWid2: Float = lineFrameData.realWid;
                var realHei2: Float = lineFrameData.realHei;
                iPoint = new h2d.col.IPoint();
                var rpPivot = line.pivot;
                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                    iPoint.x = -Std.int(line.pivot.coordX + realX2);
                    iPoint.y = -Std.int(line.pivot.coordY + realY2);
                } else {
                    var rpPivot2 = line.pivot;
                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                        iPoint.x = -Std.int(realWid2 * line.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei2 * line.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = line.rawTile.width;
                var rawTileHeight: Float = line.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var rpPivot3 = line.pivot;
                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                    iPoint.x = -Std.int(line.pivot.coordX);
                    iPoint.y = -Std.int(line.pivot.coordY);
                } else {
                    var rpPivot4 = line.pivot;
                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * line.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * line.pivot.centerFactorY);
                    }
                }
            }
            line.rawTile.dx = iPoint.x;
            line.rawTile.dy = iPoint.y;
            line.scaleX = n2 / line.rawTile.width;
        }
        var pixelScale2: Float = this.get_pixelScale();
        line.scaleY = pixelScale2;
        line.alpha = 0.2;
        var x: Float = Std.int(this.get_pixelScale() * 3.0);
        var y: Float = this.fName.y + this.fName.get_outerHeight() + Std.int(this.get_pixelScale() * 2.0);
        line.x = x;
        line.y = y;
        var zzSmooth1: Null<Bool> = null;
        var wrapper4: h2d.Object = this.wrapper;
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
            var x2: Int = wid - Std.int(this.get_pixelScale() * 2.0);
            var iPoint2: h2d.col.IPoint;
            if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                var mainInfoBgFrameData: FrameData = mainInfoBg.frameData;
                mainInfoBg.rawTile.setPosition(mainInfoBgFrameData.x, mainInfoBgFrameData.y);
                mainInfoBg.rawTile.setSize(mainInfoBgFrameData.wid, mainInfoBgFrameData.hei);
                var realX3: Float = mainInfoBgFrameData.realX;
                var realY3: Float = mainInfoBgFrameData.realY;
                var realWid3: Float = mainInfoBgFrameData.realWid;
                var realHei3: Float = mainInfoBgFrameData.realHei;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot5 = mainInfoBg.pivot;
                if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                    iPoint2.x = -Std.int(mainInfoBg.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(mainInfoBg.pivot.coordY + realY3);
                } else {
                    var rpPivot6 = mainInfoBg.pivot;
                    if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                        iPoint2.x = -Std.int(realWid3 * mainInfoBg.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * mainInfoBg.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float = mainInfoBg.rawTile.width;
                var rawTileHeight2: Float = mainInfoBg.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot7 = mainInfoBg.pivot;
                if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                    iPoint2.x = -Std.int(mainInfoBg.pivot.coordX);
                    iPoint2.y = -Std.int(mainInfoBg.pivot.coordY);
                } else {
                    var rpPivot8 = mainInfoBg.pivot;
                    if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                        iPoint2.x = -Std.int(rawTileWidth2 * mainInfoBg.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * mainInfoBg.pivot.centerFactorY);
                    }
                }
            }
            mainInfoBg.rawTile.dx = iPoint2.x;
            mainInfoBg.rawTile.dy = iPoint2.y;
            mainInfoBg.scaleX = x2 / mainInfoBg.rawTile.width;
        }
        {
            var x2 = Std.int(this.get_pixelScale() * 40.0);
            var iPoint3: h2d.col.IPoint;
            if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                var mainInfoBgFrameData2: FrameData = mainInfoBg.frameData;
                mainInfoBg.rawTile.setPosition(mainInfoBgFrameData2.x, mainInfoBgFrameData2.y);
                mainInfoBg.rawTile.setSize(mainInfoBgFrameData2.wid, mainInfoBgFrameData2.hei);
                var realX4: Float = mainInfoBgFrameData2.realX;
                var realY4: Float = mainInfoBgFrameData2.realY;
                var realWid4: Float = mainInfoBgFrameData2.realWid;
                var realHei4: Float = mainInfoBgFrameData2.realHei;
                iPoint3 = new h2d.col.IPoint();
                var rpPivot9 = mainInfoBg.pivot;
                if (!rpPivot9.isUndefined && !rpPivot9.usingFactor) {
                    iPoint3.x = -Std.int(mainInfoBg.pivot.coordX + realX4);
                    iPoint3.y = -Std.int(mainInfoBg.pivot.coordY + realY4);
                } else {
                    var rpPivot10 = mainInfoBg.pivot;
                    if (!rpPivot10.isUndefined && rpPivot10.usingFactor) {
                        iPoint3.x = -Std.int(realWid4 * mainInfoBg.pivot.centerFactorX + realX4);
                        iPoint3.y = -Std.int(realHei4 * mainInfoBg.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                var rawTileWidth3: Float = mainInfoBg.rawTile.width;
                var rawTileHeight3: Float = mainInfoBg.rawTile.height;
                iPoint3 = new h2d.col.IPoint();
                var rpPivot11 = mainInfoBg.pivot;
                if (!rpPivot11.isUndefined && !rpPivot11.usingFactor) {
                    iPoint3.x = -Std.int(mainInfoBg.pivot.coordX);
                    iPoint3.y = -Std.int(mainInfoBg.pivot.coordY);
                } else {
                    var rpPivot12 = mainInfoBg.pivot;
                    if (!rpPivot12.isUndefined && rpPivot12.usingFactor) {
                        iPoint3.x = -Std.int(rawTileWidth3 * mainInfoBg.pivot.centerFactorX);
                        iPoint3.y = -Std.int(rawTileHeight3 * mainInfoBg.pivot.centerFactorY);
                    }
                }
            }
            mainInfoBg.rawTile.dx = iPoint3.x;
            mainInfoBg.rawTile.dy = iPoint3.y;
            mainInfoBg.scaleY = x2 / mainInfoBg.rawTile.height;
        }
        mainInfoBg.alpha = 0.15;
        var x2: Float = Std.int(this.get_pixelScale());
        mainInfoBg.x = x2;
        mainInfoBg.y = line.y;
        var view = this;
        if (view.tier == null) {
            var mainInfoBgColor: h3d.Vector = mainInfoBg.color;
            var value: Null<Float> = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var x2 = Std.int(cast(value, Float) * 255.0) << 24 | 12566463;
            mainInfoBgColor.x = (x2 >> 16 & 255) / 255.0;
            mainInfoBgColor.y = (x2 >> 8 & 255) / 255.0;
            mainInfoBgColor.z = (x2 & 255) / 255.0;
            mainInfoBgColor.w = (x2 >>> 24) / 255.0;
        } else {
            var x2 = Main.ME.options.getTierColor(view.tier);
            var mainInfoBgColor2: h3d.Vector = mainInfoBg.color;
            var value2: Null<Float> = 1.0;
            if (value2 == null) {
                value2 = 1.0;
            }
            var value3 = Std.int(cast(value2, Float) * 255.0) << 24 | x2;
            mainInfoBgColor2.x = (value3 >> 16 & 255) / 255.0;
            mainInfoBgColor2.y = (value3 >> 8 & 255) / 255.0;
            mainInfoBgColor2.z = (value3 & 255) / 255.0;
            mainInfoBgColor2.w = (value3 >>> 24) / 255.0;
        }
        var n3: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 1;
        var centerFactorY: Null<Float> = cast 1;
        var zzSmooth2: Null<Bool> = null;
        var wrapper5: h2d.Object = this.wrapper;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var affixBg: HSprite = new HSprite(Assets.ui, "gradientBot", n3);
        if (wrapper5 != null) {
            wrapper5.addChild(affixBg);
        }
        var affixBgPivot: SpritePivot = affixBg.pivot;
        affixBgPivot.centerFactorX = cast(centerFactorX, Float);
        affixBgPivot.centerFactorY = cast(centerFactorY, Float);
        affixBgPivot.usingFactor = true;
        affixBgPivot.isUndefined = false;
        if (zzSmooth2 != null) {
            affixBg.smooth = zzSmooth2;
        }
        var iPoint4: h2d.col.IPoint;
        if (!affixBg.destroyed && affixBg.lib != null && affixBg.groupName != null && affixBg.frameData != null) {
            var affixBgFrameData: FrameData = affixBg.frameData;
            affixBg.rawTile.setPosition(affixBgFrameData.x, affixBgFrameData.y);
            affixBg.rawTile.setSize(affixBgFrameData.wid, affixBgFrameData.hei);
            var realX5: Float = affixBgFrameData.realX;
            var realY5: Float = affixBgFrameData.realY;
            var realWid5: Float = affixBgFrameData.realWid;
            var realHei5: Float = affixBgFrameData.realHei;
            iPoint4 = new h2d.col.IPoint();
            var rpPivot13 = affixBg.pivot;
            if (!rpPivot13.isUndefined && !rpPivot13.usingFactor) {
                iPoint4.x = -Std.int(affixBg.pivot.coordX + realX5);
                iPoint4.y = -Std.int(affixBg.pivot.coordY + realY5);
            } else {
                var rpPivot14 = affixBg.pivot;
                if (!rpPivot14.isUndefined && rpPivot14.usingFactor) {
                    iPoint4.x = -Std.int(realWid5 * affixBg.pivot.centerFactorX + realX5);
                    iPoint4.y = -Std.int(realHei5 * affixBg.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = affixBg.rawTile.width;
            var rawTileHeight4: Float = affixBg.rawTile.height;
            iPoint4 = new h2d.col.IPoint();
            var rpPivot15 = affixBg.pivot;
            if (!rpPivot15.isUndefined && !rpPivot15.usingFactor) {
                iPoint4.x = -Std.int(affixBg.pivot.coordX);
                iPoint4.y = -Std.int(affixBg.pivot.coordY);
            } else {
                var rpPivot16 = affixBg.pivot;
                if (!rpPivot16.isUndefined && rpPivot16.usingFactor) {
                    iPoint4.x = -Std.int(rawTileWidth4 * affixBg.pivot.centerFactorX);
                    iPoint4.y = -Std.int(rawTileHeight4 * affixBg.pivot.centerFactorY);
                }
            }
        }
        affixBg.rawTile.dx = iPoint4.x;
        affixBg.rawTile.dy = iPoint4.y;
        affixBg.scaleX = wid / affixBg.rawTile.width;
        {
            var value3 = Std.int(this.get_pixelScale() * 56.0);
            var iPoint5: h2d.col.IPoint;
            if (!affixBg.destroyed && affixBg.lib != null && affixBg.groupName != null && affixBg.frameData != null) {
                var affixBgFrameData2: FrameData = affixBg.frameData;
                affixBg.rawTile.setPosition(affixBgFrameData2.x, affixBgFrameData2.y);
                affixBg.rawTile.setSize(affixBgFrameData2.wid, affixBgFrameData2.hei);
                var realX6: Float = affixBgFrameData2.realX;
                var realY6: Float = affixBgFrameData2.realY;
                var realWid6: Float = affixBgFrameData2.realWid;
                var realHei6: Float = affixBgFrameData2.realHei;
                iPoint5 = new h2d.col.IPoint();
                var rpPivot17 = affixBg.pivot;
                if (!rpPivot17.isUndefined && !rpPivot17.usingFactor) {
                    iPoint5.x = -Std.int(affixBg.pivot.coordX + realX6);
                    iPoint5.y = -Std.int(affixBg.pivot.coordY + realY6);
                } else {
                    var rpPivot18 = affixBg.pivot;
                    if (!rpPivot18.isUndefined && rpPivot18.usingFactor) {
                        iPoint5.x = -Std.int(realWid6 * affixBg.pivot.centerFactorX + realX6);
                        iPoint5.y = -Std.int(realHei6 * affixBg.pivot.centerFactorY + realY6);
                    }
                }
            } else {
                var rawTileWidth5: Float = affixBg.rawTile.width;
                var rawTileHeight5: Float = affixBg.rawTile.height;
                iPoint5 = new h2d.col.IPoint();
                var rpPivot19 = affixBg.pivot;
                if (!rpPivot19.isUndefined && !rpPivot19.usingFactor) {
                    iPoint5.x = -Std.int(affixBg.pivot.coordX);
                    iPoint5.y = -Std.int(affixBg.pivot.coordY);
                } else {
                    var rpPivot20 = affixBg.pivot;
                    if (!rpPivot20.isUndefined && rpPivot20.usingFactor) {
                        iPoint5.x = -Std.int(rawTileWidth5 * affixBg.pivot.centerFactorX);
                        iPoint5.y = -Std.int(rawTileHeight5 * affixBg.pivot.centerFactorY);
                    }
                }
            }
            affixBg.rawTile.dx = iPoint5.x;
            affixBg.rawTile.dy = iPoint5.y;
            affixBg.scaleY = value3 / affixBg.rawTile.height;
        }
        affixBg.alpha = 0.15;
        var x3: Float = wid - Std.int(this.get_pixelScale());
        var targetY:Float = hei - Std.int(this.get_pixelScale());
        affixBg.x = x3;
        affixBg.y = targetY;
        if (view.tier == null) {
            var affixBgColor: h3d.Vector = affixBg.color;
            var value4: Null<Float> = 1.0;
            if (value4 == null) {
                value4 = 1.0;
            }
            var value3 = Std.int(cast(value4, Float) * 255.0) << 24 | 12566463;
            affixBgColor.x = (value3 >> 16 & 255) / 255.0;
            affixBgColor.y = (value3 >> 8 & 255) / 255.0;
            affixBgColor.z = (value3 & 255) / 255.0;
            affixBgColor.w = (value3 >>> 24) / 255.0;
        } else {
            var value3 = Main.ME.options.getTierColor(view.tier);
            var affixBgColor2: h3d.Vector = affixBg.color;
            var value5: Null<Float> = 1.0;
            if (value5 == null) {
                value5 = 1.0;
            }
            var value6 = Std.int(cast(value5, Float) * 255.0) << 24 | value3;
            affixBgColor2.x = (value6 >> 16 & 255) / 255.0;
            affixBgColor2.y = (value6 >> 8 & 255) / 255.0;
            affixBgColor2.z = (value6 & 255) / 255.0;
            affixBgColor2.w = (value6 >>> 24) / 255.0;
        }
        var n4: Null<Int> = 0;
        var centerFactorX2: Null<Float> = cast 1;
        var centerFactorY2: Null<Float> = cast 1;
        var zzSmooth3: Null<Bool> = null;
        var wrapper6: h2d.Object = this.wrapper;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "iconTacticBig", n4);
        if (wrapper6 != null) {
            wrapper6.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX2, Float);
        pivot.centerFactorY = cast(centerFactorY2, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth3 != null) {
            hSprite.smooth = zzSmooth3;
        }
        this.scroll = hSprite;
        var scroll2: HSprite = this.scroll;
        scroll2.x = wid;
        scroll2.y = hei;
        var scroll3: HSprite = this.scroll;
        var pixelScale3: Float = this.get_pixelScale();
        scroll3.scaleX = pixelScale3;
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
            var value6 = Main.ME.options.getTierColor(this.tier);
            var color: h3d.Vector = scroll4.color;
            var value7: Null<Float> = 1.0;
            if (value7 == null) {
                value7 = 1.0;
            }
            var n5: Int = Std.int(cast(value7, Float) * 255.0) << 24 | value6;
            color.x = (n5 >> 16 & 255) / 255.0;
            color.y = (n5 >> 8 & 255) / 255.0;
            color.z = (n5 & 255) / 255.0;
            color.w = (n5 >>> 24) / 255.0;
        }
        {
            var mainInfo4: Text = this.mainInfo;
            var x4: Float = Std.int(this.get_pixelScale() * 3.0);
            var value6 = Std.int(this.get_pixelScale() * 40.0);
            var mainInfo2: Text = this.mainInfo;
            var value8: Float = mainInfo2.get_textHeight() * mainInfo2.scaleY;
            var y2: Float = mainInfoBg.y + (value6 - Std.int(value8)) * 0.5;
            mainInfo4.x = x4;
            mainInfo4.y = y2;
        }
        var descInfo3: Text = this.descInfo;
        var x5: Float = Std.int(this.get_pixelScale() * 3.0);
        var value9: Float = this.get_pixelScale() * 40.0;
        var y3: Float = mainInfoBg.y + Std.int(value9) + Std.int(this.get_pixelScale() * 2.0);
        descInfo3.x = x5;
        descInfo3.y = y3;
        var zzSmooth4: Null<Bool> = null;
        var wrapper7: h2d.Object = this.wrapper;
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
        var n6: Int = wid - Std.int(this.get_pixelScale() * 6.0);
        var iPoint6: h2d.col.IPoint;
        if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
            var lineFrameData2: FrameData = line.frameData;
            line.rawTile.setPosition(lineFrameData2.x, lineFrameData2.y);
            line.rawTile.setSize(lineFrameData2.wid, lineFrameData2.hei);
            var realX7: Float = lineFrameData2.realX;
            var realY7: Float = lineFrameData2.realY;
            var realWid7: Float = lineFrameData2.realWid;
            var realHei7: Float = lineFrameData2.realHei;
            iPoint6 = new h2d.col.IPoint();
            var rpPivot21 = line.pivot;
            if (!rpPivot21.isUndefined && !rpPivot21.usingFactor) {
                iPoint6.x = -Std.int(line.pivot.coordX + realX7);
                iPoint6.y = -Std.int(line.pivot.coordY + realY7);
            } else {
                var rpPivot22 = line.pivot;
                if (!rpPivot22.isUndefined && rpPivot22.usingFactor) {
                    iPoint6.x = -Std.int(realWid7 * line.pivot.centerFactorX + realX7);
                    iPoint6.y = -Std.int(realHei7 * line.pivot.centerFactorY + realY7);
                }
            }
        } else {
            var rawTileWidth6: Float = line.rawTile.width;
            var rawTileHeight6: Float = line.rawTile.height;
            iPoint6 = new h2d.col.IPoint();
            var rpPivot23 = line.pivot;
            if (!rpPivot23.isUndefined && !rpPivot23.usingFactor) {
                iPoint6.x = -Std.int(line.pivot.coordX);
                iPoint6.y = -Std.int(line.pivot.coordY);
            } else {
                var rpPivot24 = line.pivot;
                if (!rpPivot24.isUndefined && rpPivot24.usingFactor) {
                    iPoint6.x = -Std.int(rawTileWidth6 * line.pivot.centerFactorX);
                    iPoint6.y = -Std.int(rawTileHeight6 * line.pivot.centerFactorY);
                }
            }
        }
        line.rawTile.dx = iPoint6.x;
        line.rawTile.dy = iPoint6.y;
        line.scaleX = n6 / line.rawTile.width;
        var pixelScale4: Float = this.get_pixelScale();
        line.scaleY = pixelScale4;
        line.alpha = 0.2;
        var x6: Float = Std.int(this.get_pixelScale() * 3.0);
        var descInfoY: Float = this.descInfo.y;
        var descInfo4: Text = this.descInfo;
        var y4: Float = descInfoY + Std.int(descInfo4.get_textHeight() * descInfo4.scaleY) + Std.int(this.get_pixelScale() * 2.0);
        line.x = x6;
        line.y = y4;
        var fPerk: h2d.Flow = new h2d.Flow(this.wrapper);
        fPerk.set_isVertical(true);
        var value10: Float = this.get_pixelScale() * 2.0;
        var y5: Float = line.y + Std.int(value10);
        fPerk.y = y5;
        for (p in hero.inventory.getAllPerks()) {
            if (ii._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iiKind18: tool.InventItemKind = ii.kind;
                switch (iiKind18) {
                    case Weapon(enumParam2691):
                        untranslated = enumParam2691;
                    case Active(enumParam2692):
                        untranslated = enumParam2692;
                    case Talisman(enumParam2693):
                        untranslated = enumParam2693;
                    case BagItem(enumParam2694):
                        untranslated = enumParam2694;
                    case __D_Passive:
                        untranslated = null;
                    case Consumable(enumParam2695):
                        untranslated = enumParam2695;
                    case PreciousLoot(enumParam2696):
                        untranslated = enumParam2696;
                    case Meta(enumParam2697):
                        untranslated = enumParam2697;
                    case Perk(enumParam2698):
                        untranslated = enumParam2698;
                    case Skin(enumParam2699):
                        untranslated = enumParam2699;
                    case Head(enumParam2700):
                        untranslated = enumParam2700;
                    case Aspect(enumParam2701):
                        untranslated = enumParam2701;
                    case BossRushStatueUnlock(enumParam2702):
                        untranslated = enumParam2702;
                }
                var byId2: haxe.ds.StringMap<Dynamic> = dataItem5.byId;
                ii._itemData = byId2.get(untranslated);
            }
            var isAffectedByTier: Bool = p.isAffectedByTier(hero, ii._itemData.tier1);
            var flag3: Bool;
            if (!isAffectedByTier) {
                if (ii._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iiKind19: tool.InventItemKind = ii.kind;
                    switch (iiKind19) {
                        case Weapon(enumParam2703):
                            untranslated = enumParam2703;
                        case Active(enumParam2704):
                            untranslated = enumParam2704;
                        case Talisman(enumParam2705):
                            untranslated = enumParam2705;
                        case BagItem(enumParam2706):
                            untranslated = enumParam2706;
                        case __D_Passive:
                            untranslated = null;
                        case Consumable(enumParam2707):
                            untranslated = enumParam2707;
                        case PreciousLoot(enumParam2708):
                            untranslated = enumParam2708;
                        case Meta(enumParam2709):
                            untranslated = enumParam2709;
                        case Perk(enumParam2710):
                            untranslated = enumParam2710;
                        case Skin(enumParam2711):
                            untranslated = enumParam2711;
                        case Head(enumParam2712):
                            untranslated = enumParam2712;
                        case Aspect(enumParam2713):
                            untranslated = enumParam2713;
                        case BossRushStatueUnlock(enumParam2714):
                            untranslated = enumParam2714;
                    }
                    var byId3: haxe.ds.StringMap<Dynamic> = dataItem6.byId;
                    ii._itemData = byId3.get(untranslated);
                }
                flag3 = !p.isAffectedByTier(hero, ii._itemData.tier2);
            } else {
                flag3 = false;
            }
            if (flag3) {
                continue;
            }
            var f: h2d.Flow = new h2d.Flow(fPerk);
            f.set_minHeight(Std.int((hei - fPerk.y) / 3.0));
            var middle: h2d.Flow.FlowAlign = h2d.Flow.FlowAlign.Middle;
            f.set_verticalAlign(middle);
            var pixelScale5: Float = this.get_pixelScale();
            f.set_horizontalSpacing(Std.int(pixelScale5 * 3.0));
            var pixelScale6: Float = this.get_pixelScale();
            var n7: Int = Std.int(pixelScale6 * 5.0);
            f.set_paddingLeft(n7);
            f.set_paddingRight(n7);
            f.set_maxWidth(wid);
            var pKind: tool.InventItemKind = p.kind;
            switch (pKind) {
                case Weapon(enumParam2679):
                    untranslated = enumParam2679;
                case Active(enumParam2680):
                    untranslated = enumParam2680;
                case Talisman(enumParam2681):
                    untranslated = enumParam2681;
                case BagItem(enumParam2682):
                    untranslated = enumParam2682;
                case __D_Passive:
                    untranslated = null;
                case Consumable(enumParam2683):
                    untranslated = enumParam2683;
                case PreciousLoot(enumParam2684):
                    untranslated = enumParam2684;
                case Meta(enumParam2685):
                    untranslated = enumParam2685;
                case Perk(enumParam2686):
                    untranslated = enumParam2686;
                case Skin(enumParam2687):
                    untranslated = enumParam2687;
                case Head(enumParam2688):
                    untranslated = enumParam2688;
                case Aspect(enumParam2689):
                    untranslated = enumParam2689;
                case BossRushStatueUnlock(enumParam2690):
                    untranslated = enumParam2690;
            }
            icon = Icon.createItemIcon(untranslated, f);
            var pixelScale7: Float = this.get_pixelScale();
            icon.scaleX = pixelScale7;
            icon.scaleY = pixelScale7;
            var gameplayDesc: String = p.getGameplayDesc(1);
            t = Assets.makeText(gameplayDesc, null, null, f);
            var iconTile: h2d.Tile = icon.tile;
            var tileWidth: Float = iconTile.width;
            var pixelScale8: Float = this.get_pixelScale();
            var n8: Int = wid - Std.int(pixelScale8 * tileWidth);
            var fHorizontalSpacing: Int = f.horizontalSpacing;
            var n9: Int = n8 - fHorizontalSpacing;
            var fPaddingLeft: Int = f.paddingLeft;
            var requestedWidth: Float = n9 - fPaddingLeft * 2;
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
        var value: Float = 100.0 * (scaleFactor - 1.0);
        var roundedScaleFactor: Int = Std.int(value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0));
        var totalScale: Array<Float> = ([] : Array<Float>);
        var scaledLife: Array<Int> = ([] : Array<Int>);
        var lifeDelta: Array<Int> = ([] : Array<Int>);
        var lifeDeltaPct: Array<Float> = ([] : Array<Float>);
        var calculateScale: ((Int, Int, Int, Int) -> Void) = function(tier: Int, brutIncrease: Int, tactIncrease: Int, survIncrease: Int): Void {
            var value2: Float = 100.0 * (Math.pow(scaleFactor, tier) - 1.0);
            var n: Int = Std.int(value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0));
            totalScale[0] = n;
            var heroInventory: tool.Inventory = this.hero.inventory;
            var n2: Int = this.get_brutTier() + brutIncrease;
            var n3: Int = this.get_tactTier() + tactIncrease;
            var survTier: Int = this.get_survTier();
            var scaleHeroLifeToTier: Int = Const.scaleHeroLifeToTier(cast 100, heroInventory, n2, n3, survTier + survIncrease);
            scaledLife[0] = scaleHeroLifeToTier;
            lifeDelta[0] = scaledLife[0] - baseLife;
            var value3: Float = 100 * lifeDelta[0] / baseLife;
            var n4: Int = Std.int(value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0));
            lifeDeltaPct[0] = n4;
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
}

class TierSelect extends Process {
    public var controller: tool.Controller.ControllerAccess;
    public var sourceEnt: Entity;
    public var hero: en.Hero;
    public var fb: FlowBox;
    public var title: Text;
    public var line: HSprite;
    public var selection: h2d.ScaleGrid;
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
        var enumParam: String;
        var flag: Bool;
        var flag2: Bool;
        var hasBr: Bool;
        var flag3: Bool;
        var flag4: Bool;
        var hasTa: Bool;
        var flag5: Bool;
        var flag6: Bool;
        var hasSu: Bool;
        var customStageHeight: Int;

        var n: Int;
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
        this.fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "CHOISISSEZ 1 AMÉLIORATION", null), null, this.fb, null);
        this.title.set_textAlign(h2d.Text.Align.MultilineCenter);
        var zzSmooth: Null<Bool> = null;
        var fb2: h2d.Object = this.fb;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fb2 != null) {
            fb2.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.line = hSprite;
        this.line.alpha = 0.2;
        var nativeArray: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(1);
        nativeArray[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray));
        this.fTier = new h2d.Flow(this.fb);
        this.selection = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        switch (this.ii.kind) {
            case Weapon(enumParam381):
                enumParam = enumParam381;
            case Active(enumParam382):
                enumParam = enumParam382;
            case Talisman(enumParam383):
                enumParam = enumParam383;
            case BagItem(enumParam384):
                enumParam = enumParam384;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam385):
                enumParam = enumParam385;
            case PreciousLoot(enumParam386):
                enumParam = enumParam386;
            case Meta(enumParam387):
                enumParam = enumParam387;
            case Perk(enumParam388):
                enumParam = enumParam388;
            case Skin(enumParam389):
                enumParam = enumParam389;
            case Head(enumParam390):
                enumParam = enumParam390;
            case Aspect(enumParam391):
                enumParam = enumParam391;
            case BossRushStatueUnlock(enumParam392):
                enumParam = enumParam392;
        }
        var enumParam2: String = "AnyUp";
        if (enumParam != "AnyUp") {
            switch (this.ii.kind) {
                case Weapon(enumParam417):
                    enumParam2 = enumParam417;
                case Active(enumParam418):
                    enumParam2 = enumParam418;
                case Talisman(enumParam419):
                    enumParam2 = enumParam419;
                case BagItem(enumParam420):
                    enumParam2 = enumParam420;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam421):
                    enumParam2 = enumParam421;
                case PreciousLoot(enumParam422):
                    enumParam2 = enumParam422;
                case Meta(enumParam423):
                    enumParam2 = enumParam423;
                case Perk(enumParam424):
                    enumParam2 = enumParam424;
                case Skin(enumParam425):
                    enumParam2 = enumParam425;
                case Head(enumParam426):
                    enumParam2 = enumParam426;
                case Aspect(enumParam427):
                    enumParam2 = enumParam427;
                case BossRushStatueUnlock(enumParam428):
                    enumParam2 = enumParam428;
            }
            flag = enumParam2 == "BTUp";
        } else {
            flag = true;
        }
        if (!flag) {
            switch (this.ii.kind) {
                case Weapon(enumParam429):
                    enumParam2 = enumParam429;
                case Active(enumParam430):
                    enumParam2 = enumParam430;
                case Talisman(enumParam431):
                    enumParam2 = enumParam431;
                case BagItem(enumParam432):
                    enumParam2 = enumParam432;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam433):
                    enumParam2 = enumParam433;
                case PreciousLoot(enumParam434):
                    enumParam2 = enumParam434;
                case Meta(enumParam435):
                    enumParam2 = enumParam435;
                case Perk(enumParam436):
                    enumParam2 = enumParam436;
                case Skin(enumParam437):
                    enumParam2 = enumParam437;
                case Head(enumParam438):
                    enumParam2 = enumParam438;
                case Aspect(enumParam439):
                    enumParam2 = enumParam439;
                case BossRushStatueUnlock(enumParam440):
                    enumParam2 = enumParam440;
            }
            flag2 = enumParam2 == "BSUp";
        } else {
            flag2 = true;
        }
        if (!flag2) {
            switch (this.ii.kind) {
                case Weapon(enumParam441):
                    enumParam2 = enumParam441;
                case Active(enumParam442):
                    enumParam2 = enumParam442;
                case Talisman(enumParam443):
                    enumParam2 = enumParam443;
                case BagItem(enumParam444):
                    enumParam2 = enumParam444;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam445):
                    enumParam2 = enumParam445;
                case PreciousLoot(enumParam446):
                    enumParam2 = enumParam446;
                case Meta(enumParam447):
                    enumParam2 = enumParam447;
                case Perk(enumParam448):
                    enumParam2 = enumParam448;
                case Skin(enumParam449):
                    enumParam2 = enumParam449;
                case Head(enumParam450):
                    enumParam2 = enumParam450;
                case Aspect(enumParam451):
                    enumParam2 = enumParam451;
                case BossRushStatueUnlock(enumParam452):
                    enumParam2 = enumParam452;
            }
            hasBr = enumParam2 == "QuarterUp";
        } else {
            hasBr = true;
        }
        switch (this.ii.kind) {
            case Weapon(enumParam393):
                enumParam2 = enumParam393;
            case Active(enumParam394):
                enumParam2 = enumParam394;
            case Talisman(enumParam395):
                enumParam2 = enumParam395;
            case BagItem(enumParam396):
                enumParam2 = enumParam396;
            case __D_Passive:
                enumParam2 = null;
            case Consumable(enumParam397):
                enumParam2 = enumParam397;
            case PreciousLoot(enumParam398):
                enumParam2 = enumParam398;
            case Meta(enumParam399):
                enumParam2 = enumParam399;
            case Perk(enumParam400):
                enumParam2 = enumParam400;
            case Skin(enumParam401):
                enumParam2 = enumParam401;
            case Head(enumParam402):
                enumParam2 = enumParam402;
            case Aspect(enumParam403):
                enumParam2 = enumParam403;
            case BossRushStatueUnlock(enumParam404):
                enumParam2 = enumParam404;
        }
        var enumParam3: String = "AnyUp";
        if (enumParam2 != "AnyUp") {
            switch (this.ii.kind) {
                case Weapon(enumParam453):
                    enumParam3 = enumParam453;
                case Active(enumParam454):
                    enumParam3 = enumParam454;
                case Talisman(enumParam455):
                    enumParam3 = enumParam455;
                case BagItem(enumParam456):
                    enumParam3 = enumParam456;
                case __D_Passive:
                    enumParam3 = null;
                case Consumable(enumParam457):
                    enumParam3 = enumParam457;
                case PreciousLoot(enumParam458):
                    enumParam3 = enumParam458;
                case Meta(enumParam459):
                    enumParam3 = enumParam459;
                case Perk(enumParam460):
                    enumParam3 = enumParam460;
                case Skin(enumParam461):
                    enumParam3 = enumParam461;
                case Head(enumParam462):
                    enumParam3 = enumParam462;
                case Aspect(enumParam463):
                    enumParam3 = enumParam463;
                case BossRushStatueUnlock(enumParam464):
                    enumParam3 = enumParam464;
            }
            flag3 = enumParam3 == "BTUp";
        } else {
            flag3 = true;
        }
        if (!flag3) {
            switch (this.ii.kind) {
                case Weapon(enumParam465):
                    enumParam3 = enumParam465;
                case Active(enumParam466):
                    enumParam3 = enumParam466;
                case Talisman(enumParam467):
                    enumParam3 = enumParam467;
                case BagItem(enumParam468):
                    enumParam3 = enumParam468;
                case __D_Passive:
                    enumParam3 = null;
                case Consumable(enumParam469):
                    enumParam3 = enumParam469;
                case PreciousLoot(enumParam470):
                    enumParam3 = enumParam470;
                case Meta(enumParam471):
                    enumParam3 = enumParam471;
                case Perk(enumParam472):
                    enumParam3 = enumParam472;
                case Skin(enumParam473):
                    enumParam3 = enumParam473;
                case Head(enumParam474):
                    enumParam3 = enumParam474;
                case Aspect(enumParam475):
                    enumParam3 = enumParam475;
                case BossRushStatueUnlock(enumParam476):
                    enumParam3 = enumParam476;
            }
            flag4 = enumParam3 == "TSUp";
        } else {
            flag4 = true;
        }
        if (!flag4) {
            switch (this.ii.kind) {
                case Weapon(enumParam477):
                    enumParam3 = enumParam477;
                case Active(enumParam478):
                    enumParam3 = enumParam478;
                case Talisman(enumParam479):
                    enumParam3 = enumParam479;
                case BagItem(enumParam480):
                    enumParam3 = enumParam480;
                case __D_Passive:
                    enumParam3 = null;
                case Consumable(enumParam481):
                    enumParam3 = enumParam481;
                case PreciousLoot(enumParam482):
                    enumParam3 = enumParam482;
                case Meta(enumParam483):
                    enumParam3 = enumParam483;
                case Perk(enumParam484):
                    enumParam3 = enumParam484;
                case Skin(enumParam485):
                    enumParam3 = enumParam485;
                case Head(enumParam486):
                    enumParam3 = enumParam486;
                case Aspect(enumParam487):
                    enumParam3 = enumParam487;
                case BossRushStatueUnlock(enumParam488):
                    enumParam3 = enumParam488;
            }
            hasTa = enumParam3 == "QuarterUp";
        } else {
            hasTa = true;
        }
        switch (this.ii.kind) {
            case Weapon(enumParam405):
                enumParam3 = enumParam405;
            case Active(enumParam406):
                enumParam3 = enumParam406;
            case Talisman(enumParam407):
                enumParam3 = enumParam407;
            case BagItem(enumParam408):
                enumParam3 = enumParam408;
            case __D_Passive:
                enumParam3 = null;
            case Consumable(enumParam409):
                enumParam3 = enumParam409;
            case PreciousLoot(enumParam410):
                enumParam3 = enumParam410;
            case Meta(enumParam411):
                enumParam3 = enumParam411;
            case Perk(enumParam412):
                enumParam3 = enumParam412;
            case Skin(enumParam413):
                enumParam3 = enumParam413;
            case Head(enumParam414):
                enumParam3 = enumParam414;
            case Aspect(enumParam415):
                enumParam3 = enumParam415;
            case BossRushStatueUnlock(enumParam416):
                enumParam3 = enumParam416;
        }
        var enumParam4: String = "AnyUp";
        if (enumParam3 != "AnyUp") {
            switch (this.ii.kind) {
                case Weapon(enumParam489):
                    enumParam4 = enumParam489;
                case Active(enumParam490):
                    enumParam4 = enumParam490;
                case Talisman(enumParam491):
                    enumParam4 = enumParam491;
                case BagItem(enumParam492):
                    enumParam4 = enumParam492;
                case __D_Passive:
                    enumParam4 = null;
                case Consumable(enumParam493):
                    enumParam4 = enumParam493;
                case PreciousLoot(enumParam494):
                    enumParam4 = enumParam494;
                case Meta(enumParam495):
                    enumParam4 = enumParam495;
                case Perk(enumParam496):
                    enumParam4 = enumParam496;
                case Skin(enumParam497):
                    enumParam4 = enumParam497;
                case Head(enumParam498):
                    enumParam4 = enumParam498;
                case Aspect(enumParam499):
                    enumParam4 = enumParam499;
                case BossRushStatueUnlock(enumParam500):
                    enumParam4 = enumParam500;
            }
            flag5 = enumParam4 == "TSUp";
        } else {
            flag5 = true;
        }
        if (!flag5) {
            switch (this.ii.kind) {
                case Weapon(enumParam501):
                    enumParam4 = enumParam501;
                case Active(enumParam502):
                    enumParam4 = enumParam502;
                case Talisman(enumParam503):
                    enumParam4 = enumParam503;
                case BagItem(enumParam504):
                    enumParam4 = enumParam504;
                case __D_Passive:
                    enumParam4 = null;
                case Consumable(enumParam505):
                    enumParam4 = enumParam505;
                case PreciousLoot(enumParam506):
                    enumParam4 = enumParam506;
                case Meta(enumParam507):
                    enumParam4 = enumParam507;
                case Perk(enumParam508):
                    enumParam4 = enumParam508;
                case Skin(enumParam509):
                    enumParam4 = enumParam509;
                case Head(enumParam510):
                    enumParam4 = enumParam510;
                case Aspect(enumParam511):
                    enumParam4 = enumParam511;
                case BossRushStatueUnlock(enumParam512):
                    enumParam4 = enumParam512;
            }
            flag6 = enumParam4 == "BSUp";
        } else {
            flag6 = true;
        }
        if (!flag6) {
            switch (this.ii.kind) {
                case Weapon(enumParam513):
                    enumParam4 = enumParam513;
                case Active(enumParam514):
                    enumParam4 = enumParam514;
                case Talisman(enumParam515):
                    enumParam4 = enumParam515;
                case BagItem(enumParam516):
                    enumParam4 = enumParam516;
                case __D_Passive:
                    enumParam4 = null;
                case Consumable(enumParam517):
                    enumParam4 = enumParam517;
                case PreciousLoot(enumParam518):
                    enumParam4 = enumParam518;
                case Meta(enumParam519):
                    enumParam4 = enumParam519;
                case Perk(enumParam520):
                    enumParam4 = enumParam520;
                case Skin(enumParam521):
                    enumParam4 = enumParam521;
                case Head(enumParam522):
                    enumParam4 = enumParam522;
                case Aspect(enumParam523):
                    enumParam4 = enumParam523;
                case BossRushStatueUnlock(enumParam524):
                    enumParam4 = enumParam524;
            }
            hasSu = enumParam4 == "QuarterUp";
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
            var enumParam5: String;
            var flag7: Bool;
            this.fTier.removeChildren();
            var fTier3: h2d.Flow = this.fTier;
            var fTier2: h2d.Flow = this.fTier;
            var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var v02: Null<Float> = (cast Data.gui.byId.get("co_windowWid") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_windowWid";
            }
            var nativeArray: Float = customStageWidth * (cast(v02, Float) * 0.01);
            switch (this.ii.kind) {
                case Weapon(enumParam128):
                    enumParam5 = enumParam128;
                case Active(enumParam129):
                    enumParam5 = enumParam129;
                case Talisman(enumParam130):
                    enumParam5 = enumParam130;
                case BagItem(enumParam131):
                    enumParam5 = enumParam131;
                case __D_Passive:
                    enumParam5 = null;
                case Consumable(enumParam132):
                    enumParam5 = enumParam132;
                case PreciousLoot(enumParam133):
                    enumParam5 = enumParam133;
                case Meta(enumParam134):
                    enumParam5 = enumParam134;
                case Perk(enumParam135):
                    enumParam5 = enumParam135;
                case Skin(enumParam136):
                    enumParam5 = enumParam136;
                case Head(enumParam137):
                    enumParam5 = enumParam137;
                case Aspect(enumParam138):
                    enumParam5 = enumParam138;
                case BossRushStatueUnlock(enumParam139):
                    enumParam5 = enumParam139;
            }
            var enumParam6: String = "AnyUp";
            if (enumParam5 != "AnyUp") {
                switch (this.ii.kind) {
                    case Weapon(enumParam140):
                        enumParam6 = enumParam140;
                    case Active(enumParam141):
                        enumParam6 = enumParam141;
                    case Talisman(enumParam142):
                        enumParam6 = enumParam142;
                    case BagItem(enumParam143):
                        enumParam6 = enumParam143;
                    case __D_Passive:
                        enumParam6 = null;
                    case Consumable(enumParam144):
                        enumParam6 = enumParam144;
                    case PreciousLoot(enumParam145):
                        enumParam6 = enumParam145;
                    case Meta(enumParam146):
                        enumParam6 = enumParam146;
                    case Perk(enumParam147):
                        enumParam6 = enumParam147;
                    case Skin(enumParam148):
                        enumParam6 = enumParam148;
                    case Head(enumParam149):
                        enumParam6 = enumParam149;
                    case Aspect(enumParam150):
                        enumParam6 = enumParam150;
                    case BossRushStatueUnlock(enumParam151):
                        enumParam6 = enumParam151;
                }
                flag7 = enumParam6 == "QuarterUp";
            } else {
                flag7 = true;
            }
            var tierWid: Float;
            tierWid = nativeArray * (flag7 ? 1.0 : 0.6666666666666666);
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
            customStageHeight = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageHeight = hxd.Window.getInstance().get_height();
        }
        fb3.y -= customStageHeight;
        this.fControlLabel.alpha = 0.0;

        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.y = cast(_setV, Float);
    }, null, this.fb.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, 100.0);
    };
    }

    public function get_tiersWid(): Int {
        var enumParam: String;
        var flag: Bool;
        var iiKind: tool.InventItemKind = this.ii.kind;
        switch (iiKind) {
            case Weapon(enumParam45):
                enumParam = enumParam45;
            case Active(enumParam46):
                enumParam = enumParam46;
            case Talisman(enumParam47):
                enumParam = enumParam47;
            case BagItem(enumParam48):
                enumParam = enumParam48;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam49):
                enumParam = enumParam49;
            case PreciousLoot(enumParam50):
                enumParam = enumParam50;
            case Meta(enumParam51):
                enumParam = enumParam51;
            case Perk(enumParam52):
                enumParam = enumParam52;
            case Skin(enumParam53):
                enumParam = enumParam53;
            case Head(enumParam54):
                enumParam = enumParam54;
            case Aspect(enumParam55):
                enumParam = enumParam55;
            case BossRushStatueUnlock(enumParam56):
                enumParam = enumParam56;
        }
        var enumParam2: String = "AnyUp";
        if (enumParam != "AnyUp") {
            var iiKind2: tool.InventItemKind = this.ii.kind;
            switch (iiKind2) {
                case Weapon(enumParam57):
                    enumParam2 = enumParam57;
                case Active(enumParam58):
                    enumParam2 = enumParam58;
                case Talisman(enumParam59):
                    enumParam2 = enumParam59;
                case BagItem(enumParam60):
                    enumParam2 = enumParam60;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam61):
                    enumParam2 = enumParam61;
                case PreciousLoot(enumParam62):
                    enumParam2 = enumParam62;
                case Meta(enumParam63):
                    enumParam2 = enumParam63;
                case Perk(enumParam64):
                    enumParam2 = enumParam64;
                case Skin(enumParam65):
                    enumParam2 = enumParam65;
                case Head(enumParam66):
                    enumParam2 = enumParam66;
                case Aspect(enumParam67):
                    enumParam2 = enumParam67;
                case BossRushStatueUnlock(enumParam68):
                    enumParam2 = enumParam68;
            }
            flag = enumParam2 == "QuarterUp";
        } else {
            flag = true;
        }
        return Std.int(cast(this.fTier.minWidth, Int) / (flag ? 3 : 2));
    }

    public function get_tiersHei(): Int {
        var value: Float = pr.Game.ME.hud.leftFlowT.localToGlobal(null).y - Std.int(this.get_pixelScale() * 30.0) * 2;
        var n: Int = (this.hasPerkAffected ? 0 : Std.int(this.get_pixelScale() * 40.0));
        return Std.int(value - n);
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
            var selection2: h2d.ScaleGrid = this.selection;
            var x: Float = this.tiers[this.curTierId].wrapper.x - Std.int(this.get_pixelScale() * 4.0);
            var y: Float = this.tiers[this.curTierId].wrapper.y - Std.int(this.get_pixelScale() * 4.0);
            selection2.x = x;
            selection2.y = y;
            var selection4: h2d.ScaleGrid = this.selection;
            var wid2: Int = this.tiers[this.curTierId].wid;
            var n: Int = Std.int(this.get_pixelScale() * 7.0);
            var pixelScale: Float = this.get_pixelScale();
            selection4.set_width(Std.int((wid2 + n) / pixelScale));
            var selection3: h2d.ScaleGrid = this.selection;
            var hei2: Int = this.tiers[this.curTierId].hei;
            var n2: Int = Std.int(this.get_pixelScale() * 8.0);
            var pixelScale2: Float = this.get_pixelScale();
            selection3.set_height(Std.int((hei2 + n2) / pixelScale2));
        } else {
            var tw2: Tweenie = this.tw;
            var value: Float = this.tiers[this.curTierId].wrapper.x - Std.int(this.get_pixelScale() * 4.0);
            layoutKey = "ts_speedCursor";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }

            var _tween: Tween = tw2.create_(function(): Dynamic { return this.selection.x; }, function(_setV: Dynamic) {
        var arg0Selection: h2d.ScaleGrid = this.selection;
        arg0Selection.x = cast(_setV, Float);
    }, null, value, TType.TEaseOut, cast(v02, Float) * 1000.0);
            var tw3: Tweenie = this.tw;
            var value2: Float = this.tiers[this.curTierId].wrapper.y - Std.int(this.get_pixelScale() * 4.0);
            layoutKey = "ts_speedCursor";
            var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }

            _tween = tw3.create_(function(): Dynamic { return this.selection.y; }, function(_setV: Dynamic) {
        var arg0Selection: h2d.ScaleGrid = this.selection;
        arg0Selection.y = cast(_setV, Float);
    }, null, value2, TType.TEaseOut, cast(v03, Float) * 1000.0);
            var tw4: Tweenie = this.tw;
            var wid3: Int = this.tiers[this.curTierId].wid;
            var n3: Int = Std.int(this.get_pixelScale() * 7.0);
            var pixelScale3: Float = this.get_pixelScale();
            var value3: Float = (wid3 + n3) / pixelScale3;
            layoutKey = "ts_speedCursor";
            var v04: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }

            _tween = tw4.create_(function(): Dynamic { return this.selection.width; }, function(_setV: Dynamic): Void { this.selection.set_width(cast(_setV, Int)); }, null, value3, TType.TEaseOut, cast(v04, Float) * 1000.0);
            var tw5: Tweenie = this.tw;
            var hei3: Int = this.tiers[this.curTierId].hei;
            var n4: Int = Std.int(this.get_pixelScale() * 8.0);
            var pixelScale4: Float = this.get_pixelScale();
            var value4: Float = (hei3 + n4) / pixelScale4;
            layoutKey = "ts_speedCursor";
            var v05: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }

            _tween = tw5.create_(function(): Dynamic { return this.selection.height; }, function(_setV: Dynamic): Void { this.selection.set_height(cast(_setV, Int)); }, null, value4, TType.TEaseOut, cast(v05, Float) * 1000.0);
        }
        for (tier in this.tiers) {
            tier.setSelected(this.tw, this.tiers[this.curTierId] == tier, instant);
        }
        this.updateCursor();
    }

    public function updateCursor(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        if (!this.closing && pr.Game.ME != null) {
            pr.Game.ME.hud.hideBuffs();
            var hud: HUD = pr.Game.ME.hud;
            var hero: en.Hero = this.hero;
            var ii2: tool.InventItem = this.tiers[this.curTierId].ii;
            if (ii2._itemData == null) {
                dataItem = Data.item;
                kind = ii2.kind;
                switch (kind) {
                    case Weapon(enumParam44):
                        enumParam = enumParam44;
                    case Active(enumParam45):
                        enumParam = enumParam45;
                    case Talisman(enumParam46):
                        enumParam = enumParam46;
                    case BagItem(enumParam47):
                        enumParam = enumParam47;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam48):
                        enumParam = enumParam48;
                    case PreciousLoot(enumParam49):
                        enumParam = enumParam49;
                    case Meta(enumParam50):
                        enumParam = enumParam50;
                    case Perk(enumParam51):
                        enumParam = enumParam51;
                    case Skin(enumParam52):
                        enumParam = enumParam52;
                    case Head(enumParam53):
                        enumParam = enumParam53;
                    case Aspect(enumParam54):
                        enumParam = enumParam54;
                    case BossRushStatueUnlock(enumParam55):
                        enumParam = enumParam55;
                }
                ii2._itemData = dataItem.byId.get(enumParam);
            }
            hud.showBuffFor(hero, ii2._itemData.tier1);
        }
    }

    public function validate(): Void {
        var enumParam: String;
        this.select(this.curTierId);
        this.hero.applyItemPickEffect(this.sourceEnt, this.tiers[this.curTierId].ii);
        var iiKind: tool.InventItemKind = this.tiers[this.curTierId].ii.kind;
        switch (iiKind) {
            case Weapon(enumParam88):
                enumParam = enumParam88;
            case Active(enumParam89):
                enumParam = enumParam89;
            case Talisman(enumParam90):
                enumParam = enumParam90;
            case BagItem(enumParam91):
                enumParam = enumParam91;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam92):
                enumParam = enumParam92;
            case PreciousLoot(enumParam93):
                enumParam = enumParam93;
            case Meta(enumParam94):
                enumParam = enumParam94;
            case Perk(enumParam95):
                enumParam = enumParam95;
            case Skin(enumParam96):
                enumParam = enumParam96;
            case Head(enumParam97):
                enumParam = enumParam97;
            case Aspect(enumParam98):
                enumParam = enumParam98;
            case BossRushStatueUnlock(enumParam99):
                enumParam = enumParam99;
        }
        pr.Game.ME.data.tierDistribution.registerPick(enumParam, null);
        this.closing = true;
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.hideBuffs();
            pr.Game.ME.resume();
        }
        var tween: Tween = this.tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 0.0, null, 100.0);
        var tween2: Tween = this.tw.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic): Void { var fb2: ui.FlowBox = this.fb; fb2.y = cast(_setV, Float); }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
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
        var paddingBottom: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.title).paddingBottom = paddingBottom;
        this.title.onResize();
        var line2: HSprite = this.line;
        var fTierMinWidth: Null<Int> = this.fTier.minWidth;
        var value: Float = this.get_pixelScale() * 12.0;
        var n: Int = cast(fTierMinWidth, Int) - Std.int(value);
        var line3: HSprite = this.line;
        var offset: h2d.col.IPoint;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData.x, frameData.y);
            line3.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            offset = new h2d.col.IPoint();
            var pivot1: SpritePivot = line3.pivot;
            if (!pivot1.isUndefined && !pivot1.usingFactor) {
                offset.x = -Std.int(line3.pivot.coordX + realX2);
                offset.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                var pivot2: SpritePivot = line3.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    offset.x = -Std.int(realWid * line3.pivot.centerFactorX + realX2);
                    offset.y = -Std.int(realHei * line3.pivot.centerFactorY + realY2);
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
        line2.scaleX = n / line3.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line4.scaleY = pixelScale;
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var fbBox: UIBox = this.fb.box;
        var x: Float = Std.int(customStageWidth - (fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2)) >> 1;
        var y2: Float = pr.Game.ME.hud.leftFlowT.localToGlobal(null).y;
        var fbBox2: UIBox = this.fb.box;
        var y: Int = Std.int(y2 - (fbBox2.hei + Std.int(fbBox2.padV * fbBox2.get_pixelScale()) * 2)) >> 1;
        fb2.x = x;
        fb2.y = y;
        var selection: h2d.ScaleGrid = this.selection;
        var pixelScale2: Float = this.get_pixelScale();
        selection.scaleX = pixelScale2;
        selection.scaleY = pixelScale2;
        this.select(this.curTierId, true);
    }

    public override function update(): Void {
        super.update();
        if (this.controller != null) {
            var flag: Bool;
            if (this.curTierId < this.tiers.length - 1) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var rtInputAction311: Int = 13;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    var parent2: tool.Controller = controller2.parent;
                    var isDown: Bool;
                    if (!parent2.padIsDown(parent2.get_bindings().padA[rtInputAction311]) && !parent2.padIsDown(parent2.get_bindings().padB[rtInputAction311]) && !parent2.padIsDown(parent2.get_bindings().padC[rtInputAction311])) {
                        var primary: Int = parent2.get_bindings().primary[rtInputAction311];
                        var isDown2: Bool;
                        if (!((parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0 ? false : hxd.Key.isDown(primary)))) {
                            var secondary: Int = parent2.get_bindings().secondary[rtInputAction311];
                            if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                                isDown2 = false;
                            } else {
                                isDown2 = hxd.Key.isDown(secondary);
                            }
                        } else {
                            isDown2 = true;
                        }
                        if (!isDown2) {
                            var third: Int = parent2.get_bindings().third[rtInputAction311];
                            isDown = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isDown(third));
                        } else {
                            isDown = true;
                        }
                    } else {
                        isDown = true;
                    }
                    flag = isDown || parent2.padIsDown(parent2.defaultInputsForDir(rtInputAction311)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(rtInputAction311)[1]);
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag && !this.cd.fastCheck.exists(54525952)) {
                this.select(this.curTierId + 1);
                var cdOwner1: libs.Cooldown = this.cd;
                var cdFps1: libs.Cooldown = this.cd;
                cdOwner1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var flag2: Bool;
            if (this.curTierId > 0) {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var rtInputAction3146: Int = 11;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    var parent3: tool.Controller = controller3.parent;
                    var isDown3: Bool;
                    if (!parent3.padIsDown(parent3.get_bindings().padA[rtInputAction3146]) && !parent3.padIsDown(parent3.get_bindings().padB[rtInputAction3146]) && !parent3.padIsDown(parent3.get_bindings().padC[rtInputAction3146])) {
                        var primary2: Int = parent3.get_bindings().primary[rtInputAction3146];
                        var isDown4: Bool;
                        if (!((parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0 ? false : hxd.Key.isDown(primary2)))) {
                            var secondary2: Int = parent3.get_bindings().secondary[rtInputAction3146];
                            if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                                isDown4 = false;
                            } else {
                                isDown4 = hxd.Key.isDown(secondary2);
                            }
                        } else {
                            isDown4 = true;
                        }
                        if (!isDown4) {
                            var third2: Int = parent3.get_bindings().third[rtInputAction3146];
                            isDown3 = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0 ? false : hxd.Key.isDown(third2));
                        } else {
                            isDown3 = true;
                        }
                    } else {
                        isDown3 = true;
                    }
                    flag2 = isDown3 || parent3.padIsDown(parent3.defaultInputsForDir(rtInputAction3146)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(rtInputAction3146)[1]);
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            if (flag2 && !this.cd.fastCheck.exists(54525952)) {
                this.select(this.curTierId - 1);
                var cdOwner2: libs.Cooldown = this.cd;
                var cdFps2: libs.Cooldown = this.cd;
                cdOwner2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            this.checkForFastCancel();
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool;
            var rtInputAction5968: Int = 14;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                var parent4: tool.Controller = controller4.parent;
                if (!parent4.padIsPressed(parent4.get_bindings().padA[rtInputAction5968]) && !parent4.padIsPressed(parent4.get_bindings().padB[rtInputAction5968]) && !parent4.padIsPressed(parent4.get_bindings().padC[rtInputAction5968])) {
                    var primary3: Int = parent4.get_bindings().primary[rtInputAction5968];
                    var isPressed2: Bool;
                    if (!((parent4.mode & tool.Controller.ENABLE_KEY == 0 || primary3 < 0 ? false : hxd.Key.isPressed(primary3)))) {
                        var secondary3: Int = parent4.get_bindings().secondary[rtInputAction5968];
                        if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || secondary3 < 0) {
                            isPressed2 = false;
                        } else {
                            isPressed2 = hxd.Key.isPressed(secondary3);
                        }
                    } else {
                        isPressed2 = true;
                    }
                    if (!isPressed2) {
                        var third3: Int = parent4.get_bindings().third[rtInputAction5968];
                        isPressed = (parent4.mode & tool.Controller.ENABLE_KEY == 0 || third3 < 0 ? false : hxd.Key.isPressed(third3));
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
                this.validate();
            }
        }
        this.selectionBlinkTime += this.tmod;
    }

    public function checkForFastCancel(): Void {
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        var flag4: Bool;
        var isDownDir: Bool;
        var flag5: Bool;
    var rtMotionDefault: Bool;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var isDownDir2: Bool = controller2.isDownDir(13);
        if (!isDownDir2) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction: Int = 11;
            isDownDir = controller3.isDownDir(11);
            flag5 = !isDownDir;
            isDownDir = flag5;
        } else {
            rtMotionDefault = false;
            isDownDir = rtMotionDefault;
        }
        if (isDownDir) {
            var cd2: Cooldown = this.cd;
            for (item in cd2.cdList) {
                if (item.k == 218103808) {
                    cd2.cdList.remove(item);
                    item.frames = 0.0;
                    item.cb = null;
                    cd2.fastCheck.remove(item.k);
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
            var value: Float = this.selectionBlinkTime * 0.1;
            var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
            }
            var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
            this.selection.alpha = 0.8 + value2;
        }
    }
}
