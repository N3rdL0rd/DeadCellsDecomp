// This file has been completely decompiled.
package ui.hud;

import ui.HUD;
import libs.heaps.HParticle;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.RGBReplace;
import ui.ControlIcon;
import ui.Text;
import ui.UIBox;
import ui.icon.Icon;
import ui.icon.TierIcon;

class Skill extends h2d.Layers {
    public static var DP_ID: Int = 0;
    public static var DP_BG: Int = Skill.DP_ID++;
    public static var DP_ICON: Int = Skill.DP_ID++;
    public static var DP_CD: Int = Skill.DP_ID++;
    public static var DP_AMMO: Int = Skill.DP_ID++;
    public static var DP_HL: Int = Skill.DP_ID++;
    public static var DP_BTN: Int = Skill.DP_ID++;
    public static var ICON_SIZE: Int = 24;
    public static var ICONBG_SIZE: Int = 30;

    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public var mainBg: UIBox;
    public var iconBgShader: RGBReplace;
    public var iconBg: HSprite;
    public var iconFg: HSprite;
    public var buffFlow: h2d.Flow;
    public var btn: ControlIcon;
    public var customIcon: h2d.Bitmap;
    public var customBg: h2d.Bitmap;
    public var icon: h2d.Bitmap;
    public var upIcon: h2d.Bitmap;
    public var tierIcon1: h2d.Bitmap;
    public var tierIcon2: h2d.Bitmap;
    public var showTierIcon: Bool;
    public var cdOvl: h2d.Bitmap;
    public var cdTxt: Text;
    public var ammoBarMode: Bool;
    public var ammoIcons: Array<h2d.Bitmap>;
    public var partialAmmoIcon: h2d.Bitmap;
    public var maxAmmoText: Text;
    public var maxAmmoBox: HSprite;
    public var cptFlow: h2d.Flow;
    public var cptTxt: Text;
    public var cptVal: Null<Int>;
    public var cptMax: Null<Int>;
    public var lvlBg: HSprite;
    public var lvlTxt: Text;
    public var boxHL: UIBox;
    public var gbHL: HSprite;
    public var heartsFlow: h2d.Flow;
    public var heartsIconFlow: h2d.Flow;
    public var heartsTxt: Text;
    public var heartsIcon: HSprite;
    public var disableAmmo: Bool;
    public var allowPartialAmmo: Bool;
    public var poweredFeedback: Bool;
    public var ii: tool.InventItem;
    public var availableTiers: Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>;
    public var activeTiers: Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>;
    public var tmpPoint: h2d.col.Point;

    public function new(act: Null<Int>, p: h2d.Object, ctrlBg: Bool = true, _showTierIcon: Bool = false) {
        var enumParam: String;
        var id2_2: String;
        var itemData: Rows.ItemRow2;
        var tier12: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var tier22: String;
        var flag: Bool;
        var ii2: tool.InventItem;
        var id3: String;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var flag2: Bool;
        this.onSkillReady = null;
        this.allowPartialAmmo = false;
        super(p);
        this.showTierIcon = _showTierIcon;
        this.disableAmmo = false;
        this.ii = null;
        this.availableTiers = ([] : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
        this.activeTiers = ([] : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
        if (this.ii != null) {
            var tierAll: Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }> = (cast (Data.tier.all));
            var n: Int = 0;
            while (n < tierAll.length) {
                var n2: Int;
                n2 = n;
                n++;
                var tierAll2: { var color: Int; var icon: Rows.ItemRowIcon; var id: String; };
                tierAll2 = tierAll[n2];
                var ii3: tool.InventItem;
                ii3 = this.ii;
                var id2: String;
                id2 = tierAll2.id;
                if (ii3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = ii3.kind;
                    switch (kind2) {
                        case Weapon(var31):
                            enumParam = var31;
                            id2_2 = var31;
                        case Active(var81):
                            enumParam = var81;
                            id2_2 = var81;
                        case Talisman(var82):
                            enumParam = var82;
                            id2_2 = var82;
                        case BagItem(var83):
                            enumParam = var83;
                            id2_2 = var83;
                        case __D_Passive:
                            id2_2 = null;
                        case Consumable(var85):
                            enumParam = var85;
                            id2_2 = var85;
                        case PreciousLoot(var86):
                            enumParam = var86;
                            id2_2 = var86;
                        case Meta(var87):
                            enumParam = var87;
                            id2_2 = var87;
                        case Perk(var88):
                            enumParam = var88;
                            id2_2 = var88;
                        case Skin(var89):
                            enumParam = var89;
                            id2_2 = var89;
                        case Head(var90):
                            enumParam = var90;
                            id2_2 = var90;
                        case Aspect(var91):
                            enumParam = var91;
                            id2_2 = var91;
                        case BossRushStatueUnlock(var92):
                            enumParam = var92;
                            id2_2 = var92;
                    }
                    ii3._itemData = dataItem.byId.get(id2_2);
                }
                itemData = (cast ii3._itemData);
                tier12 = ii3._itemData.tier1;
                id2_2 = id2;
                if (tier12 != id2) {
                    if (ii3._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = ii3.kind;
                        switch (kind3) {
                            case Weapon(var101):
                                enumParam = var101;
                                id2_2 = var101;
                            case Active(var102):
                                enumParam = var102;
                                id2_2 = var102;
                            case Talisman(var103):
                                enumParam = var103;
                                id2_2 = var103;
                            case BagItem(var104):
                                enumParam = var104;
                                id2_2 = var104;
                            case __D_Passive:
                                id2_2 = null;
                            case Consumable(var106):
                                enumParam = var106;
                                id2_2 = var106;
                            case PreciousLoot(var107):
                                enumParam = var107;
                                id2_2 = var107;
                            case Meta(var108):
                                enumParam = var108;
                                id2_2 = var108;
                            case Perk(var109):
                                enumParam = var109;
                                id2_2 = var109;
                            case Skin(var110):
                                enumParam = var110;
                                id2_2 = var110;
                            case Head(var111):
                                enumParam = var111;
                                id2_2 = var111;
                            case Aspect(var112):
                                enumParam = var112;
                                id2_2 = var112;
                            case BossRushStatueUnlock(var113):
                                enumParam = var113;
                                id2_2 = var113;
                        }
                        ii3._itemData = dataItem2.byId.get(id2_2);
                    }
                    tier22 = ii3._itemData.tier2;
                    id2_2 = id2;
                    flag = tier22 == id2;
                } else {
                    flag = true;
                }
                if (flag) {
                    this.availableTiers.push(tierAll2);
                }
                if (pr.Game.ME == null) {
                    ii2 = this.ii;
                    id3 = tierAll2.id;
                    if (ii2._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = ii2.kind;
                        switch (kind4) {
                            case Weapon(enumParam227):
                                enumParam = enumParam227;
                            case Active(enumParam228):
                                enumParam = enumParam228;
                            case Talisman(enumParam229):
                                enumParam = enumParam229;
                            case BagItem(enumParam230):
                                enumParam = enumParam230;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam231):
                                enumParam = enumParam231;
                            case PreciousLoot(enumParam232):
                                enumParam = enumParam232;
                            case Meta(enumParam233):
                                enumParam = enumParam233;
                            case Perk(enumParam234):
                                enumParam = enumParam234;
                            case Skin(enumParam235):
                                enumParam = enumParam235;
                            case Head(enumParam236):
                                enumParam = enumParam236;
                            case Aspect(enumParam237):
                                enumParam = enumParam237;
                            case BossRushStatueUnlock(enumParam238):
                                enumParam = enumParam238;
                        }
                        ii2._itemData = dataItem3.byId.get(enumParam);
                    }
                    id2_2 = ii2._itemData.tier1;
                    enumParam = id3;
                    if (id2_2 != id3) {
                        if (ii2._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = ii2.kind;
                            switch (kind5) {
                                case Weapon(enumParam239):
                                    enumParam = enumParam239;
                                case Active(enumParam240):
                                    enumParam = enumParam240;
                                case Talisman(enumParam241):
                                    enumParam = enumParam241;
                                case BagItem(enumParam242):
                                    enumParam = enumParam242;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam243):
                                    enumParam = enumParam243;
                                case PreciousLoot(enumParam244):
                                    enumParam = enumParam244;
                                case Meta(enumParam245):
                                    enumParam = enumParam245;
                                case Perk(enumParam246):
                                    enumParam = enumParam246;
                                case Skin(enumParam247):
                                    enumParam = enumParam247;
                                case Head(enumParam248):
                                    enumParam = enumParam248;
                                case Aspect(enumParam249):
                                    enumParam = enumParam249;
                                case BossRushStatueUnlock(enumParam250):
                                    enumParam = enumParam250;
                            }
                            ii2._itemData = dataItem4.byId.get(enumParam);
                        }
                        id2_2 = ii2._itemData.tier2;
                        enumParam = id3;
                        flag2 = id2_2 == id3;
                    } else {
                        flag2 = true;
                    }
                } else {
                    flag2 = false;
                }
                if (!flag2 && (pr.Game.ME == null || !this.ii.isAffectedByTier(pr.Game.ME.hero, tierAll2.id))) {
                    continue;
                }
                this.activeTiers.push(tierAll2);
            }
            this.updateAmmo();
        }
        this.availableTiers = ([] : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
        this.activeTiers = ([] : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
        this.ammoBarMode = false;
        this.ammoIcons = ([] : Array<h2d.Bitmap>);
        this.tmpPoint = new h2d.col.Point();
        if (ctrlBg) {
            this.mainBg = UIBox.drawBoxHud(0.0, 0.0, 0, 0, null);
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "skillSlotFull", 0, null);
        var zzParent0: h2d.Object = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.iconBg = hSprite;
        this.buffFlow = new h2d.Flow(null);
        this.iconBgShader = new RGBReplace(0, 0, null);
        (cast this.iconBg.addShader(this.iconBgShader) : RGBReplace);
        this.setIconBgColors(null, null);
        var hSprite2: HSprite = new HSprite(Assets.ui, "skillSlotLegendary", 0, null);
        var zzParent1: h2d.Object = null;
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.iconFg = hSprite2;
        this.iconFg.set_visible(false);
        if (ctrlBg) {
            super.addChildAt(this.mainBg, Skill.DP_BG);
        }
        super.addChildAt(this.iconBg, Skill.DP_BG);
        super.addChildAt(this.iconFg, Skill.DP_BG);
        super.addChildAt(this.buffFlow, Skill.DP_BTN);
        if (act != null) {
            this.setButton(act);
        }
        this.buffFlow.set_visible(false);
        this.buffFlow.set_isVertical(false);
        this.buffFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.buffFlow.set_verticalAlign(h2d.Flow.FlowAlign.Bottom);
        this.onResize();
    }

    public function setCustomIcon(tile: h2d.Tile): Void {
        if (this.btn != null) {
            var btn: ControlIcon = this.btn;
            if (btn != null && btn.parent != null) {
                btn.parent.removeChild(btn);
            }
        }
        if (this.customIcon != null) {
            var customIcon2: h2d.Bitmap = this.customIcon;
            if (customIcon2 != null && customIcon2.parent != null) {
                customIcon2.parent.removeChild(customIcon2);
            }
        }
        if (tile == null) {
            this.btn = null;
            this.customIcon = null;
            return;
        }
        this.customIcon = new h2d.Bitmap(tile, this);
        var customIcon3: h2d.Bitmap = this.customIcon;
        var pixelScale: Float = this.get_pixelScale();
        customIcon3.scaleX = pixelScale;
        customIcon3.scaleY = pixelScale;
        super.addChildAt(this.customIcon, Skill.DP_BTN);
        this.onResize();
    }

    public function setButton(act: Null<Int>): Void {
        if (this.btn != null) {
            var btn: ControlIcon = this.btn;
            if (btn != null && btn.parent != null) {
                btn.parent.removeChild(btn);
            }
        }
        if (this.customIcon != null) {
            var customIcon: h2d.Bitmap = this.customIcon;
            if (customIcon != null && customIcon.parent != null) {
                customIcon.parent.removeChild(customIcon);
            }
        }
        if (act == null) {
            this.btn = null;
            this.customIcon = null;
            return;
        }
        this.btn = ControlIcon.action(cast(act, Int), 0.5, 0.5, null);
        super.addChildAt(this.btn, Skill.DP_BTN);
        this.onResize();
    }

    public function setFade(fade: Bool): Void {
        if (this.icon != null) {
            this.icon.alpha = (fade ? 0.2 : 1.0);
        }
    }

    public function getAmmoRatio(): Float {
        return this.getAmmo() / this.getMaxAmmo();
    }

    public function updateAmmo(): Void {
        if (this.ii == null || this.disableAmmo || !this.hasAmmo()) {
            return;
        }
        if (this.ii.hasTag("FadeHudIconIfNoAmmo")) {
            this.setFade(this.getAmmo() <= 0.0);
        }
        if (this.getMaxAmmo() == 1) {
            return;
        }
        var e: h2d.Bitmap;
        var r: Float;
        var color: Int;
        if (this.getMaxAmmo() > 15) {
            this.ammoBarMode = true;
            var ammoIconsLength: Int = this.ammoIcons.length;
            if (ammoIconsLength != 2) {
                var e: h2d.Bitmap;
                for (e2 in this.ammoIcons) {
                    e = e2;
                    if (e != null && e.parent != null) {
                        e.parent.removeChild(e);
                    }
                }
                this.ammoIcons = ([] : Array<h2d.Bitmap>);
                e = new h2d.Bitmap(h2d.Tile.fromColor(16777215, 1, 1, null, null), null);
                super.addChildAt(e, Skill.DP_CD);
                this.ammoIcons.push(e);
                e = new h2d.Bitmap(h2d.Tile.fromColor(16777215, 1, 1, null, null), null);
                super.addChildAt(e, Skill.DP_CD);
                this.ammoIcons.push(e);
            }
            r = this.getAmmoRatio();
            var color2: h3d.Vector = this.ammoIcons[0].color;
            var value: Null<Float> = 0.2;
            if (value == null) {
                value = 1.0;
            }
            var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 16711680;
            color2.x = (n >> 16 & 255) / 255.0;
            color2.y = (n >> 8 & 255) / 255.0;
            color2.z = (n & 255) / 255.0;
            color2.w = (n >>> 24) / 255.0;
            var ammoIcon: h2d.Bitmap = this.ammoIcons[0];
            ammoIcon.scaleY = -1.0;
            var color3: h3d.Vector = this.ammoIcons[1].color;
            var n2: Int = Std.int(255.0) << 24 | (r == 1.0 ? 8635452 : (r >= 0.5 ? 16762368 : 13386334));
            color3.x = (n2 >> 16 & 255) / 255.0;
            color3.y = (n2 >> 8 & 255) / 255.0;
            color3.z = (n2 & 255) / 255.0;
            color3.w = (n2 >>> 24) / 255.0;
            var ammoIcon2: h2d.Bitmap = this.ammoIcons[1];
            ammoIcon2.scaleY = -r;
        } else {
            this.ammoBarMode = false;
            var j: Int;
            if (this.ammoIcons.length != this.getMaxAmmo()) {
                var e: h2d.Bitmap;
                for (e2 in this.ammoIcons) {
                    e = e2;
                    if (e != null && e.parent != null) {
                        e.parent.removeChild(e);
                    }
                }
                this.ammoIcons = ([] : Array<h2d.Bitmap>);
                j = 0;
                var maxAmmo: Int;
                maxAmmo = this.getMaxAmmo();
                while (j < maxAmmo) {
                    j++;
                    e = new h2d.Bitmap(h2d.Tile.fromColor(16777215, 1, 1, null, null), null);
                    super.addChildAt(e, Skill.DP_CD);
                    this.ammoIcons.push(e);
                }
            }
            if (this.allowPartialAmmo) {
                if (this.partialAmmoIcon == null) {
                    this.partialAmmoIcon = new h2d.Bitmap(h2d.Tile.fromColor(16777215, 1, 1, null, null), null);
                    this.partialAmmoIcon.alpha = 0.0;
                    super.addChildAt(this.partialAmmoIcon, Skill.DP_CD);
                }
            } else {
                if (this.partialAmmoIcon != null) {
                    var partialAmmoIcon2: h2d.Bitmap;
                    partialAmmoIcon2 = this.partialAmmoIcon;
                    if (partialAmmoIcon2 != null && partialAmmoIcon2.parent != null) {
                        partialAmmoIcon2.parent.removeChild(partialAmmoIcon2);
                    }
                    this.partialAmmoIcon = null;
                }
            }
            j = 0;
            r = this.getAmmoRatio();
            var ammo: Float = this.getAmmo();
            if (this.partialAmmoIcon != null) {
                this.partialAmmoIcon.alpha = 0.0;
            }
            for (e in this.ammoIcons) {
                var curAmmoIsUnavailable: Bool;
                curAmmoIsUnavailable = ammo < this.ammoIcons.length - j;
                e.alpha = (curAmmoIsUnavailable ? 0.2 : 1.0);
                color = 8635452;
                if (r < 1.0) {
                    if (r >= 0.5) {
                        color = 16762368;
                    } else {
                        color = 13386334;
                    }
                }
                var e1Color: h3d.Vector;
                e1Color = e.color;
                var n3: Int;
                n3 = Std.int(255.0) << 24 | color;
                e1Color.x = (n3 >> 16 & 255) / 255.0;
                e1Color.y = (n3 >> 8 & 255) / 255.0;
                e1Color.z = (n3 & 255) / 255.0;
                e1Color.w = (n3 >>> 24) / 255.0;
                if (this.allowPartialAmmo && curAmmoIsUnavailable) {
                    var leftOver: Float;
                    leftOver = ammo - (this.ammoIcons.length - (j + 1));
                    if (leftOver > 0.0 && leftOver < 1.0) {
                        this.partialAmmoIcon.alpha = 1.0;
                        var partialAmmoIcon3: h2d.Bitmap;
                        partialAmmoIcon3 = this.partialAmmoIcon;
                        partialAmmoIcon3.x = e.x;
                        var partialAmmoIcon4: h2d.Bitmap;
                        partialAmmoIcon4 = this.partialAmmoIcon;
                        partialAmmoIcon4.y = e.y + e.scaleY;
                        var partialAmmoIcon5: h2d.Bitmap;
                        partialAmmoIcon5 = this.partialAmmoIcon;
                        partialAmmoIcon5.scaleY = e.scaleY * leftOver * -1.0;
                        var partialAmmoIcon6: h2d.Bitmap;
                        partialAmmoIcon6 = this.partialAmmoIcon;
                        partialAmmoIcon6.scaleX = e.scaleX;
                        var partialAmmoIconColor: h3d.Vector;
                        partialAmmoIconColor = this.partialAmmoIcon.color;
                        var n4: Int;
                        n4 = Std.int(255.0) << 24 | color;
                        partialAmmoIconColor.x = (n4 >> 16 & 255) / 255.0;
                        partialAmmoIconColor.y = (n4 >> 8 & 255) / 255.0;
                        partialAmmoIconColor.z = (n4 & 255) / 255.0;
                        partialAmmoIconColor.w = (n4 >>> 24) / 255.0;
                    }
                }
                j++;
            }
        }
        this.onResize();
    }

    public function setVerboseAmmo(i: tool.InventItem): Void {
        if (i == null || i.getMaxAmmo() == 0 || i.hasTag("DisableVerboseAmmo")) {
            return;
        }
        if (this.maxAmmoBox == null) {
            var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
            var zzParent: h2d.Object = null;
            if (zzParent != null) {
                zzParent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            var zzSmooth: Null<Bool> = null;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            this.maxAmmoBox = hSprite;
            this.maxAmmoBox.alpha = 0.85;
            var maxAmmoBoxColor: h3d.Vector = this.maxAmmoBox.color;
            var value: Null<Float> = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
            maxAmmoBoxColor.x = (n >> 16 & 255) / 255.0;
            maxAmmoBoxColor.y = (n >> 8 & 255) / 255.0;
            maxAmmoBoxColor.z = (n & 255) / 255.0;
            maxAmmoBoxColor.w = (n >>> 24) / 255.0;
            super.addChildAt(this.maxAmmoBox, Skill.DP_AMMO);
        }
        if (this.maxAmmoText == null) {
            this.maxAmmoText = new Text(null, null, null);
            super.addChildAt(this.maxAmmoText, Skill.DP_AMMO);
        }
        this.maxAmmoText.set_text(Std.string(i.getMaxAmmo()));
    }

    public function getItem(): tool.InventItem {
        return this.ii;
    }

    public function compareActiveTier(tActiveTiers: Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>): Bool {
        if (tActiveTiers.length != this.activeTiers.length) {
            return false;
        }
        var activeTiersLength: Int = this.activeTiers.length;
        for (i in 0...activeTiersLength) {
            if (tActiveTiers[i] != this.activeTiers[i]) {
                return false;
            }
        }
        return true;
    }

    public function setBgColors(i: tool.InventItem, isInit: Bool = true): Void {
        var enumParam: String;
        var item: Rows.ItemRow2;
        var item2: Rows.ItemRow2;
        var flag: Bool;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var libGroup: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var libGroup3: LibGroup;
        var lib5: SpriteLib;
        var libGroup4: LibGroup;
        var frameData2: FrameData;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName5: String;
        var libGroup5: LibGroup;
        var lib7: SpriteLib;
        var groupName6: String;
        var libGroup6: LibGroup;
        var frameData3: FrameData;
        var pivot5: SpritePivot;
        var lib8: SpriteLib;
        var groupName7: String;
        var libGroup7: LibGroup;
        var lib9: SpriteLib;
        var libGroup8: LibGroup;
        var frameData4: FrameData;
        var pivot6: SpritePivot;
        var lib10: SpriteLib;
        var groupName8: String;
        var libGroup9: LibGroup;
        var lib11: SpriteLib;
        var groupName9: String;
        var libGroup10: LibGroup;
        var frameData5: FrameData;
        var pivot7: SpritePivot;
        var lib12: SpriteLib;
        var groupName10: String;
        var libGroup11: LibGroup;
        var lib13: SpriteLib;
        var groupName11: String;
        var libGroup12: LibGroup;
        var frameData6: FrameData;
        var pivot8: SpritePivot;
        var lib14: SpriteLib;
        var groupName12: String;
        var libGroup13: LibGroup;
        var lib15: SpriteLib;
        var groupName13: String;
        var libGroup14: LibGroup;
        var frameData7: FrameData;
        var newActiveTiers: Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }> = ([] : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
        var rtIterator8916Rows = (cast (cast (Data.tier.all)) : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
        var rtIterator8916Index: Int = 0;
        while (rtIterator8916Index < rtIterator8916Rows.length) {
            var t = rtIterator8916Rows[rtIterator8916Index++];
            if (pr.Game.ME == null) {
                var ii2: tool.InventItem = this.ii;
                var tId: String = t.id;
                if (ii2._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    switch (ii2.kind) {
                        case Weapon(enumParam910):
                            enumParam = enumParam910;
                        case Active(enumParam911):
                            enumParam = enumParam911;
                        case Talisman(enumParam912):
                            enumParam = enumParam912;
                        case BagItem(enumParam913):
                            enumParam = enumParam913;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam914):
                            enumParam = enumParam914;
                        case PreciousLoot(enumParam915):
                            enumParam = enumParam915;
                        case Meta(enumParam916):
                            enumParam = enumParam916;
                        case Perk(enumParam917):
                            enumParam = enumParam917;
                        case Skin(enumParam918):
                            enumParam = enumParam918;
                        case Head(enumParam919):
                            enumParam = enumParam919;
                        case Aspect(enumParam920):
                            enumParam = enumParam920;
                        case BossRushStatueUnlock(enumParam921):
                            enumParam = enumParam921;
                    }
                    ii2._itemData = dataItem.byId.get(enumParam);
                }
                enumParam = tId;
                if (ii2._itemData.tier1 != tId) {
                    if (ii2._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        switch (ii2.kind) {
                            case Weapon(enumParam922):
                                enumParam = enumParam922;
                            case Active(enumParam923):
                                enumParam = enumParam923;
                            case Talisman(enumParam924):
                                enumParam = enumParam924;
                            case BagItem(enumParam925):
                                enumParam = enumParam925;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam926):
                                enumParam = enumParam926;
                            case PreciousLoot(enumParam927):
                                enumParam = enumParam927;
                            case Meta(enumParam928):
                                enumParam = enumParam928;
                            case Perk(enumParam929):
                                enumParam = enumParam929;
                            case Skin(enumParam930):
                                enumParam = enumParam930;
                            case Head(enumParam931):
                                enumParam = enumParam931;
                            case Aspect(enumParam932):
                                enumParam = enumParam932;
                            case BossRushStatueUnlock(enumParam933):
                                enumParam = enumParam933;
                        }
                        ii2._itemData = dataItem2.byId.get(enumParam);
                    }
                    enumParam = tId;
                    flag = ii2._itemData.tier2 == tId;
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            if (flag || pr.Game.ME != null && this.ii.isAffectedByTier(pr.Game.ME.hero, t.id)) {
                newActiveTiers.push(t);
            }
        }
        this.iconFg.set_visible(false);
        if (i.hasAffix("Legendary")) {
            this.iconFg.set_visible(this.mainBg != null);
                        this.iconFg.set(null, "skillSlotLegendary");
            var iconBg2: HSprite = this.iconBg;
                        var enumParam2: String;
            iconBg2.set(null, "skillSlotFull");
            if (i._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                switch (i.kind) {
                    case Weapon(enumParam934):
                        enumParam2 = enumParam934;
                    case Active(enumParam935):
                        enumParam2 = enumParam935;
                    case Talisman(enumParam936):
                        enumParam2 = enumParam936;
                    case BagItem(enumParam937):
                        enumParam2 = enumParam937;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam938):
                        enumParam2 = enumParam938;
                    case PreciousLoot(enumParam939):
                        enumParam2 = enumParam939;
                    case Meta(enumParam940):
                        enumParam2 = enumParam940;
                    case Perk(enumParam941):
                        enumParam2 = enumParam941;
                    case Skin(enumParam942):
                        enumParam2 = enumParam942;
                    case Head(enumParam943):
                        enumParam2 = enumParam943;
                    case Aspect(enumParam944):
                        enumParam2 = enumParam944;
                    case BossRushStatueUnlock(enumParam945):
                        enumParam2 = enumParam945;
                }
                i._itemData = dataItem3.byId.get(enumParam2);
            }
            if (i._itemData.group == 7 || newActiveTiers.length == 0) {
                this.setIconBgColors(16046925, null);
            } else {
                this.setIconBgColors(Main.ME.options.getTierColor(newActiveTiers[0].id), 16046925);
            }
        } else {
            if (i.hasAffix("Colorless")) {
                this.iconFg.set_visible(this.mainBg != null);
                                this.iconFg.set(null, "skillSlotColorless");
                var iconBg3: HSprite = this.iconBg;
                                var enumParam3: String;
                iconBg3.set(null, "skillSlotFull");
                if (i._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    switch (i.kind) {
                        case Weapon(enumParam946):
                            enumParam3 = enumParam946;
                        case Active(enumParam947):
                            enumParam3 = enumParam947;
                        case Talisman(enumParam948):
                            enumParam3 = enumParam948;
                        case BagItem(enumParam949):
                            enumParam3 = enumParam949;
                        case __D_Passive:
                            enumParam3 = null;
                        case Consumable(enumParam950):
                            enumParam3 = enumParam950;
                        case PreciousLoot(enumParam951):
                            enumParam3 = enumParam951;
                        case Meta(enumParam952):
                            enumParam3 = enumParam952;
                        case Perk(enumParam953):
                            enumParam3 = enumParam953;
                        case Skin(enumParam954):
                            enumParam3 = enumParam954;
                        case Head(enumParam955):
                            enumParam3 = enumParam955;
                        case Aspect(enumParam956):
                            enumParam3 = enumParam956;
                        case BossRushStatueUnlock(enumParam957):
                            enumParam3 = enumParam957;
                    }
                    i._itemData = dataItem4.byId.get(enumParam3);
                }
                if (i._itemData.group == 7 || newActiveTiers.length == 0) {
                    this.setIconBgColors(11714781, null);
                } else {
                    this.setIconBgColors(Main.ME.options.getTierColor(newActiveTiers[0].id), 11714781);
                }
            } else {
                if (this.availableTiers.length == 1) {
                                        this.iconBg.set(null, "skillSlotFull");
                    this.setIconBgColors(Main.ME.options.getTierColor(newActiveTiers[0].id), null);
                } else {
                    if (this.availableTiers.length >= 2) {
                        this.setIconBgColors(Main.ME.options.getTierColor(this.availableTiers[0].id), Main.ME.options.getTierColor(this.availableTiers[1].id));
                        if (this.compareActiveTier(newActiveTiers) && !isInit) {
                            return;
                        }
                        if (isInit) {
                            if (newActiveTiers.length == 2) {
                                                                this.iconBg.set(null, "skillSlotBi");
                            } else {
                                                                this.iconBg.set(null, ((this.activeTiers[0] == this.availableTiers[0] ? "skillSlotBot" : "skillSlotTop")));
                            }
                        } else {
                            if (this.activeTiers.length == 2) {
                                this.iconBg.get_anim().play(((newActiveTiers[0] == this.availableTiers[0] ? "skillSlotAnimeBot" : "skillSlotAnimeTop")), null, null);
                            } else {
                                if (this.activeTiers[0] == this.availableTiers[0]) {
                                    if (newActiveTiers.length == 2) {
                                        this.iconBg.get_anim().play("skillSlotAnimeBot", null, null).reverse();
                                    } else {
                                        this.iconBg.get_anim().play("skillSlotAnimeBot", null, null).reverse().play("skillSlotAnimeTop", 1, true);
                                    }
                                } else {
                                    if (newActiveTiers.length == 2) {
                                        this.iconBg.get_anim().play("skillSlotAnimeTop", null, null).reverse();
                                    } else {
                                        this.iconBg.get_anim().play("skillSlotAnimeTop", null, null).reverse().play("skillSlotAnimeBot", 1, true);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        this.activeTiers = newActiveTiers;
    }

    public function setIconBgColors(c1: Null<Int>, c2: Null<Int>): Void {
        if (c1 == null) {
            c1 = 3360106;
        }
        if (c2 == null) {
            c2 = c1;
        }
        if (this.poweredFeedback) {
            this.iconBgShader.power = 3.0;
        } else {
            this.iconBgShader.power = 1.0;
        }
        var iconBgShaderColorR__: h3d.Vector = this.iconBgShader.colorR;
        var c1_2: Int = cast(c1, Int);
        iconBgShaderColorR__.x = (c1_2 >> 16 & 255) / 255.0;
        iconBgShaderColorR__.y = (c1_2 >> 8 & 255) / 255.0;
        iconBgShaderColorR__.z = (c1_2 & 255) / 255.0;
        iconBgShaderColorR__.w = (c1_2 >>> 24) / 255.0;
        var iconBgShaderColorG__: h3d.Vector = this.iconBgShader.colorG;
        var c2_2: Int = cast(c2, Int);
        iconBgShaderColorG__.x = (c2_2 >> 16 & 255) / 255.0;
        iconBgShaderColorG__.y = (c2_2 >> 8 & 255) / 255.0;
        iconBgShaderColorG__.z = (c2_2 & 255) / 255.0;
        iconBgShaderColorG__.w = (c2_2 >>> 24) / 255.0;
    }

    public function setTierIcon(item: tool.InventItem): Void {
        this.removeTierIcon();
        if (item.hasAffix("Colorless")) {
            var tiers: Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }> = cast (cast (Data.tier.all));
            var ti: Int = 0;
            while (ti < tiers.length) {
                var t: { var color: Int; var icon: Rows.ItemRowIcon; var id: String; } = tiers[ti++];
                if (pr.Game.ME != null && this.ii.isAffectedByTier(pr.Game.ME.hero, t.id)) {
                    this.tierIcon1 = new TierIcon(t.id, null);
                    super.addChildAt(this.tierIcon1, Skill.DP_ICON);
                    break;
                }
            }
            this.onResize();
            return;
        }
        if (this.availableTiers.length == 0) {
            return;
        }
        if (this.availableTiers.length >= 2) {
            if (this.activeTiers[0] != this.availableTiers[0]) {
                this.tierIcon1 = new TierIcon(this.availableTiers[0].id, null);
                this.tierIcon1.alpha = 0.3;
                this.tierIcon2 = new TierIcon(this.availableTiers[1].id, null);
            } else {
                this.tierIcon1 = new TierIcon(this.availableTiers[0].id, null);
                this.tierIcon2 = new TierIcon(this.availableTiers[1].id, null);
                this.tierIcon2.alpha = 0.3;
            }
            super.addChildAt(this.tierIcon1, Skill.DP_ICON);
            super.addChildAt(this.tierIcon2, Skill.DP_ICON);
        } else {
            this.tierIcon1 = new TierIcon(this.availableTiers[0].id, null);
            super.addChildAt(this.tierIcon1, Skill.DP_ICON);
        }
        this.onResize();
    }

    public function removeTierIcon(): Void {
        if (this.tierIcon1 != null) {
            var tierIcon12: h2d.Bitmap = this.tierIcon1;
            if (tierIcon12 != null && tierIcon12.parent != null) {
                tierIcon12.parent.removeChild(tierIcon12);
            }
        }
        if (this.tierIcon2 != null) {
            var tierIcon22: h2d.Bitmap = this.tierIcon2;
            if (tierIcon22 != null && tierIcon22.parent != null) {
                tierIcon22.parent.removeChild(tierIcon22);
            }
        }
    }

    public function useItem(i: tool.InventItem): Void {
        if (i == null) {
            if (this.poweredFeedback) {
                this.stopPoweredFeedback();
            }
            this.ii = null;
            this.availableTiers = ([] : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
            this.activeTiers = ([] : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
            if (this.ii != null) {
                var rpTiers = (cast (cast (Data.tier.all)) : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
                var rpIdx = 0;
                while (rpIdx < rpTiers.length) {
                    var rpTier = rpTiers[rpIdx++];
                    var ii3: tool.InventItem = this.ii;
                    var id2: String = rpTier.id;
                var rpHasTier:Bool;
                    if (ii3._itemData == null) {
                        var rpKey:String;
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        rpKey = ii3.getKindId();
                        var byId2: haxe.ds.StringMap<Dynamic> = dataItem.byId;
                        ii3._itemData = byId2.get(rpKey);
                    }
                    if (ii3._itemData.tier1 != id2) {
                        if (ii3._itemData == null) {
                            var rpKey:String;
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            rpKey = ii3.getKindId();
                            var byId3: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                            ii3._itemData = byId3.get(rpKey);
                        }
                        rpHasTier = ii3._itemData.tier2 == id2;
                    } else {
                        rpHasTier = true;
                    }
                    if (rpHasTier) {
                        this.availableTiers.push(rpTier);
                    }
                    var flag2: Bool;
                    if (pr.Game.ME == null) {
                        var ii2: tool.InventItem = this.ii;
                        var id3: String = rpTier.id;
                        if (ii2._itemData == null) {
                            var rpKey:String;
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            rpKey = ii2.getKindId();
                            var byId4: haxe.ds.StringMap<Dynamic> = dataItem3.byId;
                            ii2._itemData = byId4.get(rpKey);
                        }
                        if (ii2._itemData.tier1 != id3) {
                            if (ii2._itemData == null) {
                                var rpKey:String;
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                rpKey = ii2.getKindId();
                                var byId5: haxe.ds.StringMap<Dynamic> = dataItem4.byId;
                                ii2._itemData = byId5.get(rpKey);
                            }
                            flag2 = ii2._itemData.tier2 == id3;
                        } else {
                            flag2 = true;
                        }
                    } else {
                        flag2 = false;
                    }
                    if (flag2 || (pr.Game.ME != null && this.ii.isAffectedByTier(pr.Game.ME.hero, rpTier.id))) {
                        this.activeTiers.push(rpTier);
                    }
                }
                this.updateAmmo();
            }
            this.iconFg.set_visible(false);
            if (this.upIcon != null) {
                var upIcon2: h2d.Bitmap = this.upIcon;
                if (upIcon2 != null && upIcon2.parent != null) {
                    upIcon2.parent.removeChild(upIcon2);
                }
            }
            this.upIcon = null;
            if (this.tierIcon1 != null) {
                var tierIcon12: h2d.Bitmap = this.tierIcon1;
                if (tierIcon12 != null && tierIcon12.parent != null) {
                    tierIcon12.parent.removeChild(tierIcon12);
                }
            }
            this.tierIcon1 = null;
            if (this.tierIcon2 != null) {
                var tierIcon22: h2d.Bitmap = this.tierIcon2;
                if (tierIcon22 != null && tierIcon22.parent != null) {
                    tierIcon22.parent.removeChild(tierIcon22);
                }
            }
            this.tierIcon2 = null;
            if (this.icon != null) {
                var icon2: h2d.Bitmap = this.icon;
                if (icon2 != null && icon2.parent != null) {
                    icon2.parent.removeChild(icon2);
                }
            }
            this.icon = null;
            for (ammoIcon in this.ammoIcons) {
                if (ammoIcon != null && ammoIcon.parent != null) {
                    ammoIcon.parent.removeChild(ammoIcon);
                }
            }
            this.ammoIcons = ([] : Array<h2d.Bitmap>);
            if (this.partialAmmoIcon != null) {
                var partialAmmoIcon2: h2d.Bitmap = this.partialAmmoIcon;
                if (partialAmmoIcon2 != null && partialAmmoIcon2.parent != null) {
                    partialAmmoIcon2.parent.removeChild(partialAmmoIcon2);
                }
            }
            this.partialAmmoIcon = null;
            var iconBg2: HSprite = this.iconBg;
                        iconBg2.set(null, "skillSlotFull");
            this.setIconBgColors(null, null);
            return;
        }
        var flag3:Bool;
        if (this.ii != null && this.icon != null) {
                var str:String; var enumParam:String;
            str = i.getKindId();
                var enumParam:String;
            enumParam = this.ii.getKindId();
            flag3 = str != enumParam;
        } else {
            flag3 = true;
        }
        if (flag3) {
            if (this.poweredFeedback) {
                this.stopPoweredFeedback();
            }
            this.ii = null;
            this.availableTiers = ([] : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
            this.activeTiers = ([] : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
            if (this.ii != null) {
                var rpTiers = (cast (cast (Data.tier.all)) : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
                var rpIdx = 0;
                while (rpIdx < rpTiers.length) {
                    var rpTier2 = rpTiers[rpIdx++];
                    var ii4: tool.InventItem = this.ii;
                    var id4: String = rpTier2.id;
                    if (ii4._itemData == null) {
                        var rpKey:String;
                        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        rpKey = ii4.getKindId();
                        var byId6: haxe.ds.StringMap<Dynamic> = dataItem5.byId;
                        ii4._itemData = byId6.get(rpKey);
                    }
                    var flag4: Bool;
                    if (ii4._itemData.tier1 != id4) {
                        if (ii4._itemData == null) {
                            var rpKey:String;
                            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            rpKey = ii4.getKindId();
                            var byId7: haxe.ds.StringMap<Dynamic> = dataItem6.byId;
                            ii4._itemData = byId7.get(rpKey);
                        }
                        flag4 = ii4._itemData.tier2 == id4;
                    } else {
                        flag4 = true;
                    }
                    if (flag4) {
                        this.availableTiers.push(rpTier2);
                    }
                    var flag5: Bool;
                    if (pr.Game.ME == null) {
                        var ii5: tool.InventItem = this.ii;
                        var id5: String = rpTier2.id;
                        if (ii5._itemData == null) {
                            var rpKey:String;
                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            rpKey = ii5.getKindId();
                            var byId8: haxe.ds.StringMap<Dynamic> = dataItem7.byId;
                            ii5._itemData = byId8.get(rpKey);
                        }
                        if (ii5._itemData.tier1 != id5) {
                            if (ii5._itemData == null) {
                                var rpKey:String;
                                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                rpKey = ii5.getKindId();
                                var byId9: haxe.ds.StringMap<Dynamic> = dataItem8.byId;
                                ii5._itemData = byId9.get(rpKey);
                            }
                            flag5 = ii5._itemData.tier2 == id5;
                        } else {
                            flag5 = true;
                        }
                    } else {
                        flag5 = false;
                    }
                    if (flag5 || (pr.Game.ME != null && this.ii.isAffectedByTier(pr.Game.ME.hero, rpTier2.id))) {
                        this.activeTiers.push(rpTier2);
                    }
                }
                this.updateAmmo();
            }
            this.iconFg.set_visible(false);
            if (this.upIcon != null) {
                var upIcon3: h2d.Bitmap = this.upIcon;
                if (upIcon3 != null && upIcon3.parent != null) {
                    upIcon3.parent.removeChild(upIcon3);
                }
            }
            this.upIcon = null;
            if (this.tierIcon1 != null) {
                var tierIcon13: h2d.Bitmap = this.tierIcon1;
                if (tierIcon13 != null && tierIcon13.parent != null) {
                    tierIcon13.parent.removeChild(tierIcon13);
                }
            }
            this.tierIcon1 = null;
            if (this.tierIcon2 != null) {
                var tierIcon23: h2d.Bitmap = this.tierIcon2;
                if (tierIcon23 != null && tierIcon23.parent != null) {
                    tierIcon23.parent.removeChild(tierIcon23);
                }
            }
            this.tierIcon2 = null;
            if (this.icon != null) {
                var icon3: h2d.Bitmap = this.icon;
                if (icon3 != null && icon3.parent != null) {
                    icon3.parent.removeChild(icon3);
                }
            }
            this.icon = null;
            for (ammoIcon2 in this.ammoIcons) {
                if (ammoIcon2 != null && ammoIcon2.parent != null) {
                    ammoIcon2.parent.removeChild(ammoIcon2);
                }
            }
            this.ammoIcons = ([] : Array<h2d.Bitmap>);
            if (this.partialAmmoIcon != null) {
                var partialAmmoIcon3: h2d.Bitmap = this.partialAmmoIcon;
                if (partialAmmoIcon3 != null && partialAmmoIcon3.parent != null) {
                    partialAmmoIcon3.parent.removeChild(partialAmmoIcon3);
                }
            }
            this.partialAmmoIcon = null;
            var iconBg3: HSprite = this.iconBg;
            iconBg3.set(null, "skillSlotFull");
            this.setIconBgColors(null, null);
            this.ii = i;
            this.availableTiers = ([] : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
            this.activeTiers = ([] : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
            if (this.ii != null) {
                var rpTiers = (cast (cast (Data.tier.all)) : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
                var rpIdx = 0;
                while (rpIdx < rpTiers.length) {
                    var rpTier3 = rpTiers[rpIdx++];
                    var ii6: tool.InventItem = this.ii;
                    var id6: String = rpTier3.id;
                    if (ii6._itemData == null) {
                        var rpKey:String;
                        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        rpKey = ii6.getKindId();
                        var byId10: haxe.ds.StringMap<Dynamic> = dataItem9.byId;
                        ii6._itemData = byId10.get(rpKey);
                    }
                    var flag6: Bool;
                    if (ii6._itemData.tier1 != id6) {
                        if (ii6._itemData == null) {
                            var rpKey:String;
                            var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            rpKey = ii6.getKindId();
                            var byId11: haxe.ds.StringMap<Dynamic> = dataItem10.byId;
                            ii6._itemData = byId11.get(rpKey);
                        }
                        flag6 = ii6._itemData.tier2 == id6;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        this.availableTiers.push(rpTier3);
                    }
                    var flag7: Bool;
                    if (pr.Game.ME == null) {
                        var ii7: tool.InventItem = this.ii;
                        var rpTierId = rpTier3.id;
                        if (ii7._itemData == null) {
                            var rpKey:String;
                            var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            rpKey = ii7.getKindId();
                            var byId12: haxe.ds.StringMap<Dynamic> = dataItem11.byId;
                            ii7._itemData = byId12.get(rpKey);
                        }
                        if (ii7._itemData.tier1 != rpTierId) {
                            if (ii7._itemData == null) {
                                var rpKey:String;
                                var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                rpKey = ii7.getKindId();
                                var byId13: haxe.ds.StringMap<Dynamic> = dataItem12.byId;
                                ii7._itemData = byId13.get(rpKey);
                            }
                            flag7 = ii7._itemData.tier2 == rpTierId;
                        } else {
                            flag7 = true;
                        }
                    } else {
                        flag7 = false;
                    }
                    if (flag7 || (pr.Game.ME != null && this.ii.isAffectedByTier(pr.Game.ME.hero, rpTier3.id))) {
                        this.activeTiers.push(rpTier3);
                    }
                }
                this.updateAmmo();
            }
            this.setBgColors(i);
            if (i == null) {
                this.setIcon(null);
            } else {
                this.setItemIcon(i.getKindId());
            }
            this.setUpgradeLevel(i.getUpgradeLevel());
            if (this.showTierIcon && Main.ME.options.tierIcons) {
                this.setTierIcon(i);
            } else {
                this.removeTierIcon();
            }
        } else {
                var str:String; var enumParam:String;
            str = i.getKindId();
                var enumParam:String;
            if (str == this.ii.getKindId()) {
                this.setBgColors(i, false);
                this.setUpgradeLevel(i.getUpgradeLevel());
                this.ii = i;
                this.availableTiers = ([] : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
                this.activeTiers = ([] : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
                if (this.ii != null) {
                    var rpTiers = (cast (cast (Data.tier.all)) : Array<{ var color: Int; var icon: Rows.ItemRowIcon; var id: String; }>);
                    var rpIdx = 0;
                    while (rpIdx < rpTiers.length) {
                        var rpTier4 = rpTiers[rpIdx++];
                        var ii8: tool.InventItem = this.ii;
                        var id7: String = rpTier4.id;
                        if (ii8._itemData == null) {
                        var rpKey:String;
                            var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            rpKey = ii8.getKindId();
                            var byId14: haxe.ds.StringMap<Dynamic> = dataItem13.byId;
                            ii8._itemData = byId14.get(rpKey);
                        }
                        var flag8: Bool;
                        if (ii8._itemData.tier1 != id7) {
                            if (ii8._itemData == null) {
                        var rpKey:String;
                                var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                rpKey = ii8.getKindId();
                                var byId15: haxe.ds.StringMap<Dynamic> = dataItem14.byId;
                                ii8._itemData = byId15.get(rpKey);
                            }
                            flag8 = ii8._itemData.tier2 == id7;
                        } else {
                            flag8 = true;
                        }
                        if (flag8) {
                            this.availableTiers.push(rpTier4);
                        }
                        var flag: Bool;
                        if (pr.Game.ME == null) {
                            var ii9: tool.InventItem = this.ii;
                            var id8: String = rpTier4.id;
                            if (ii9._itemData == null) {
                        var rpKey:String;
                                var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                rpKey = ii9.getKindId();
                                var byId16: haxe.ds.StringMap<Dynamic> = dataItem15.byId;
                                ii9._itemData = byId16.get(rpKey);
                            }
                            if (ii9._itemData.tier1 != id8) {
                                if (ii9._itemData == null) {
                        var rpKey:String;
                                    var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    rpKey = ii9.getKindId();
                                    var byId17: haxe.ds.StringMap<Dynamic> = dataItem16.byId;
                                    ii9._itemData = byId17.get(rpKey);
                                }
                                flag = ii9._itemData.tier2 == id8;
                            } else {
                                flag = true;
                            }
                        } else {
                            flag = false;
                        }
                        if (flag || (pr.Game.ME != null && this.ii.isAffectedByTier(pr.Game.ME.hero, rpTier4.id))) {
                            this.activeTiers.push(rpTier4);
                        }
                    }
                    this.updateAmmo();
                }
                if (this.showTierIcon && Main.ME.options.tierIcons) {
                    this.setTierIcon(i);
                } else {
                    this.removeTierIcon();
                }
            }
        }
        this.hideCanBeEquippedHighlight();
    }

    public function showCanBeEquippedHighlight(): Void {
        if (this.boxHL == null) {
            this.boxHL = UIBox.drawBoxOutline(0.0, 0.0, 0, 0, 16777215, null);
            super.addChildAt(this.boxHL, Skill.DP_HL);
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = cast 0;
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
            var hSprite: HSprite = new HSprite(Assets.ui, "gradientTop", n);
            var zzParent: h2d.Object = null;
            if (zzParent != null) {
                zzParent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = cast(centerFactorX, Float);
            pivot.centerFactorY = cast(centerFactorY, Float);
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            var zzSmooth: Null<Bool> = null;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            this.gbHL = hSprite;
            super.addChildAt(this.gbHL, Skill.DP_BG);
            var gbHL2: HSprite = this.gbHL;
            gbHL2.rotation = -Math.PI * 0.5;
        }
        this.onResize();
    }

    public function hideCanBeEquippedHighlight(): Void {
        if (this.boxHL != null) {
            var boxHL2: UIBox = this.boxHL;
            if (boxHL2 != null && boxHL2.parent != null) {
                boxHL2.parent.removeChild(boxHL2);
            }
            this.boxHL = null;
            var gbHL2: HSprite = this.gbHL;
            if (gbHL2 != null && gbHL2.parent != null) {
                gbHL2.parent.removeChild(gbHL2);
            }
            this.gbHL = null;
        }
    }

    public function setUpgradeLevel(l: Int): Void {
        if (l <= 0 && this.upIcon != null) {
            var upIcon: h2d.Bitmap = this.upIcon;
            if (upIcon != null && upIcon.parent != null) {
                upIcon.parent.removeChild(upIcon);
            }
            this.upIcon = null;
            return;
        }
        if (l > 0 && l < 4) {
            if (this.upIcon == null) {
                var n: Null<Int>;
                n = l - 1;
                var value: Null<Float>;
                value = 0.5;
                var value2: Null<Float>;
                value2 = 0.5;
                if (value2 == null) {
                    value2 = 0.0;
                }
                if (value == null) {
                    value = 0.0;
                }
                if (n == null) {
                    n = 0;
                }
                this.upIcon = new h2d.Bitmap(Assets.gameElements.getTile("itemUpgrade", n, value, value2, null), null);
                super.addChildAt(this.upIcon, Skill.DP_ICON);
                this.onResize();
            }
            this.upIcon.tile = Assets.gameElements.getTile("itemUpgrade", l - 1, 0.5, 0.5, null);
        }
    }

    public function setIcon(t: h2d.Tile): Void {
        if (this.icon != null) {
            var icon: h2d.Bitmap = this.icon;
            if (icon != null && icon.parent != null) {
                icon.parent.removeChild(icon);
            }
        }
        if (t == null) {
            this.icon = null;
            return;
        }
        t.dx = -Std.int(0.5 * t.width);
        t.dy = -Std.int(0.5 * t.height);
        this.setBmpIcon(new h2d.Bitmap(t, null));
    }

    public function setItemIcon(itemKind: String): Void {
        var icon: Icon = Icon.createItemIcon(itemKind, null);
        icon.setCenterRatio(0.5, 0.5);
        this.setBmpIcon(icon);
    }

    public function setBmpIcon(bmp: h2d.Bitmap): Void {
        if (this.icon != null) {
            var icon: h2d.Bitmap = this.icon;
            if (icon != null && icon.parent != null) {
                icon.parent.removeChild(icon);
            }
        }
        this.icon = bmp;
        super.addChildAt(this.icon, Skill.DP_ICON);
        this.onResize();
    }

    public function hideIcon(): Void {
        if (this.icon == null) {
            return;
        }
        this.icon.alpha = 0.5;
    }

    public function showIcon(): Void {
        if (this.icon == null) {
            return;
        }
        this.icon.alpha = 1.0;
    }

    public function setCount(i: Int, max: Null<Int>): Void {
        if (this.cptFlow == null || this.cptTxt == null) {
            this.cptFlow = new h2d.Flow(null);
            this.cptFlow.set_borderWidth(10);
            this.cptFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
            this.cptFlow.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            this.cptTxt = new Text(this.cptFlow, true, null);
            super.addChildAt(this.cptFlow, Skill.DP_BTN);
            this.onResize();
        }
        this.cptTxt.set_visible(true);
        if (i != this.cptVal || max != this.cptMax) {
            this.cptVal = i;
            this.cptMax = max;
            this.cptTxt.set_text("" + i);
            if (max != null) {
                var cptTxt: Text;
                cptTxt = this.cptTxt;
                var text: String;
                text = cptTxt.text;
                var str: String = (max == null ? null : Std.string(max));
                cptTxt.set_text(text + "/" + str);
            }
        }
    }

    public function disableCount(): Void {
        if (this.cptTxt != null) {
            this.cptTxt.set_visible(false);
        }
    }

    public function setHeartsCost(cost: Int): Void {
        if (this.heartsFlow == null) {
            this.heartsFlow = new h2d.Flow(null);
            this.heartsFlow.set_borderWidth(10);
            this.heartsFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
            this.heartsFlow.set_verticalAlign(h2d.Flow.FlowAlign.Bottom);
            this.heartsFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 2.0));
            this.heartsTxt = Assets.makeText(null, null, true, this.heartsFlow);
            this.heartsIconFlow = new h2d.Flow(this.heartsFlow);
            var zzSmooth: Null<Bool> = null;
            var heartsIconFlow2: h2d.Object = this.heartsIconFlow;
            var hSprite: HSprite = new HSprite(Assets.gameElements, "RichterHeart", 0, null);
            if (heartsIconFlow2 != null) {
                heartsIconFlow2.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            this.heartsIcon = hSprite;
            var heartsIconFlow3: h2d.Flow = this.heartsIconFlow;
            var scaleX: Float = this.get_pixelScale() * 0.4;
            heartsIconFlow3.scaleX = scaleX;
            heartsIconFlow3.scaleY = scaleX;
            var heartsFlow: h2d.Flow = this.heartsFlow;
            var scaleX2: Float = this.get_pixelScale() * 0.3;
            heartsFlow.scaleX = scaleX2;
            heartsFlow.scaleY = scaleX2;
            super.addChildAt(this.heartsFlow, Skill.DP_BTN);
        }
        this.heartsTxt.set_text("" + cost);
        this.heartsFlow.set_visible(cost > 0);
    }

    public function disableHearts(): Void {
        if (this.heartsFlow != null) {
            this.heartsFlow.set_visible(false);
        }
    }

    public function highlight(color: Int = 16762368, time: Float = 1.75): Void {
        var pps: Int = 6;
        var nparts: Int = Math.round(time * pps);
        var t: h2d.Tile = Assets.fx.getTile("squareGlow", 0, 0.5, 0.5, null);
        var tmpPoint: h2d.col.Point = this.tmpPoint;
        var iconBgX: Float = this.iconBg.x;
        var value: Float = Skill.ICONBG_SIZE * 0.5;
        var x: Float = Std.int(iconBgX + Std.int(this.get_pixelScale() * value));
        var iconBgY: Float = this.iconBg.y;
        var value2: Float = Skill.ICONBG_SIZE * 0.5;
        var y: Int = Std.int(iconBgY + Std.int(this.get_pixelScale() * value2));
        tmpPoint.x = x;
        tmpPoint.y = y;
        var pt: h2d.col.Point = Main.ME.localToGlobal(this, this.tmpPoint.x, this.tmpPoint.y);
        var value3: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
        var pscale: Float = (Std.int(this.get_pixelScale() * value3) + 12) / t.width;
        for (i in 0...nparts) {
            var p: HParticle = HUD.ME.createPart(t, pt.x, pt.y, false);
            var value4: Float = i / (nparts - 1);
            p.set_delayS(value4 * time);
            p.colorize(color);
            p.setScale(pscale);
            p.ds = pscale * 0.025;
            p.setFadeS(1.0, 0.0, 0.3);
            p.set_lifeS(0.0);
        }
    }

    public function popCdr(sec: Float): Void {
        var c: Int = 7100891;
        var t: h2d.Tile = Assets.fx.getTile("squareGlow", 0, 0.5, 0.5, null);
        var tmpPoint: h2d.col.Point = this.tmpPoint;
        var iconBgX: Float = this.iconBg.x;
        var value: Float = Skill.ICONBG_SIZE * 0.5;
        var x: Float = Std.int(iconBgX + Std.int(this.get_pixelScale() * value));
        var iconBgY: Float = this.iconBg.y;
        var value2: Float = Skill.ICONBG_SIZE * 0.5;
        var y: Int = Std.int(iconBgY + Std.int(this.get_pixelScale() * value2));
        tmpPoint.x = x;
        tmpPoint.y = y;
        var pt: h2d.col.Point = Main.ME.localToGlobal(this, this.tmpPoint.x, this.tmpPoint.y);
        var value3: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
        var pscale: Float = (Std.int(this.get_pixelScale() * value3) + 12) / t.width;
        var p: HParticle = HUD.ME.createPart(t, pt.x, pt.y, false);
        p.colorize(c);
        p.scaleX = p.scaleY = pscale + 0.35;
        p.ds = -pscale * 0.01;
        p.setFadeS(1.0, 0.0, 0.3);
        p.set_lifeS(0.2);
    }

    public function showBuff(icons: Array<h2d.Tile>): Void {
        this.buffFlow.set_visible(true);
        this.buffFlow.removeChildren();
        for (e in icons) {
            new h2d.Bitmap(e, this.buffFlow);
        }
    }

    public function hideBuff(): Void {
        this.buffFlow.set_visible(false);
    }

    public function setCooldown(t: Float, r: Float): Void {
        if (this.cdOvl == null) {
            this.cdOvl = new h2d.Bitmap(Assets.ui.getTile("walterWhite"), null);
            var cdOvlColor: h3d.Vector = this.cdOvl.color;
            cdOvlColor.x = 0.0;
            cdOvlColor.y = 0.0;
            cdOvlColor.z = 0.0;
            cdOvlColor.w = 1.0;
            this.cdOvl.alpha = 0.66;
            this.cdTxt = Assets.makeText(null, null, true, null);
            this.cdTxt.set_textAlign(h2d.Text.Align.Center);
            super.addChildAt(this.cdOvl, Skill.DP_CD);
            super.addChildAt(this.cdTxt, Skill.DP_CD);
            this.cdOvl.set_visible(false);
            this.cdTxt.set_visible(false);
            this.onResize();
        }
        if (t != 0.0 && r != 0.0) {
            this.cdOvl.set_visible(true);
            this.cdTxt.set_visible(true);
            this.cdTxt.set_text("" + Math.ceil(t));
        } else {
            var wasUnderCd: Bool = this.cdOvl.visible;
            this.cdOvl.set_visible(false);
            this.cdTxt.set_visible(false);
            if (wasUnderCd) {
                this.onCooldownReady();
            }
        }
    }

    public function cancelCooldown(): Void {
        if (this.cdOvl != null) {
            var wasUnderCd: Bool = this.cdOvl.visible;
            this.cdOvl.set_visible(false);
            this.cdTxt.set_visible(false);
        }
    }

    public function playMirroredFx(fxName: String): Void {
        var p1: HParticle = HUD.ME.createPart(Assets.fx.getTile(fxName), null, null, null);
        var p2: HParticle = HUD.ME.createPart(Assets.fx.getTile(fxName), null, null, null);
        var tmpPoint: h2d.col.Point = this.tmpPoint;
        var iconbgSize: Int = Skill.ICONBG_SIZE;
        var pixelScale: Float = this.get_pixelScale();
        pixelScale *= iconbgSize;
        var x: Float = Std.int(pixelScale) >> 1;
        var iconbgSize2: Float = Skill.ICONBG_SIZE;
        var y: Int = Std.int(this.get_pixelScale() * iconbgSize2) >> 1;
        tmpPoint.x = x;
        tmpPoint.y = y;
        var pt: h2d.col.Point = Main.ME.localToGlobal(this, this.tmpPoint.x, this.tmpPoint.y);
        var iconbgSize3: Float = Skill.ICONBG_SIZE;
        var ps: Float = Std.int(this.get_pixelScale() * iconbgSize3) / 32.0;
        p1.playAnimAndKill(Assets.fx, fxName, 0.33);
        p2.playAnimAndKill(Assets.fx, fxName, 0.33);
        var p1T: h2d.Tile = p1.t;
        p1T.dx = -Std.int(0.5 * p1T.width);
        p1T.dy = -Std.int(1.0 * p1T.height);
        p1.animXr = 0.5;
        p1.animYr = 1.0;
        var p2T: h2d.Tile = p2.t;
        p2T.dx = -Std.int(0.5 * p2T.width);
        p2T.dy = -Std.int(1.0 * p2T.height);
        p2.animXr = 0.5;
        p2.animYr = 1.0;
        p1.x = pt.x;
        p1.y = pt.y;
        p2.x = pt.x;
        p2.y = pt.y;
        p2.scaleX = ps;
        p1.scaleX = ps;
        p1.scaleY = ps;
        p2.scaleY = -ps;
    }

    public function onCooldownReady(): Void {
        if (this.ii == null) {
            return;
        }
        this.highlight(42751, cast 1);
        this.playMirroredFx("coupDeFoutre");
        if (this.onSkillReady != null) {
            this.onSkillReady();
        }
        if (!this.ii.hasTag("NoCooldownReadySfx")) {
            var audio: Audio = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audio.playUIEvent((cast loader.loadCache("sfx/active/active_cooldown.wav", hxd.res.Sound) : hxd.res.Sound), null);
        }
    }

    public function setPoweredFeedback(): Void {
        if (this.getItem() == null) {
            return;
        }
        this.poweredFeedback = true;
        this.setBgColors(this.getItem());
        this.highlight(16735744, 0.5);
    }

    public function stopPoweredFeedback(): Void {
        if (this.getItem() == null) {
            return;
        }
        this.poweredFeedback = false;
        this.setBgColors(this.getItem());
    }

    public function onResize(): Void {
        if (this.mainBg != null) {
            var mainBg: UIBox = this.mainBg;
            var value: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var n: Int = Std.int(this.get_pixelScale() * value);
            var iconbgSize: Int = Skill.ICONBG_SIZE;
            var n2: Int = (this.mainBg == null ? 0 : 12);
            var dim7:Float = (iconbgSize + n2);
            var value2: Float = this.get_pixelScale() * dim7;
            mainBg.onResize(n, Std.int(value2));
            var alphaKey = "hud_bgOpacity";
            var v02: Null<Float> = (cast Data.gui.byId.get(alphaKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + alphaKey;
            }
            this.mainBg.alpha = cast(v02, Float);
            var iconBg2: HSprite = this.iconBg;
            var pixelScale2: Float = Std.int(this.get_pixelScale());
            var pixelScale3: Float = Std.int(this.get_pixelScale());
            iconBg2.x = pixelScale2;
            iconBg2.y = pixelScale3;
        }
        var iconBg3: HSprite = this.iconBg;
        var pixelScale4: Float = this.get_pixelScale();
        iconBg3.scaleX = pixelScale4;
        iconBg3.scaleY = pixelScale4;
        var iconFg: HSprite = this.iconFg;
        var pixelScale5: Float = this.get_pixelScale();
        iconFg.scaleX = pixelScale5;
        iconFg.scaleY = pixelScale5;
        if (this.customBg != null) {
            var customBg2: h2d.Bitmap = this.customBg;
            var pixelScale6: Float = Std.int(this.get_pixelScale());
            var pixelScale7: Float = Std.int(this.get_pixelScale());
            customBg2.x = pixelScale6;
            customBg2.y = pixelScale7;
            var customBg3: h2d.Bitmap = this.customBg;
            var pixelScale8: Float = Main.ME.pixelScale;
            customBg3.scaleX = pixelScale8;
            customBg3.scaleY = pixelScale8;
        }
        if (this.boxHL != null) {
            var boxHL2: UIBox = this.boxHL;
            var value3: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var n3: Int = Std.int(this.get_pixelScale() * value3);
            var iconbgSize2: Int = Skill.ICONBG_SIZE;
            var n4: Int = (this.mainBg == null ? 0 : 12);
            var dim55:Float = (iconbgSize2 + n4);
            var value4: Float = this.get_pixelScale() * dim55;
            boxHL2.onResize(n3, Std.int(value4));
            var gbHL3: HSprite = this.gbHL;
            var scaleX: Float = this.get_pixelScale() * 0.05;
            gbHL3.scaleX = scaleX;
            var gbHL4: HSprite = this.gbHL;
            var value5: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var n5: Int = Std.int(this.get_pixelScale() * value5);
            var gbHL2: HSprite = this.gbHL;
            var iPoint: h2d.col.IPoint;
            if (!gbHL2.destroyed && gbHL2.lib != null && gbHL2.groupName != null && gbHL2.frameData != null) {
                var frameData2: FrameData = gbHL2.frameData;
                gbHL2.rawTile.setPosition(frameData2.x, frameData2.y);
                gbHL2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float = frameData2.realX;
                var realY2: Float = frameData2.realY;
                var realWid2: Float = frameData2.realWid;
                var realHei2: Float = frameData2.realHei;
                iPoint = new h2d.col.IPoint();
                var rpPivot = gbHL2.pivot;
                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                    iPoint.x = -Std.int(gbHL2.pivot.coordX + realX2);
                    iPoint.y = -Std.int(gbHL2.pivot.coordY + realY2);
                } else {
                    var rpPivot2 = gbHL2.pivot;
                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                        iPoint.x = -Std.int(realWid2 * gbHL2.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei2 * gbHL2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = gbHL2.rawTile.width;
                var rawTileHeight: Float = gbHL2.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var rpPivot3 = gbHL2.pivot;
                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                    iPoint.x = -Std.int(gbHL2.pivot.coordX);
                    iPoint.y = -Std.int(gbHL2.pivot.coordY);
                } else {
                    var rpPivot4 = gbHL2.pivot;
                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * gbHL2.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * gbHL2.pivot.centerFactorY);
                    }
                }
            }
            gbHL2.rawTile.dx = iPoint.x;
            gbHL2.rawTile.dy = iPoint.y;
            gbHL4.scaleY = n5 / gbHL2.rawTile.height;
            var gbHL5: HSprite = this.gbHL;
            var y: Float = Std.int(this.get_pixelScale() * 2.0);
            gbHL5.y = y;
        }
        if (this.btn != null) {
            this.btn.get_pixelScale = this.get_pixelScale;
            this.btn.onResize();
            var btn: ControlIcon = this.btn;
            var iconbgSize3: Int = Skill.ICONBG_SIZE;
            var n6: Int = (this.mainBg == null ? 0 : 2);
            var dim117:Float = (iconbgSize3 + n6);
            var x: Float = Std.int(this.get_pixelScale() * dim117) >> 1;
            var value6: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 12);
            var n7: Int = Std.int(this.get_pixelScale() * value6);
            var value7: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 12);
            var n8: Int = Std.int(this.get_pixelScale() * value7);
            var iconbgSize4: Int = Skill.ICONBG_SIZE;
            var n9: Int = (this.mainBg == null ? 0 : 2);
            var dim124:Float = (iconbgSize4 + n9);
            var n10: Int = Std.int(this.get_pixelScale() * dim124);
            var py128:Float = n7 - (n8 - n10 >> 1);
            btn.x = x;
            btn.y = py128;
        }
        if (this.customIcon != null) {
            var customIcon2: h2d.Bitmap = this.customIcon;
            var pixelScale9: Float = this.get_pixelScale();
            customIcon2.scaleX = pixelScale9;
            customIcon2.scaleY = pixelScale9;
            var customIcon3: h2d.Bitmap = this.customIcon;
            var iconbgSize5: Int = Skill.ICONBG_SIZE;
            var n11: Int = (this.mainBg == null ? 0 : 2);
            var dim140:Float = (iconbgSize5 + n11);
            var x2: Float = Std.int(this.get_pixelScale() * dim140) >> 1;
            var value8: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 12);
            var n12: Int = Std.int(this.get_pixelScale() * value8);
            var value9: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 12);
            var n13: Int = Std.int(this.get_pixelScale() * value9);
            var iconbgSize6: Int = Skill.ICONBG_SIZE;
            var n14: Int = (this.mainBg == null ? 0 : 2);
            var dim147:Float = (iconbgSize6 + n14);
            var n15: Int = Std.int(this.get_pixelScale() * dim147);
            var py151:Float = n12 - (n13 - n15 >> 1);
            customIcon3.x = x2;
            customIcon3.y = py151;
        }
        if (this.icon != null) {
            var icon2: h2d.Bitmap = this.icon;
            var pixelScale10: Float = this.get_pixelScale();
            icon2.scaleX = pixelScale10;
            icon2.scaleY = pixelScale10;
            var icon3: h2d.Bitmap = this.icon;
            var iconBgX: Float = this.iconBg.x;
            var value10: Float = Skill.ICONBG_SIZE * 0.5;
            var x3: Float = Std.int(iconBgX + Std.int(this.get_pixelScale() * value10));
            var iconBgY: Float = this.iconBg.y;
            var value11: Float = Skill.ICONBG_SIZE * 0.5;
            var y2: Float = Std.int(iconBgY + Std.int(this.get_pixelScale() * value11));
            icon3.x = x3;
            icon3.y = y2;
        }
        if (this.upIcon != null) {
            var upIcon2: h2d.Bitmap = this.upIcon;
            var iconBgX2: Float = this.iconBg.x;
            var value12: Float = Skill.ICONBG_SIZE * 0.5;
            var x4: Float = Std.int(iconBgX2 + Std.int(this.get_pixelScale() * value12));
            var pixelScale11: Float = this.get_pixelScale();
            upIcon2.x = x4;
            upIcon2.y = pixelScale11;
            var upIcon3: h2d.Bitmap = this.upIcon;
            var pixelScale12: Float = this.get_pixelScale();
            upIcon3.scaleX = pixelScale12;
            upIcon3.scaleY = pixelScale12;
        }
        if (this.tierIcon1 != null) {
            var tierIcon12: h2d.Bitmap = this.tierIcon1;
            var scaleX2: Float = this.get_pixelScale() * 0.5;
            tierIcon12.scaleX = scaleX2;
            tierIcon12.scaleY = scaleX2;
            var tierIcon13: h2d.Bitmap = this.tierIcon1;
            var iconbgSize7: Float = Skill.ICONBG_SIZE;
            var n16: Int = Std.int(this.get_pixelScale() * iconbgSize7);
            var y3: Float = n16 + 2.0 * this.get_pixelScale();
            tierIcon13.x = 0.0;
            tierIcon13.y = y3;
        }
        if (this.tierIcon2 != null) {
            var tierIcon22: h2d.Bitmap = this.tierIcon2;
            var scaleX3: Float = this.get_pixelScale() * 0.5;
            tierIcon22.scaleX = scaleX3;
            tierIcon22.scaleY = scaleX3;
            var tierIcon23: h2d.Bitmap = this.tierIcon2;
            var value13: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var value14: Float = Std.int(this.get_pixelScale() * value13);
            var size: h2d.col.Bounds = this.tierIcon2.getSize(null);
            var x5: Float = value14 - size.xMax;
            var iconbgSize8: Float = Skill.ICONBG_SIZE;
            var n17: Int = Std.int(this.get_pixelScale() * iconbgSize8);
            var y4: Float = n17 + 2.0 * this.get_pixelScale();
            tierIcon23.x = x5;
            tierIcon23.y = y4;
        }
        if (this.cdOvl != null) {
            var cdOvl: h2d.Bitmap = this.cdOvl;
            cdOvl.x = this.iconBg.x;
            cdOvl.y = this.iconBg.y;
            var cdOvlTile: h2d.Tile = this.cdOvl.tile;
            var iconbgSize9: Float = Skill.ICONBG_SIZE;
            var n18: Int = Std.int(this.get_pixelScale() * iconbgSize9);
            var iconbgSize10: Float = Skill.ICONBG_SIZE;
            cdOvlTile.scaleToSize(n18, Std.int(this.get_pixelScale() * iconbgSize10));
            var cdTxt2: Text = this.cdTxt;
            var iconbgSize11: Int = Skill.ICONBG_SIZE;
            var n19: Int = (this.mainBg == null ? 0 : 2);
            var dim241:Float = (iconbgSize11 + n19);
            var assigned:Float = Std.int(this.get_pixelScale() * dim241);
            cdTxt2.maxWidthWanted = assigned;
            cdTxt2.onResize();
            var cdTxt3: Text = this.cdTxt;
            var iconBgY2: Float = this.iconBg.y;
            var value15: Float = Skill.ICONBG_SIZE * 0.5;
            var y5: Float = Std.int(iconBgY2 + Std.int(this.get_pixelScale() * value15)) >> 1;
            cdTxt3.y = y5;
        }
        if (this.cptFlow != null && this.cptTxt != null) {
            this.cptFlow.set_borderWidth(10);
            this.cptFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
            this.cptFlow.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            this.cptTxt.onResize();
        }
        if (this.heartsFlow != null && this.heartsTxt != null) {
            this.heartsFlow.set_borderWidth(10);
            this.heartsFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
            this.heartsFlow.set_verticalAlign(h2d.Flow.FlowAlign.Bottom);
            this.heartsFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 2.0));
            var heartsFlow2: h2d.Flow = this.heartsFlow;
            var scaleX4: Float = this.get_pixelScale() * 0.3;
            heartsFlow2.scaleX = scaleX4;
            heartsFlow2.scaleY = scaleX4;
            var heartsFlow3: h2d.Flow = this.heartsFlow;
            var iconbgSize12: Float = Skill.ICONBG_SIZE;
            var x6: Float = Std.int(this.get_pixelScale() * iconbgSize12) * 0.5 - this.heartsFlow.get_outerWidth() * this.heartsFlow.scaleX * 0.5 + this.get_pixelScale();
            var y6: Float = -this.heartsFlow.get_outerHeight() * this.heartsFlow.scaleY - 2.0 * this.get_pixelScale();
            heartsFlow3.x = x6;
            heartsFlow3.y = y6;
            var heartsIconFlow: h2d.Flow = this.heartsIconFlow;
            var scaleX5: Float = this.get_pixelScale() * 0.5;
            heartsIconFlow.scaleX = scaleX5;
            heartsIconFlow.scaleY = scaleX5;
            this.heartsTxt.onResize();
        }
        if (this.lvlTxt != null) {
            this.lvlTxt.onResize();
            var lvlTxt3: Text = this.lvlTxt;
            var value16: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            lvlTxt3.set_maxWidth(Std.int(this.get_pixelScale() * value16) / this.lvlTxt.scaleX);
            var lvlTxt2: Text = this.lvlTxt;
            var y7: Float = this.lvlTxt.font.size * this.lvlTxt.scaleY * 0.5 * -1.0 + this.get_pixelScale();
            lvlTxt2.y = y7;
            var lvlBg2: HSprite = this.lvlBg;
            var pixelScale15: Float = this.get_pixelScale();
            lvlBg2.scaleX = pixelScale15;
            lvlBg2.scaleY = pixelScale15;
            var lvlBg3: HSprite = this.lvlBg;
            var value17: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var n20: Int = Std.int(this.get_pixelScale() * value17);
            var lvlBg4: HSprite = this.lvlBg;
            var iPoint2: h2d.col.IPoint;
            if (!lvlBg4.destroyed && lvlBg4.lib != null && lvlBg4.groupName != null && lvlBg4.frameData != null) {
                var frameData3: FrameData = lvlBg4.frameData;
                lvlBg4.rawTile.setPosition(frameData3.x, frameData3.y);
                lvlBg4.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float = frameData3.realX;
                var realY3: Float = frameData3.realY;
                var realWid3: Float = frameData3.realWid;
                var realHei3: Float = frameData3.realHei;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot5 = lvlBg4.pivot;
                if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                    iPoint2.x = -Std.int(lvlBg4.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(lvlBg4.pivot.coordY + realY3);
                } else {
                    var rpPivot6 = lvlBg4.pivot;
                    if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                        iPoint2.x = -Std.int(realWid3 * lvlBg4.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * lvlBg4.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float = lvlBg4.rawTile.width;
                var rawTileHeight2: Float = lvlBg4.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot7 = lvlBg4.pivot;
                if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                    iPoint2.x = -Std.int(lvlBg4.pivot.coordX);
                    iPoint2.y = -Std.int(lvlBg4.pivot.coordY);
                } else {
                    var rpPivot8 = lvlBg4.pivot;
                    if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                        iPoint2.x = -Std.int(rawTileWidth2 * lvlBg4.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * lvlBg4.pivot.centerFactorY);
                    }
                }
            }
            lvlBg4.rawTile.dx = iPoint2.x;
            lvlBg4.rawTile.dy = iPoint2.y;
            var newSize:Float = n20;
            var rawTileWidth3: Float = lvlBg4.rawTile.width;
            var value18: Float = newSize - rawTileWidth3 * this.get_pixelScale();
            var x7: Float = Std.int(value18) >> 1;
            var y8: Float = -5.0 * this.get_pixelScale();
            lvlBg3.x = x7;
            lvlBg3.y = y8;
        }
        var w: Int = 3;
        if (this.ammoBarMode && this.ammoIcons[0] != null && this.ammoIcons[1] != null) {
            var value19: Float = this.ammoIcons[1].scaleY / this.ammoIcons[0].scaleY;
            var r: Float = (value19 < 0.0 ? -value19 : value19);
            var iconbgSize13: Float = Skill.ICONBG_SIZE;
            var n21: Int = Std.int(this.get_pixelScale() * iconbgSize13);
            var h = n21 - 4.0 * this.get_pixelScale();
            var ammoIcon: h2d.Bitmap = this.ammoIcons[0];
            var value20: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var n22: Int = Std.int(this.get_pixelScale() * value20);
            var x8: Float = n22 - (w + 3) * this.get_pixelScale();
            ammoIcon.x = x8;
            var ammoIcon2: h2d.Bitmap = this.ammoIcons[0];
            var iconbgSize14: Float = Skill.ICONBG_SIZE;
            var value21: Float = Std.int(this.get_pixelScale() * iconbgSize14);
            var y9: Float = value21 - this.get_pixelScale();
            ammoIcon2.y = y9;
            var ammoIcon3: h2d.Bitmap = this.ammoIcons[0];
            var scaleX6: Float = w * this.get_pixelScale();
            ammoIcon3.scaleX = scaleX6;
            var ammoIcon4: h2d.Bitmap = this.ammoIcons[0];
            ammoIcon4.scaleY = -h;
            var ammoIcon5: h2d.Bitmap = this.ammoIcons[1];
            var value22: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var n23: Int = Std.int(this.get_pixelScale() * value22);
            var x9: Float = n23 - (w + 3) * this.get_pixelScale();
            ammoIcon5.x = x9;
            var ammoIcon6: h2d.Bitmap = this.ammoIcons[1];
            var iconbgSize15: Float = Skill.ICONBG_SIZE;
            var value23: Float = Std.int(this.get_pixelScale() * iconbgSize15);
            var y10: Float = value23 - this.get_pixelScale();
            ammoIcon6.y = y10;
            var ammoIcon7: h2d.Bitmap = this.ammoIcons[1];
            var scaleX7: Float = w * this.get_pixelScale();
            ammoIcon7.scaleX = scaleX7;
            var ammoIcon8: h2d.Bitmap = this.ammoIcons[1];
            ammoIcon8.scaleY = -h * r;
        } else {
            var i = 0;
            var bg:Float = Skill.ICONBG_SIZE;
            var totalHei = Std.int(this.get_pixelScale()*bg) - this.get_pixelScale();
            var h = totalHei / this.ammoIcons.length - this.get_pixelScale();
            for (e in this.ammoIcons) {
                var width:Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
                var px = Std.int(this.get_pixelScale()*width) - (w+3)*this.get_pixelScale();
                e.x = px;
                var oy = 2.0 * this.get_pixelScale();
                e.y = oy + totalHei * i / this.ammoIcons.length;
                var sx = w*this.get_pixelScale();
                e.scaleX = sx;
                e.scaleY = h;
                i++;
            }
        }
        if (this.maxAmmoText != null) {
            this.maxAmmoText.onResize();
            var maxAmmoBox2: HSprite = this.maxAmmoBox;
            var scaleX8: Float = 11.0 * this.get_pixelScale();
            maxAmmoBox2.scaleX = scaleX8;
            var maxAmmoBox3: HSprite = this.maxAmmoBox;
            var scaleY: Float = 9.0 * this.get_pixelScale();
            maxAmmoBox3.scaleY = scaleY;
            var maxAmmoBox4: HSprite = this.maxAmmoBox;
            var pixelScale24: Float = this.get_pixelScale();
            var iconbgSize16: Float = Skill.ICONBG_SIZE;
            var y11: Float = Std.int(this.get_pixelScale() * iconbgSize16) - this.maxAmmoBox.scaleY - this.get_pixelScale();
            maxAmmoBox4.x = pixelScale24;
            maxAmmoBox4.y = y11;
            var maxAmmoText2: Text = this.maxAmmoText;
            var maxAmmoBoxX: Float = this.maxAmmoBox.x;
            var maxAmmoBoxScaleX: Float = this.maxAmmoBox.scaleX;
            var maxAmmoText3: Text = this.maxAmmoText;
            var x10: Float = maxAmmoBoxX + (maxAmmoBoxScaleX - Std.int(maxAmmoText3.get_textWidth() * maxAmmoText3.scaleX)) * 0.5;
            var maxAmmoBoxY: Float = this.maxAmmoBox.y;
            var maxAmmoBoxScaleY: Float = this.maxAmmoBox.scaleY;
            var maxAmmoText4: Text = this.maxAmmoText;
            var y12: Float = maxAmmoBoxY + (maxAmmoBoxScaleY - Std.int(maxAmmoText4.get_textHeight() * maxAmmoText4.scaleY) - this.get_pixelScale()) * 0.5;
            maxAmmoText2.x = x10;
            maxAmmoText2.y = y12;
        }
        if (this.btn != null) {
            this.btn.set_visible(!Main.ME.options.hideControls);
        }
        var buffFlow: h2d.Flow = this.buffFlow;
        var pixelScale25: Float = this.get_pixelScale();
        buffFlow.scaleX = pixelScale25;
        buffFlow.scaleY = pixelScale25;
        this.buffFlow.reflow();
    }

    public override function getBoundsRec(relativeTo: h2d.Object, out: h2d.col.Bounds, forSize: Bool): Void {
        super.syncPos();
        var value: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
        var n: Int = Std.int(this.get_pixelScale() * value);
        var iconbgSize: Int = Skill.ICONBG_SIZE;
        var n2: Int = (this.mainBg == null ? 0 : 12);
        var value2: Float = this.get_pixelScale() * (iconbgSize + n2);
        super.addBounds(relativeTo, out, 0.0, 0.0, n, Std.int(value2));
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        super.sync(ctx);
        if (this.boxHL != null) {
            var value: Float = 0.2 * Math.cos(ctx.time * 10.0);
            this.gbHL.alpha = 0.5 + value;
            var value2: Float = 0.2 * Math.cos(ctx.time * 10.0);
            this.boxHL.alpha = 0.8 + value2;
        }
        if (this.buffFlow.visible) {
            var buffFlow: h2d.Flow = this.buffFlow;
            var iconbgSize: Int = Skill.ICONBG_SIZE;
            var n: Int = (this.mainBg == null ? 0 : 2);
            var value3: Float = Std.int(this.get_pixelScale() * (iconbgSize + n)) - this.buffFlow.get_outerWidth() * this.buffFlow.scaleX;
            var y: Float = this.buffFlow.get_outerHeight() * this.buffFlow.scaleY * -0.5 + 1.5 * this.get_pixelScale() * Math.cos(ctx.time * 8.0);
            buffFlow.x = value3 * 0.5;
            buffFlow.y = y;
        }
    }

    public dynamic function hasAmmo(): Bool {
        return this.ii.hasTag("LimitedAmmo");
    }

    public dynamic function getMaxAmmo(): Int {
        return this.ii.getMaxAmmo();
    }

    public dynamic function getAmmo(): Float {
        return this.ii.ammo;
    }

    public var onSkillReady: (Void -> Dynamic);
}
