// This file has been completely decompiled.
package ui.hud;

import ui.HUD;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager.SpriteLib;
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
    public var availableTiers: Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>;
    public var activeTiers: Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>;
    public var tmpPoint: h2d.col.Point;

    public function new(act: Null<Int>, p: h2d.Object<Dynamic>, ctrlBg: Bool = true, _showTierIcon: Bool = false) {
        var var33: String;
        var var32: String;
        var var95: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var tier12: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var tier22: String;
        var var35: Bool;
        var ii2: tool.InventItem;
        var id3: String;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var38: Bool;
        this.onSkillReady = null;
        this.allowPartialAmmo = false;
        super(p);
        this.showTierIcon = _showTierIcon;
        this.disableAmmo = false;
        this.ii = null;
        this.availableTiers = ([] : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
        this.activeTiers = ([] : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
        if (this.ii != null) {
            var tierAll: Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }> = (cast (Data.tier.all));
            var var18: Int = 0;
            while (var18 < tierAll.length) {
                var var22: Int;
                var22 = var18;
                var18++;
                var var25: { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; };
                var25 = tierAll[var22];
                var ii3: tool.InventItem;
                ii3 = this.ii;
                var id2: String;
                id2 = var25.id;
                if (ii3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = ii3.kind;
                    switch (kind2) {
                        case Weapon(var31):
                            var33 = var31;
                            var32 = var31;
                        case Active(var81):
                            var33 = var81;
                            var32 = var81;
                        case Talisman(var82):
                            var33 = var82;
                            var32 = var82;
                        case BagItem(var83):
                            var33 = var83;
                            var32 = var83;
                        case __D_Passive:
                            var32 = null;
                        case Consumable(var85):
                            var33 = var85;
                            var32 = var85;
                        case PreciousLoot(var86):
                            var33 = var86;
                            var32 = var86;
                        case Meta(var87):
                            var33 = var87;
                            var32 = var87;
                        case Perk(var88):
                            var33 = var88;
                            var32 = var88;
                        case Skin(var89):
                            var33 = var89;
                            var32 = var89;
                        case Head(var90):
                            var33 = var90;
                            var32 = var90;
                        case Aspect(var91):
                            var33 = var91;
                            var32 = var91;
                        case BossRushStatueUnlock(var92):
                            var33 = var92;
                            var32 = var92;
                    }
                    ii3._itemData = dataItem.byId.get(var32);
                }
                var95 = (cast ii3._itemData);
                tier12 = ii3._itemData.tier1;
                var32 = id2;
                if (tier12 != id2) {
                    if (ii3._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = ii3.kind;
                        switch (kind3) {
                            case Weapon(var101):
                                var33 = var101;
                                var32 = var101;
                            case Active(var102):
                                var33 = var102;
                                var32 = var102;
                            case Talisman(var103):
                                var33 = var103;
                                var32 = var103;
                            case BagItem(var104):
                                var33 = var104;
                                var32 = var104;
                            case __D_Passive:
                                var32 = null;
                            case Consumable(var106):
                                var33 = var106;
                                var32 = var106;
                            case PreciousLoot(var107):
                                var33 = var107;
                                var32 = var107;
                            case Meta(var108):
                                var33 = var108;
                                var32 = var108;
                            case Perk(var109):
                                var33 = var109;
                                var32 = var109;
                            case Skin(var110):
                                var33 = var110;
                                var32 = var110;
                            case Head(var111):
                                var33 = var111;
                                var32 = var111;
                            case Aspect(var112):
                                var33 = var112;
                                var32 = var112;
                            case BossRushStatueUnlock(var113):
                                var33 = var113;
                                var32 = var113;
                        }
                        ii3._itemData = dataItem2.byId.get(var32);
                    }
                    tier22 = ii3._itemData.tier2;
                    var32 = id2;
                    var35 = tier22 == id2;
                } else {
                    var35 = true;
                }
                if (var35) {
                    this.availableTiers.push(var25);
                }
                if (pr.Game.ME == null) {
                    ii2 = this.ii;
                    id3 = var25.id;
                    if (ii2._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = ii2.kind;
                        switch (kind4) {
                            case Weapon(enumParam227):
                                var33 = enumParam227;
                            case Active(enumParam228):
                                var33 = enumParam228;
                            case Talisman(enumParam229):
                                var33 = enumParam229;
                            case BagItem(enumParam230):
                                var33 = enumParam230;
                            case __D_Passive:
                                var33 = null;
                            case Consumable(enumParam231):
                                var33 = enumParam231;
                            case PreciousLoot(enumParam232):
                                var33 = enumParam232;
                            case Meta(enumParam233):
                                var33 = enumParam233;
                            case Perk(enumParam234):
                                var33 = enumParam234;
                            case Skin(enumParam235):
                                var33 = enumParam235;
                            case Head(enumParam236):
                                var33 = enumParam236;
                            case Aspect(enumParam237):
                                var33 = enumParam237;
                            case BossRushStatueUnlock(enumParam238):
                                var33 = enumParam238;
                        }
                        ii2._itemData = dataItem3.byId.get(var33);
                    }
                    var32 = ii2._itemData.tier1;
                    var33 = id3;
                    if (var32 != id3) {
                        if (ii2._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = ii2.kind;
                            switch (kind5) {
                                case Weapon(enumParam239):
                                    var33 = enumParam239;
                                case Active(enumParam240):
                                    var33 = enumParam240;
                                case Talisman(enumParam241):
                                    var33 = enumParam241;
                                case BagItem(enumParam242):
                                    var33 = enumParam242;
                                case __D_Passive:
                                    var33 = null;
                                case Consumable(enumParam243):
                                    var33 = enumParam243;
                                case PreciousLoot(enumParam244):
                                    var33 = enumParam244;
                                case Meta(enumParam245):
                                    var33 = enumParam245;
                                case Perk(enumParam246):
                                    var33 = enumParam246;
                                case Skin(enumParam247):
                                    var33 = enumParam247;
                                case Head(enumParam248):
                                    var33 = enumParam248;
                                case Aspect(enumParam249):
                                    var33 = enumParam249;
                                case BossRushStatueUnlock(enumParam250):
                                    var33 = enumParam250;
                            }
                            ii2._itemData = dataItem4.byId.get(var33);
                        }
                        var32 = ii2._itemData.tier2;
                        var33 = id3;
                        var38 = var32 == id3;
                    } else {
                        var38 = true;
                    }
                } else {
                    var38 = false;
                }
                if (!var38 && (pr.Game.ME == null || !this.ii.isAffectedByTier(pr.Game.ME.hero, var25.id))) {
                    continue;
                }
                this.activeTiers.push(var25);
            }
            this.updateAmmo();
        }
        this.availableTiers = ([] : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
        this.activeTiers = ([] : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
        this.ammoBarMode = false;
        this.ammoIcons = ([] : Array<h2d.Bitmap>);
        this.tmpPoint = new h2d.col.Point();
        if (ctrlBg) {
            this.mainBg = UIBox.drawBoxHud(0.0, 0.0, 0, 0, null);
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "skillSlotFull", 0, null);
        var zzParent0: h2d.Object<Dynamic> = null;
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
        var zzParent1: h2d.Object<Dynamic> = null;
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
        this.buffFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.buffFlow.set_verticalAlign(h2d.FlowAlign.Bottom);
        this.onResize();
    }

    public function setCustomIcon(tile: h2d.Tile): Void {
        if (this.btn != null) {
            var btn2: ControlIcon = this.btn;
            if (btn2 != null && btn2.parent != null) {
                btn2.parent.removeChild(btn2);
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
        customIcon3.posChanged = true;
        customIcon3.scaleX = pixelScale;
        customIcon3.posChanged = true;
        customIcon3.scaleY = pixelScale;
        super.addChildAt(this.customIcon, Skill.DP_BTN);
        this.onResize();
    }

    public function setButton(act: Null<Int>): Void {
        if (this.btn != null) {
            var btn2: ControlIcon = this.btn;
            if (btn2 != null && btn2.parent != null) {
                btn2.parent.removeChild(btn2);
            }
        }
        if (this.customIcon != null) {
            var customIcon2: h2d.Bitmap = this.customIcon;
            if (customIcon2 != null && customIcon2.parent != null) {
                customIcon2.parent.removeChild(customIcon2);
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
                for (e_it in this.ammoIcons) {
                    e = e_it;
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
            var var79: Null<Float> = 0.2;
            if (var79 == null) {
                var79 = 1.0;
            }
            var var87: Int = Std.int(cast(var79, Float) * 255.0) << 24 | 16711680;
            color2.x = (var87 >> 16 & 255) / 255.0;
            color2.y = (var87 >> 8 & 255) / 255.0;
            color2.z = (var87 & 255) / 255.0;
            color2.w = (var87 >>> 24) / 255.0;
            var var115: h2d.Bitmap = this.ammoIcons[0];
            var115.posChanged = true;
            var115.scaleY = -1.0;
            var color3: h3d.Vector = this.ammoIcons[1].color;
            var var134: Int = Std.int(255.0) << 24 | (r == 1.0 ? 8635452 : (r >= 0.5 ? 16762368 : 13386334));
            color3.x = (var134 >> 16 & 255) / 255.0;
            color3.y = (var134 >> 8 & 255) / 255.0;
            color3.z = (var134 & 255) / 255.0;
            color3.w = (var134 >>> 24) / 255.0;
            var var162: h2d.Bitmap = this.ammoIcons[1];
            var162.posChanged = true;
            var162.scaleY = -r;
        } else {
            this.ammoBarMode = false;
            var j: Int;
            if (this.ammoIcons.length != this.getMaxAmmo()) {
                var e: h2d.Bitmap;
                for (e_it in this.ammoIcons) {
                    e = e_it;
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
            for (e1 in this.ammoIcons) {
                var curAmmoIsUnavailable: Bool;
                curAmmoIsUnavailable = ammo < this.ammoIcons.length - j;
                e1.alpha = (curAmmoIsUnavailable ? 0.2 : 1.0);
                color = 8635452;
                if (r < 1.0) {
                    if (r >= 0.5) {
                        color = 16762368;
                    } else {
                        color = 13386334;
                    }
                }
                var e1Color: h3d.Vector;
                e1Color = e1.color;
                var var241: Int;
                var241 = Std.int(255.0) << 24 | color;
                e1Color.x = (var241 >> 16 & 255) / 255.0;
                e1Color.y = (var241 >> 8 & 255) / 255.0;
                e1Color.z = (var241 & 255) / 255.0;
                e1Color.w = (var241 >>> 24) / 255.0;
                if (this.allowPartialAmmo && curAmmoIsUnavailable) {
                    var leftOver: Float;
                    leftOver = ammo - (this.ammoIcons.length - (j + 1));
                    if (leftOver > 0.0 && leftOver < 1.0) {
                        this.partialAmmoIcon.alpha = 1.0;
                        var partialAmmoIcon3: h2d.Bitmap;
                        partialAmmoIcon3 = this.partialAmmoIcon;
                        partialAmmoIcon3.posChanged = true;
                        partialAmmoIcon3.x = e1.x;
                        var partialAmmoIcon4: h2d.Bitmap;
                        partialAmmoIcon4 = this.partialAmmoIcon;
                        partialAmmoIcon4.posChanged = true;
                        partialAmmoIcon4.y = e1.y + e1.scaleY;
                        var partialAmmoIcon5: h2d.Bitmap;
                        partialAmmoIcon5 = this.partialAmmoIcon;
                        partialAmmoIcon5.posChanged = true;
                        partialAmmoIcon5.scaleY = e1.scaleY * leftOver * -1.0;
                        var partialAmmoIcon6: h2d.Bitmap;
                        partialAmmoIcon6 = this.partialAmmoIcon;
                        partialAmmoIcon6.posChanged = true;
                        partialAmmoIcon6.scaleX = e1.scaleX;
                        var partialAmmoIconColor: h3d.Vector;
                        partialAmmoIconColor = this.partialAmmoIcon.color;
                        var var296: Int;
                        var296 = Std.int(255.0) << 24 | color;
                        partialAmmoIconColor.x = (var296 >> 16 & 255) / 255.0;
                        partialAmmoIconColor.y = (var296 >> 8 & 255) / 255.0;
                        partialAmmoIconColor.z = (var296 & 255) / 255.0;
                        partialAmmoIconColor.w = (var296 >>> 24) / 255.0;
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
            var zzParent2: h2d.Object<Dynamic> = null;
            if (zzParent2 != null) {
                zzParent2.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            var zzSmooth2: Null<Bool> = null;
            if (zzSmooth2 != null) {
                hSprite.smooth = zzSmooth2;
            }
            this.maxAmmoBox = hSprite;
            this.maxAmmoBox.alpha = 0.85;
            var maxAmmoBoxColor: h3d.Vector = this.maxAmmoBox.color;
            var var20: Null<Float> = 1.0;
            if (var20 == null) {
                var20 = 1.0;
            }
            var var44: Int = Std.int(cast(var20, Float) * 255.0) << 24 | 0;
            maxAmmoBoxColor.x = (var44 >> 16 & 255) / 255.0;
            maxAmmoBoxColor.y = (var44 >> 8 & 255) / 255.0;
            maxAmmoBoxColor.z = (var44 & 255) / 255.0;
            maxAmmoBoxColor.w = (var44 >>> 24) / 255.0;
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

    public function compareActiveTier(tActiveTiers: Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>): Bool {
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
        var var25: String;
        var var78: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var101: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var29: Bool;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var39: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var147: LibGroup;
        var var42: FrameData;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var218: LibGroup;
        var lib5: SpriteLib;
        var var222: LibGroup;
        var var225: FrameData;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName5: String;
        var var345: LibGroup;
        var lib7: SpriteLib;
        var groupName6: String;
        var var350: LibGroup;
        var var353: FrameData;
        var pivot5: SpritePivot;
        var lib8: SpriteLib;
        var groupName7: String;
        var var430: LibGroup;
        var lib9: SpriteLib;
        var var434: LibGroup;
        var var437: FrameData;
        var pivot6: SpritePivot;
        var lib10: SpriteLib;
        var groupName8: String;
        var var559: LibGroup;
        var lib11: SpriteLib;
        var groupName9: String;
        var var564: LibGroup;
        var var567: FrameData;
        var pivot7: SpritePivot;
        var lib12: SpriteLib;
        var groupName10: String;
        var var686: LibGroup;
        var lib13: SpriteLib;
        var groupName11: String;
        var var691: LibGroup;
        var var694: FrameData;
        var pivot8: SpritePivot;
        var lib14: SpriteLib;
        var groupName12: String;
        var var784: LibGroup;
        var lib15: SpriteLib;
        var groupName13: String;
        var var789: LibGroup;
        var var792: FrameData;
        var newActiveTiers: Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }> = ([] : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
        var rtIterator8916Rows = (cast (cast (Data.tier.all)) : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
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
                            var25 = enumParam910;
                        case Active(enumParam911):
                            var25 = enumParam911;
                        case Talisman(enumParam912):
                            var25 = enumParam912;
                        case BagItem(enumParam913):
                            var25 = enumParam913;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam914):
                            var25 = enumParam914;
                        case PreciousLoot(enumParam915):
                            var25 = enumParam915;
                        case Meta(enumParam916):
                            var25 = enumParam916;
                        case Perk(enumParam917):
                            var25 = enumParam917;
                        case Skin(enumParam918):
                            var25 = enumParam918;
                        case Head(enumParam919):
                            var25 = enumParam919;
                        case Aspect(enumParam920):
                            var25 = enumParam920;
                        case BossRushStatueUnlock(enumParam921):
                            var25 = enumParam921;
                    }
                    ii2._itemData = dataItem.byId.get(var25);
                }
                var25 = tId;
                if (ii2._itemData.tier1 != tId) {
                    if (ii2._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        switch (ii2.kind) {
                            case Weapon(enumParam922):
                                var25 = enumParam922;
                            case Active(enumParam923):
                                var25 = enumParam923;
                            case Talisman(enumParam924):
                                var25 = enumParam924;
                            case BagItem(enumParam925):
                                var25 = enumParam925;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam926):
                                var25 = enumParam926;
                            case PreciousLoot(enumParam927):
                                var25 = enumParam927;
                            case Meta(enumParam928):
                                var25 = enumParam928;
                            case Perk(enumParam929):
                                var25 = enumParam929;
                            case Skin(enumParam930):
                                var25 = enumParam930;
                            case Head(enumParam931):
                                var25 = enumParam931;
                            case Aspect(enumParam932):
                                var25 = enumParam932;
                            case BossRushStatueUnlock(enumParam933):
                                var25 = enumParam933;
                        }
                        ii2._itemData = dataItem2.byId.get(var25);
                    }
                    var25 = tId;
                    var29 = ii2._itemData.tier2 == tId;
                } else {
                    var29 = true;
                }
            } else {
                var29 = false;
            }
            if (var29 || pr.Game.ME != null && this.ii.isAffectedByTier(pr.Game.ME.hero, t.id)) {
                newActiveTiers.push(t);
            }
        }
        this.iconFg.set_visible(false);
        if (i.hasAffix("Legendary")) {
            this.iconFg.set_visible(this.mainBg != null);
                        this.iconFg.set(null, "skillSlotLegendary");
            var iconBg2: HSprite = this.iconBg;
                        var var211: String;
            iconBg2.set(null, "skillSlotFull");
            if (i._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                switch (i.kind) {
                    case Weapon(enumParam934):
                        var211 = enumParam934;
                    case Active(enumParam935):
                        var211 = enumParam935;
                    case Talisman(enumParam936):
                        var211 = enumParam936;
                    case BagItem(enumParam937):
                        var211 = enumParam937;
                    case __D_Passive:
                        var211 = null;
                    case Consumable(enumParam938):
                        var211 = enumParam938;
                    case PreciousLoot(enumParam939):
                        var211 = enumParam939;
                    case Meta(enumParam940):
                        var211 = enumParam940;
                    case Perk(enumParam941):
                        var211 = enumParam941;
                    case Skin(enumParam942):
                        var211 = enumParam942;
                    case Head(enumParam943):
                        var211 = enumParam943;
                    case Aspect(enumParam944):
                        var211 = enumParam944;
                    case BossRushStatueUnlock(enumParam945):
                        var211 = enumParam945;
                }
                i._itemData = dataItem3.byId.get(var211);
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
                                var var423: String;
                iconBg3.set(null, "skillSlotFull");
                if (i._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    switch (i.kind) {
                        case Weapon(enumParam946):
                            var423 = enumParam946;
                        case Active(enumParam947):
                            var423 = enumParam947;
                        case Talisman(enumParam948):
                            var423 = enumParam948;
                        case BagItem(enumParam949):
                            var423 = enumParam949;
                        case __D_Passive:
                            var423 = null;
                        case Consumable(enumParam950):
                            var423 = enumParam950;
                        case PreciousLoot(enumParam951):
                            var423 = enumParam951;
                        case Meta(enumParam952):
                            var423 = enumParam952;
                        case Perk(enumParam953):
                            var423 = enumParam953;
                        case Skin(enumParam954):
                            var423 = enumParam954;
                        case Head(enumParam955):
                            var423 = enumParam955;
                        case Aspect(enumParam956):
                            var423 = enumParam956;
                        case BossRushStatueUnlock(enumParam957):
                            var423 = enumParam957;
                    }
                    i._itemData = dataItem4.byId.get(var423);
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
            this.iconBgShader.power__ = 3.0;
        } else {
            this.iconBgShader.power__ = 1.0;
        }
        var iconBgShaderColorR__: h3d.Vector = this.iconBgShader.colorR__;
        var var20: Int = cast(c1, Int);
        iconBgShaderColorR__.x = (var20 >> 16 & 255) / 255.0;
        iconBgShaderColorR__.y = (var20 >> 8 & 255) / 255.0;
        iconBgShaderColorR__.z = (var20 & 255) / 255.0;
        iconBgShaderColorR__.w = (var20 >>> 24) / 255.0;
        var iconBgShaderColorG__: h3d.Vector = this.iconBgShader.colorG__;
        var var44: Int = cast(c2, Int);
        iconBgShaderColorG__.x = (var44 >> 16 & 255) / 255.0;
        iconBgShaderColorG__.y = (var44 >> 8 & 255) / 255.0;
        iconBgShaderColorG__.z = (var44 & 255) / 255.0;
        iconBgShaderColorG__.w = (var44 >>> 24) / 255.0;
    }

    public function setTierIcon(item: tool.InventItem): Void {
        this.removeTierIcon();
        if (item.hasAffix("Colorless")) {
            var tiers: Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }> = cast (cast (Data.tier.all));
            var ti: Int = 0;
            while (ti < tiers.length) {
                var t: { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; } = tiers[ti++];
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
        var var88: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var111: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var136: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var158: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var40: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var236: LibGroup;
        var var43: FrameData;
        var var352: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var375: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var405: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var427: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var503: LibGroup;
        var lib5: SpriteLib;
        var var507: LibGroup;
        var var510: FrameData;
        var var598: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var620: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var648: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var670: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var773: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var796: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var826: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var848: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (i == null) {
            if (this.poweredFeedback) {
                this.stopPoweredFeedback();
            }
            this.ii = null;
            this.availableTiers = ([] : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
            this.activeTiers = ([] : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
            if (this.ii != null) {
                var rpTiers = (cast (cast (Data.tier.all)) : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
                var rpIdx = 0;
                while (rpIdx < rpTiers.length) {
                    var var15 = rpTiers[rpIdx++];
                    var ii3: tool.InventItem = this.ii;
                    var id2: String = var15.id;
                var rpHasTier:Bool;
                    if (ii3._itemData == null) {
                        var rpKey:String;
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind2: tool.InventItemKind = ii3.kind;
                        switch (kind2) {
                            case Weapon(var73):
                                rpKey = var73;
                            case Active(var74):
                                rpKey = var74;
                            case Talisman(var75):
                                rpKey = var75;
                            case BagItem(var76):
                                rpKey = var76;
                            case __D_Passive:
                                rpKey = null;
                            case Consumable(var78):
                                rpKey = var78;
                            case PreciousLoot(var79):
                                rpKey = var79;
                            case Meta(var80):
                                rpKey = var80;
                            case Perk(var81):
                                rpKey = var81;
                            case Skin(var82):
                                rpKey = var82;
                            case Head(var83):
                                rpKey = var83;
                            case Aspect(var84):
                                rpKey = var84;
                            case BossRushStatueUnlock(var85):
                                rpKey = var85;
                        }
                        var byId2: haxe.ds.StringMap<Dynamic> = dataItem.byId;
                        ii3._itemData = byId2.get(rpKey);
                    }
                    if (ii3._itemData.tier1 != id2) {
                        if (ii3._itemData == null) {
                            var rpKey:String;
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind4: tool.InventItemKind = ii3.kind;
                            switch (kind4) {
                                case Weapon(var95):
                                    rpKey = var95;
                                case Active(var96):
                                    rpKey = var96;
                                case Talisman(var97):
                                    rpKey = var97;
                                case BagItem(var98):
                                    rpKey = var98;
                                case __D_Passive:
                                    rpKey = null;
                                case Consumable(var100):
                                    rpKey = var100;
                                case PreciousLoot(var101):
                                    rpKey = var101;
                                case Meta(var102):
                                    rpKey = var102;
                                case Perk(var103):
                                    rpKey = var103;
                                case Skin(var104):
                                    rpKey = var104;
                                case Head(var105):
                                    rpKey = var105;
                                case Aspect(var106):
                                    rpKey = var106;
                                case BossRushStatueUnlock(var107):
                                    rpKey = var107;
                            }
                            var byId3: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                            ii3._itemData = byId3.get(rpKey);
                        }
                        rpHasTier = ii3._itemData.tier2 == id2;
                    } else {
                        rpHasTier = true;
                    }
                    if (rpHasTier) {
                        this.availableTiers.push(var15);
                    }
                    var var30: Bool;
                    if (pr.Game.ME == null) {
                        var ii2: tool.InventItem = this.ii;
                        var id3: String = var15.id;
                        if (ii2._itemData == null) {
                            var rpKey:String;
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind5: tool.InventItemKind = ii2.kind;
                            switch (kind5) {
                                case Weapon(enumParam865):
                                    rpKey = enumParam865;
                                case Active(enumParam866):
                                    rpKey = enumParam866;
                                case Talisman(enumParam867):
                                    rpKey = enumParam867;
                                case BagItem(enumParam868):
                                    rpKey = enumParam868;
                                case __D_Passive:
                                    rpKey = null;
                                case Consumable(enumParam869):
                                    rpKey = enumParam869;
                                case PreciousLoot(enumParam870):
                                    rpKey = enumParam870;
                                case Meta(enumParam871):
                                    rpKey = enumParam871;
                                case Perk(enumParam872):
                                    rpKey = enumParam872;
                                case Skin(enumParam873):
                                    rpKey = enumParam873;
                                case Head(enumParam874):
                                    rpKey = enumParam874;
                                case Aspect(enumParam875):
                                    rpKey = enumParam875;
                                case BossRushStatueUnlock(enumParam876):
                                    rpKey = enumParam876;
                            }
                            var byId4: haxe.ds.StringMap<Dynamic> = dataItem3.byId;
                            ii2._itemData = byId4.get(rpKey);
                        }
                        if (ii2._itemData.tier1 != id3) {
                            if (ii2._itemData == null) {
                                var rpKey:String;
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind6: tool.InventItemKind = ii2.kind;
                                switch (kind6) {
                                    case Weapon(enumParam877):
                                        rpKey = enumParam877;
                                    case Active(enumParam878):
                                        rpKey = enumParam878;
                                    case Talisman(enumParam879):
                                        rpKey = enumParam879;
                                    case BagItem(enumParam880):
                                        rpKey = enumParam880;
                                    case __D_Passive:
                                        rpKey = null;
                                    case Consumable(enumParam881):
                                        rpKey = enumParam881;
                                    case PreciousLoot(enumParam882):
                                        rpKey = enumParam882;
                                    case Meta(enumParam883):
                                        rpKey = enumParam883;
                                    case Perk(enumParam884):
                                        rpKey = enumParam884;
                                    case Skin(enumParam885):
                                        rpKey = enumParam885;
                                    case Head(enumParam886):
                                        rpKey = enumParam886;
                                    case Aspect(enumParam887):
                                        rpKey = enumParam887;
                                    case BossRushStatueUnlock(enumParam888):
                                        rpKey = enumParam888;
                                }
                                var byId5: haxe.ds.StringMap<Dynamic> = dataItem4.byId;
                                ii2._itemData = byId5.get(rpKey);
                            }
                            var30 = ii2._itemData.tier2 == id3;
                        } else {
                            var30 = true;
                        }
                    } else {
                        var30 = false;
                    }
                    if (var30 || (pr.Game.ME != null && this.ii.isAffectedByTier(pr.Game.ME.hero, var15.id))) {
                        this.activeTiers.push(var15);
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
            for (var192 in this.ammoIcons) {
                if (var192 != null && var192.parent != null) {
                    var192.parent.removeChild(var192);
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
        var var26:Bool;
        if (this.ii != null && this.icon != null) {
                var var22:String; var var23:String;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(var280):
                    var22 = var280;
                case Active(var281):
                    var22 = var281;
                case Talisman(var282):
                    var22 = var282;
                case BagItem(var283):
                    var22 = var283;
                case __D_Passive:
                    var22 = null;
                case Consumable(var285):
                    var22 = var285;
                case PreciousLoot(var286):
                    var22 = var286;
                case Meta(var287):
                    var22 = var287;
                case Perk(var288):
                    var22 = var288;
                case Skin(var289):
                    var22 = var289;
                case Head(var290):
                    var22 = var290;
                case Aspect(var291):
                    var22 = var291;
                case BossRushStatueUnlock(var292):
                    var22 = var292;
            }
                var var23:String;
            var iiKind: tool.InventItemKind = this.ii.kind;
            switch (iiKind) {
                case Weapon(enumParam889):
                    var23 = enumParam889;
                case Active(enumParam890):
                    var23 = enumParam890;
                case Talisman(enumParam891):
                    var23 = enumParam891;
                case BagItem(enumParam892):
                    var23 = enumParam892;
                case __D_Passive:
                    var23 = null;
                case Consumable(enumParam893):
                    var23 = enumParam893;
                case PreciousLoot(enumParam894):
                    var23 = enumParam894;
                case Meta(enumParam895):
                    var23 = enumParam895;
                case Perk(enumParam896):
                    var23 = enumParam896;
                case Skin(enumParam897):
                    var23 = enumParam897;
                case Head(enumParam898):
                    var23 = enumParam898;
                case Aspect(enumParam899):
                    var23 = enumParam899;
                case BossRushStatueUnlock(enumParam900):
                    var23 = enumParam900;
            }
            var26 = var22 != var23;
        } else {
            var26 = true;
        }
        if (var26) {
            if (this.poweredFeedback) {
                this.stopPoweredFeedback();
            }
            this.ii = null;
            this.availableTiers = ([] : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
            this.activeTiers = ([] : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
            if (this.ii != null) {
                var rpTiers = (cast (cast (Data.tier.all)) : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
                var rpIdx = 0;
                while (rpIdx < rpTiers.length) {
                    var var326 = rpTiers[rpIdx++];
                    var ii4: tool.InventItem = this.ii;
                    var id4: String = var326.id;
                    if (ii4._itemData == null) {
                        var rpKey:String;
                        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind7: tool.InventItemKind = ii4.kind;
                        switch (kind7) {
                            case Weapon(var336):
                                rpKey = var336;
                            case Active(var337):
                                rpKey = var337;
                            case Talisman(var338):
                                rpKey = var338;
                            case BagItem(var339):
                                rpKey = var339;
                            case __D_Passive:
                                rpKey = null;
                            case Consumable(var341):
                                rpKey = var341;
                            case PreciousLoot(var342):
                                rpKey = var342;
                            case Meta(var343):
                                rpKey = var343;
                            case Perk(var344):
                                rpKey = var344;
                            case Skin(var345):
                                rpKey = var345;
                            case Head(var346):
                                rpKey = var346;
                            case Aspect(var347):
                                rpKey = var347;
                            case BossRushStatueUnlock(var348):
                                rpKey = var348;
                        }
                        var byId6: haxe.ds.StringMap<Dynamic> = dataItem5.byId;
                        ii4._itemData = byId6.get(rpKey);
                    }
                    var var377: Bool;
                    if (ii4._itemData.tier1 != id4) {
                        if (ii4._itemData == null) {
                            var rpKey:String;
                            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind8: tool.InventItemKind = ii4.kind;
                            switch (kind8) {
                                case Weapon(var359):
                                    rpKey = var359;
                                case Active(var360):
                                    rpKey = var360;
                                case Talisman(var361):
                                    rpKey = var361;
                                case BagItem(var362):
                                    rpKey = var362;
                                case __D_Passive:
                                    rpKey = null;
                                case Consumable(var364):
                                    rpKey = var364;
                                case PreciousLoot(var365):
                                    rpKey = var365;
                                case Meta(var366):
                                    rpKey = var366;
                                case Perk(var367):
                                    rpKey = var367;
                                case Skin(var368):
                                    rpKey = var368;
                                case Head(var369):
                                    rpKey = var369;
                                case Aspect(var370):
                                    rpKey = var370;
                                case BossRushStatueUnlock(var371):
                                    rpKey = var371;
                            }
                            var byId7: haxe.ds.StringMap<Dynamic> = dataItem6.byId;
                            ii4._itemData = byId7.get(rpKey);
                        }
                        var377 = ii4._itemData.tier2 == id4;
                    } else {
                        var377 = true;
                    }
                    if (var377) {
                        this.availableTiers.push(var326);
                    }
                    var var53: Bool;
                    if (pr.Game.ME == null) {
                        var ii5: tool.InventItem = this.ii;
                        var id5: String = var326.id;
                        if (ii5._itemData == null) {
                            var rpKey:String;
                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind9: tool.InventItemKind = ii5.kind;
                            switch (kind9) {
                                case Weapon(enumParam901):
                                    rpKey = enumParam901;
                                case Active(enumParam902):
                                    rpKey = enumParam902;
                                case Talisman(enumParam903):
                                    rpKey = enumParam903;
                                case BagItem(enumParam904):
                                    rpKey = enumParam904;
                                case __D_Passive:
                                    rpKey = null;
                                case Consumable(enumParam905):
                                    rpKey = enumParam905;
                                case PreciousLoot(enumParam906):
                                    rpKey = enumParam906;
                                case Meta(enumParam907):
                                    rpKey = enumParam907;
                                case Perk(enumParam908):
                                    rpKey = enumParam908;
                                case Skin(enumParam909):
                                    rpKey = enumParam909;
                                case Head(enumParam910):
                                    rpKey = enumParam910;
                                case Aspect(enumParam911):
                                    rpKey = enumParam911;
                                case BossRushStatueUnlock(enumParam912):
                                    rpKey = enumParam912;
                            }
                            var byId8: haxe.ds.StringMap<Dynamic> = dataItem7.byId;
                            ii5._itemData = byId8.get(rpKey);
                        }
                        if (ii5._itemData.tier1 != id5) {
                            if (ii5._itemData == null) {
                                var rpKey:String;
                                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind10: tool.InventItemKind = ii5.kind;
                                switch (kind10) {
                                    case Weapon(enumParam913):
                                        rpKey = enumParam913;
                                    case Active(enumParam914):
                                        rpKey = enumParam914;
                                    case Talisman(enumParam915):
                                        rpKey = enumParam915;
                                    case BagItem(enumParam916):
                                        rpKey = enumParam916;
                                    case __D_Passive:
                                        rpKey = null;
                                    case Consumable(enumParam917):
                                        rpKey = enumParam917;
                                    case PreciousLoot(enumParam918):
                                        rpKey = enumParam918;
                                    case Meta(enumParam919):
                                        rpKey = enumParam919;
                                    case Perk(enumParam920):
                                        rpKey = enumParam920;
                                    case Skin(enumParam921):
                                        rpKey = enumParam921;
                                    case Head(enumParam922):
                                        rpKey = enumParam922;
                                    case Aspect(enumParam923):
                                        rpKey = enumParam923;
                                    case BossRushStatueUnlock(enumParam924):
                                        rpKey = enumParam924;
                                }
                                var byId9: haxe.ds.StringMap<Dynamic> = dataItem8.byId;
                                ii5._itemData = byId9.get(rpKey);
                            }
                            var53 = ii5._itemData.tier2 == id5;
                        } else {
                            var53 = true;
                        }
                    } else {
                        var53 = false;
                    }
                    if (var53 || (pr.Game.ME != null && this.ii.isAffectedByTier(pr.Game.ME.hero, var326.id))) {
                        this.activeTiers.push(var326);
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
            for (var463 in this.ammoIcons) {
                if (var463 != null && var463.parent != null) {
                    var463.parent.removeChild(var463);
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
            this.availableTiers = ([] : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
            this.activeTiers = ([] : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
            if (this.ii != null) {
                var rpTiers = (cast (cast (Data.tier.all)) : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
                var rpIdx = 0;
                while (rpIdx < rpTiers.length) {
                    var var572 = rpTiers[rpIdx++];
                    var ii6: tool.InventItem = this.ii;
                    var id6: String = var572.id;
                    if (ii6._itemData == null) {
                        var rpKey:String;
                        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind11: tool.InventItemKind = ii6.kind;
                        switch (kind11) {
                            case Weapon(var582):
                                rpKey = var582;
                            case Active(var583):
                                rpKey = var583;
                            case Talisman(var584):
                                rpKey = var584;
                            case BagItem(var585):
                                rpKey = var585;
                            case __D_Passive:
                                rpKey = null;
                            case Consumable(var587):
                                rpKey = var587;
                            case PreciousLoot(var588):
                                rpKey = var588;
                            case Meta(var589):
                                rpKey = var589;
                            case Perk(var590):
                                rpKey = var590;
                            case Skin(var591):
                                rpKey = var591;
                            case Head(var592):
                                rpKey = var592;
                            case Aspect(var593):
                                rpKey = var593;
                            case BossRushStatueUnlock(var594):
                                rpKey = var594;
                        }
                        var byId10: haxe.ds.StringMap<Dynamic> = dataItem9.byId;
                        ii6._itemData = byId10.get(rpKey);
                    }
                    var var621: Bool;
                    if (ii6._itemData.tier1 != id6) {
                        if (ii6._itemData == null) {
                            var rpKey:String;
                            var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind12: tool.InventItemKind = ii6.kind;
                            switch (kind12) {
                                case Weapon(var604):
                                    rpKey = var604;
                                case Active(var605):
                                    rpKey = var605;
                                case Talisman(var606):
                                    rpKey = var606;
                                case BagItem(var607):
                                    rpKey = var607;
                                case __D_Passive:
                                    rpKey = null;
                                case Consumable(var609):
                                    rpKey = var609;
                                case PreciousLoot(var610):
                                    rpKey = var610;
                                case Meta(var611):
                                    rpKey = var611;
                                case Perk(var612):
                                    rpKey = var612;
                                case Skin(var613):
                                    rpKey = var613;
                                case Head(var614):
                                    rpKey = var614;
                                case Aspect(var615):
                                    rpKey = var615;
                                case BossRushStatueUnlock(var616):
                                    rpKey = var616;
                            }
                            var byId11: haxe.ds.StringMap<Dynamic> = dataItem10.byId;
                            ii6._itemData = byId11.get(rpKey);
                        }
                        var621 = ii6._itemData.tier2 == id6;
                    } else {
                        var621 = true;
                    }
                    if (var621) {
                        this.availableTiers.push(var572);
                    }
                    var var671: Bool;
                    if (pr.Game.ME == null) {
                        var ii7: tool.InventItem = this.ii;
                        var rpTierId = var572.id;
                        if (ii7._itemData == null) {
                            var rpKey:String;
                            var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind13: tool.InventItemKind = ii7.kind;
                            switch (kind13) {
                                case Weapon(enumParam925):
                                    rpKey = enumParam925;
                                case Active(enumParam926):
                                    rpKey = enumParam926;
                                case Talisman(enumParam927):
                                    rpKey = enumParam927;
                                case BagItem(enumParam928):
                                    rpKey = enumParam928;
                                case __D_Passive:
                                    rpKey = null;
                                case Consumable(enumParam929):
                                    rpKey = enumParam929;
                                case PreciousLoot(enumParam930):
                                    rpKey = enumParam930;
                                case Meta(enumParam931):
                                    rpKey = enumParam931;
                                case Perk(enumParam932):
                                    rpKey = enumParam932;
                                case Skin(enumParam933):
                                    rpKey = enumParam933;
                                case Head(enumParam934):
                                    rpKey = enumParam934;
                                case Aspect(enumParam935):
                                    rpKey = enumParam935;
                                case BossRushStatueUnlock(enumParam936):
                                    rpKey = enumParam936;
                            }
                            var byId12: haxe.ds.StringMap<Dynamic> = dataItem11.byId;
                            ii7._itemData = byId12.get(rpKey);
                        }
                        if (ii7._itemData.tier1 != rpTierId) {
                            if (ii7._itemData == null) {
                                var rpKey:String;
                                var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind14: tool.InventItemKind = ii7.kind;
                                switch (kind14) {
                                    case Weapon(enumParam937):
                                        rpKey = enumParam937;
                                    case Active(enumParam938):
                                        rpKey = enumParam938;
                                    case Talisman(enumParam939):
                                        rpKey = enumParam939;
                                    case BagItem(enumParam940):
                                        rpKey = enumParam940;
                                    case __D_Passive:
                                        rpKey = null;
                                    case Consumable(enumParam941):
                                        rpKey = enumParam941;
                                    case PreciousLoot(enumParam942):
                                        rpKey = enumParam942;
                                    case Meta(enumParam943):
                                        rpKey = enumParam943;
                                    case Perk(enumParam944):
                                        rpKey = enumParam944;
                                    case Skin(enumParam945):
                                        rpKey = enumParam945;
                                    case Head(enumParam946):
                                        rpKey = enumParam946;
                                    case Aspect(enumParam947):
                                        rpKey = enumParam947;
                                    case BossRushStatueUnlock(enumParam948):
                                        rpKey = enumParam948;
                                }
                                var byId13: haxe.ds.StringMap<Dynamic> = dataItem12.byId;
                                ii7._itemData = byId13.get(rpKey);
                            }
                            var671 = ii7._itemData.tier2 == rpTierId;
                        } else {
                            var671 = true;
                        }
                    } else {
                        var671 = false;
                    }
                    if (var671 || (pr.Game.ME != null && this.ii.isAffectedByTier(pr.Game.ME.hero, var572.id))) {
                        this.activeTiers.push(var572);
                    }
                }
                this.updateAmmo();
            }
            this.setBgColors(i);
            if (i == null) {
                this.setIcon(null);
            } else {
                var var497: String;
                var iKind2: tool.InventItemKind = i.kind;
                switch (iKind2) {
                    case Weapon(enumParam949):
                        var497 = enumParam949;
                    case Active(enumParam950):
                        var497 = enumParam950;
                    case Talisman(enumParam951):
                        var497 = enumParam951;
                    case BagItem(enumParam952):
                        var497 = enumParam952;
                    case __D_Passive:
                        var497 = null;
                    case Consumable(enumParam953):
                        var497 = enumParam953;
                    case PreciousLoot(enumParam954):
                        var497 = enumParam954;
                    case Meta(enumParam955):
                        var497 = enumParam955;
                    case Perk(enumParam956):
                        var497 = enumParam956;
                    case Skin(enumParam957):
                        var497 = enumParam957;
                    case Head(enumParam958):
                        var497 = enumParam958;
                    case Aspect(enumParam959):
                        var497 = enumParam959;
                    case BossRushStatueUnlock(enumParam960):
                        var497 = enumParam960;
                }
                this.setItemIcon(var497);
            }
            this.setUpgradeLevel(i.getUpgradeLevel());
            if (this.showTierIcon && Main.ME.options.tierIcons) {
                this.setTierIcon(i);
            } else {
                this.removeTierIcon();
            }
        } else {
                var var22:String; var var23:String;
            var iKind3: tool.InventItemKind = i.kind;
            switch (iKind3) {
                case Weapon(var700):
                    var22 = var700;
                case Active(var701):
                    var22 = var701;
                case Talisman(var702):
                    var22 = var702;
                case BagItem(var703):
                    var22 = var703;
                case __D_Passive:
                    var22 = null;
                case Consumable(var705):
                    var22 = var705;
                case PreciousLoot(var706):
                    var22 = var706;
                case Meta(var707):
                    var22 = var707;
                case Perk(var708):
                    var22 = var708;
                case Skin(var709):
                    var22 = var709;
                case Head(var710):
                    var22 = var710;
                case Aspect(var711):
                    var22 = var711;
                case BossRushStatueUnlock(var712):
                    var22 = var712;
            }
                var var23:String;
            var iiKind2: tool.InventItemKind = this.ii.kind;
            switch (iiKind2) {
                case Weapon(enumParam961):
                    var23 = enumParam961;
                case Active(enumParam962):
                    var23 = enumParam962;
                case Talisman(enumParam963):
                    var23 = enumParam963;
                case BagItem(enumParam964):
                    var23 = enumParam964;
                case __D_Passive:
                    var23 = null;
                case Consumable(enumParam965):
                    var23 = enumParam965;
                case PreciousLoot(enumParam966):
                    var23 = enumParam966;
                case Meta(enumParam967):
                    var23 = enumParam967;
                case Perk(enumParam968):
                    var23 = enumParam968;
                case Skin(enumParam969):
                    var23 = enumParam969;
                case Head(enumParam970):
                    var23 = enumParam970;
                case Aspect(enumParam971):
                    var23 = enumParam971;
                case BossRushStatueUnlock(enumParam972):
                    var23 = enumParam972;
            }
            if (var22 == var23) {
                this.setBgColors(i, false);
                this.setUpgradeLevel(i.getUpgradeLevel());
                this.ii = i;
                this.availableTiers = ([] : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
                this.activeTiers = ([] : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
                if (this.ii != null) {
                    var rpTiers = (cast (cast (Data.tier.all)) : Array<{ var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }>);
                    var rpIdx = 0;
                    while (rpIdx < rpTiers.length) {
                        var var748 = rpTiers[rpIdx++];
                        var ii8: tool.InventItem = this.ii;
                        var id7: String = var748.id;
                        if (ii8._itemData == null) {
                        var rpKey:String;
                            var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind3: tool.InventItemKind = ii8.kind;
                            switch (kind3) {
                                case Weapon(var757):
                                    rpKey = var757;
                                case Active(var758):
                                    rpKey = var758;
                                case Talisman(var759):
                                    rpKey = var759;
                                case BagItem(var760):
                                    rpKey = var760;
                                case __D_Passive:
                                    rpKey = null;
                                case Consumable(var762):
                                    rpKey = var762;
                                case PreciousLoot(var763):
                                    rpKey = var763;
                                case Meta(var764):
                                    rpKey = var764;
                                case Perk(var765):
                                    rpKey = var765;
                                case Skin(var766):
                                    rpKey = var766;
                                case Head(var767):
                                    rpKey = var767;
                                case Aspect(var768):
                                    rpKey = var768;
                                case BossRushStatueUnlock(var769):
                                    rpKey = var769;
                            }
                            var byId14: haxe.ds.StringMap<Dynamic> = dataItem13.byId;
                            ii8._itemData = byId14.get(rpKey);
                        }
                        var var798: Bool;
                        if (ii8._itemData.tier1 != id7) {
                            if (ii8._itemData == null) {
                        var rpKey:String;
                                var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind15: tool.InventItemKind = ii8.kind;
                                switch (kind15) {
                                    case Weapon(var780):
                                        rpKey = var780;
                                    case Active(var781):
                                        rpKey = var781;
                                    case Talisman(var782):
                                        rpKey = var782;
                                    case BagItem(var783):
                                        rpKey = var783;
                                    case __D_Passive:
                                        rpKey = null;
                                    case Consumable(var785):
                                        rpKey = var785;
                                    case PreciousLoot(var786):
                                        rpKey = var786;
                                    case Meta(var787):
                                        rpKey = var787;
                                    case Perk(var788):
                                        rpKey = var788;
                                    case Skin(var789):
                                        rpKey = var789;
                                    case Head(var790):
                                        rpKey = var790;
                                    case Aspect(var791):
                                        rpKey = var791;
                                    case BossRushStatueUnlock(var792):
                                        rpKey = var792;
                                }
                                var byId15: haxe.ds.StringMap<Dynamic> = dataItem14.byId;
                                ii8._itemData = byId15.get(rpKey);
                            }
                            var798 = ii8._itemData.tier2 == id7;
                        } else {
                            var798 = true;
                        }
                        if (var798) {
                            this.availableTiers.push(var748);
                        }
                        var var59: Bool;
                        if (pr.Game.ME == null) {
                            var ii9: tool.InventItem = this.ii;
                            var id8: String = var748.id;
                            if (ii9._itemData == null) {
                        var rpKey:String;
                                var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind16: tool.InventItemKind = ii9.kind;
                                switch (kind16) {
                                    case Weapon(enumParam973):
                                        rpKey = enumParam973;
                                    case Active(enumParam974):
                                        rpKey = enumParam974;
                                    case Talisman(enumParam975):
                                        rpKey = enumParam975;
                                    case BagItem(enumParam976):
                                        rpKey = enumParam976;
                                    case __D_Passive:
                                        rpKey = null;
                                    case Consumable(enumParam977):
                                        rpKey = enumParam977;
                                    case PreciousLoot(enumParam978):
                                        rpKey = enumParam978;
                                    case Meta(enumParam979):
                                        rpKey = enumParam979;
                                    case Perk(enumParam980):
                                        rpKey = enumParam980;
                                    case Skin(enumParam981):
                                        rpKey = enumParam981;
                                    case Head(enumParam982):
                                        rpKey = enumParam982;
                                    case Aspect(enumParam983):
                                        rpKey = enumParam983;
                                    case BossRushStatueUnlock(enumParam984):
                                        rpKey = enumParam984;
                                }
                                var byId16: haxe.ds.StringMap<Dynamic> = dataItem15.byId;
                                ii9._itemData = byId16.get(rpKey);
                            }
                            if (ii9._itemData.tier1 != id8) {
                                if (ii9._itemData == null) {
                        var rpKey:String;
                                    var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind17: tool.InventItemKind = ii9.kind;
                                    switch (kind17) {
                                        case Weapon(enumParam985):
                                            rpKey = enumParam985;
                                        case Active(enumParam986):
                                            rpKey = enumParam986;
                                        case Talisman(enumParam987):
                                            rpKey = enumParam987;
                                        case BagItem(enumParam988):
                                            rpKey = enumParam988;
                                        case __D_Passive:
                                            rpKey = null;
                                        case Consumable(enumParam989):
                                            rpKey = enumParam989;
                                        case PreciousLoot(enumParam990):
                                            rpKey = enumParam990;
                                        case Meta(enumParam991):
                                            rpKey = enumParam991;
                                        case Perk(enumParam992):
                                            rpKey = enumParam992;
                                        case Skin(enumParam993):
                                            rpKey = enumParam993;
                                        case Head(enumParam994):
                                            rpKey = enumParam994;
                                        case Aspect(enumParam995):
                                            rpKey = enumParam995;
                                        case BossRushStatueUnlock(enumParam996):
                                            rpKey = enumParam996;
                                    }
                                    var byId17: haxe.ds.StringMap<Dynamic> = dataItem16.byId;
                                    ii9._itemData = byId17.get(rpKey);
                                }
                                var59 = ii9._itemData.tier2 == id8;
                            } else {
                                var59 = true;
                            }
                        } else {
                            var59 = false;
                        }
                        if (var59 || (pr.Game.ME != null && this.ii.isAffectedByTier(pr.Game.ME.hero, var748.id))) {
                            this.activeTiers.push(var748);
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
            var var28: Null<Int> = 0;
            var var11: Null<Float> = cast 0;
            var var12: Null<Float> = cast 0;
            if (var12 == null) {
                var12 = 0.0;
            }
            if (var11 == null) {
                var11 = 0.0;
            }
            if (var28 == null) {
                var28 = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.ui, "gradientTop", var28);
            var zzParent3: h2d.Object<Dynamic> = null;
            if (zzParent3 != null) {
                zzParent3.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var11, Float);
            pivot2.centerFactorY = cast(var12, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            var zzSmooth3: Null<Bool> = null;
            if (zzSmooth3 != null) {
                hSprite.smooth = zzSmooth3;
            }
            this.gbHL = hSprite;
            super.addChildAt(this.gbHL, Skill.DP_BG);
            var gbHL2: HSprite = this.gbHL;
            gbHL2.posChanged = true;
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
            var upIcon2: h2d.Bitmap = this.upIcon;
            if (upIcon2 != null && upIcon2.parent != null) {
                upIcon2.parent.removeChild(upIcon2);
            }
            this.upIcon = null;
            return;
        }
        if (l > 0 && l < 4) {
            if (this.upIcon == null) {
                var var7: Null<Int>;
                var7 = l - 1;
                var var9: Null<Float>;
                var9 = 0.5;
                var var10: Null<Float>;
                var10 = 0.5;
                if (var10 == null) {
                    var10 = 0.0;
                }
                if (var9 == null) {
                    var9 = 0.0;
                }
                if (var7 == null) {
                    var7 = 0;
                }
                this.upIcon = new h2d.Bitmap(Assets.gameElements.getTile("itemUpgrade", var7, var9, var10, null), null);
                super.addChildAt(this.upIcon, Skill.DP_ICON);
                this.onResize();
            }
            this.upIcon.tile = Assets.gameElements.getTile("itemUpgrade", l - 1, 0.5, 0.5, null);
        }
    }

    public function setIcon(t: h2d.Tile): Void {
        if (this.icon != null) {
            var icon2: h2d.Bitmap = this.icon;
            if (icon2 != null && icon2.parent != null) {
                icon2.parent.removeChild(icon2);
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
            var icon2: h2d.Bitmap = this.icon;
            if (icon2 != null && icon2.parent != null) {
                icon2.parent.removeChild(icon2);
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
            this.cptFlow.set_horizontalAlign(h2d.FlowAlign.Left);
            this.cptFlow.set_verticalAlign(h2d.FlowAlign.Top);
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
                var cptTxt2: Text;
                cptTxt2 = this.cptTxt;
                var text2: String;
                text2 = cptTxt2.text;
                var var22: String = (max == null ? null : Std.string(max));
                cptTxt2.set_text(text2 + "/" + var22);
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
            this.heartsFlow.set_horizontalAlign(h2d.FlowAlign.Left);
            this.heartsFlow.set_verticalAlign(h2d.FlowAlign.Bottom);
            this.heartsFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 2.0));
            this.heartsTxt = Assets.makeText(null, null, true, this.heartsFlow);
            this.heartsIconFlow = new h2d.Flow(this.heartsFlow);
            var zzSmooth4: Null<Bool> = null;
            var heartsIconFlow2: h2d.Object<Dynamic> = this.heartsIconFlow;
            var hSprite: HSprite = new HSprite(Assets.gameElements, "RichterHeart", 0, null);
            if (heartsIconFlow2 != null) {
                heartsIconFlow2.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (zzSmooth4 != null) {
                hSprite.smooth = zzSmooth4;
            }
            this.heartsIcon = hSprite;
            var heartsIconFlow3: h2d.Flow = this.heartsIconFlow;
            var var49: Float = this.get_pixelScale() * 0.4;
            heartsIconFlow3.posChanged = true;
            heartsIconFlow3.scaleX = var49;
            heartsIconFlow3.posChanged = true;
            heartsIconFlow3.scaleY = var49;
            var heartsFlow2: h2d.Flow = this.heartsFlow;
            var var56: Float = this.get_pixelScale() * 0.3;
            heartsFlow2.posChanged = true;
            heartsFlow2.scaleX = var56;
            heartsFlow2.posChanged = true;
            heartsFlow2.scaleY = var56;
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
        var tmpPoint2: h2d.col.Point = this.tmpPoint;
        var iconBgX: Float = this.iconBg.x;
        var var20: Float = Skill.ICONBG_SIZE * 0.5;
        var var54: Float = Std.int(iconBgX + Std.int(this.get_pixelScale() * var20));
        var iconBgY: Float = this.iconBg.y;
        var var58: Float = Skill.ICONBG_SIZE * 0.5;
        var var63: Int = Std.int(iconBgY + Std.int(this.get_pixelScale() * var58));
        tmpPoint2.x = var54;
        tmpPoint2.y = var63;
        var pt: h2d.col.Point = Main.ME.localToGlobal(this, this.tmpPoint.x, this.tmpPoint.y);
        var var71: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
        var pscale: Float = (Std.int(this.get_pixelScale() * var71) + 12) / t.width;
        for (i in 0...nparts) {
            var p: HParticle = HUD.ME.createPart(t, pt.x, pt.y, false);
            var var87: Float = i / (nparts - 1);
            p.set_delayS(var87 * time);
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
        var tmpPoint2: h2d.col.Point = this.tmpPoint;
        var iconBgX: Float = this.iconBg.x;
        var var18: Float = Skill.ICONBG_SIZE * 0.5;
        var var49: Float = Std.int(iconBgX + Std.int(this.get_pixelScale() * var18));
        var iconBgY: Float = this.iconBg.y;
        var var53: Float = Skill.ICONBG_SIZE * 0.5;
        var var58: Int = Std.int(iconBgY + Std.int(this.get_pixelScale() * var53));
        tmpPoint2.x = var49;
        tmpPoint2.y = var58;
        var pt: h2d.col.Point = Main.ME.localToGlobal(this, this.tmpPoint.x, this.tmpPoint.y);
        var var67: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
        var pscale: Float = (Std.int(this.get_pixelScale() * var67) + 12) / t.width;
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
            this.cdTxt.set_textAlign(h2d.Align.Center);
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
        var tmpPoint2: h2d.col.Point = this.tmpPoint;
        var var18: Int = Skill.ICONBG_SIZE;
        var var21: Float = this.get_pixelScale();
        var21 *= var18;
        var var23: Float = Std.int(var21) >> 1;
        var var25: Float = Skill.ICONBG_SIZE;
        var var54: Int = Std.int(this.get_pixelScale() * var25) >> 1;
        tmpPoint2.x = var23;
        tmpPoint2.y = var54;
        var pt: h2d.col.Point = Main.ME.localToGlobal(this, this.tmpPoint.x, this.tmpPoint.y);
        var var61: Float = Skill.ICONBG_SIZE;
        var ps: Float = Std.int(this.get_pixelScale() * var61) / 32.0;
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
            var mainBg2: UIBox = this.mainBg;
            var var7: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var var65: Int = Std.int(this.get_pixelScale() * var7);
            var var67: Int = Skill.ICONBG_SIZE;
            var var11: Int = (this.mainBg == null ? 0 : 12);
            var dim7:Float = (var67 + var11);
            var var71: Float = this.get_pixelScale() * dim7;
            mainBg2.onResize(var65, Std.int(var71));
            var alphaKey = "hud_bgOpacity";
            var v02: Null<Float> = (cast Data.gui.byId.get(alphaKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + alphaKey;
            }
            this.mainBg.alpha = cast(v02, Float);
            var iconBg2: HSprite = this.iconBg;
            var pixelScale2: Float = Std.int(this.get_pixelScale());
            var pixelScale3: Float = Std.int(this.get_pixelScale());
            iconBg2.posChanged = true;
            iconBg2.x = pixelScale2;
            iconBg2.posChanged = true;
            iconBg2.y = pixelScale3;
        }
        var iconBg3: HSprite = this.iconBg;
        var pixelScale4: Float = this.get_pixelScale();
        iconBg3.posChanged = true;
        iconBg3.scaleX = pixelScale4;
        iconBg3.posChanged = true;
        iconBg3.scaleY = pixelScale4;
        var iconFg2: HSprite = this.iconFg;
        var pixelScale5: Float = this.get_pixelScale();
        iconFg2.posChanged = true;
        iconFg2.scaleX = pixelScale5;
        iconFg2.posChanged = true;
        iconFg2.scaleY = pixelScale5;
        if (this.customBg != null) {
            var customBg2: h2d.Bitmap = this.customBg;
            var pixelScale6: Float = Std.int(this.get_pixelScale());
            var pixelScale7: Float = Std.int(this.get_pixelScale());
            customBg2.posChanged = true;
            customBg2.x = pixelScale6;
            customBg2.posChanged = true;
            customBg2.y = pixelScale7;
            var customBg3: h2d.Bitmap = this.customBg;
            var pixelScale8: Float = Main.ME.pixelScale;
            customBg3.posChanged = true;
            customBg3.scaleX = pixelScale8;
            customBg3.posChanged = true;
            customBg3.scaleY = pixelScale8;
        }
        if (this.boxHL != null) {
            var boxHL2: UIBox = this.boxHL;
            var var115: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var var119: Int = Std.int(this.get_pixelScale() * var115);
            var var121: Int = Skill.ICONBG_SIZE;
            var var123: Int = (this.mainBg == null ? 0 : 12);
            var dim55:Float = (var121 + var123);
            var var128: Float = this.get_pixelScale() * dim55;
            boxHL2.onResize(var119, Std.int(var128));
            var gbHL3: HSprite = this.gbHL;
            var var136: Float = this.get_pixelScale() * 0.05;
            gbHL3.posChanged = true;
            gbHL3.scaleX = var136;
            var gbHL4: HSprite = this.gbHL;
            var var144: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var var148: Int = Std.int(this.get_pixelScale() * var144);
            var gbHL2: HSprite = this.gbHL;
            var var38: h2d.col.IPoint;
            if (!gbHL2.destroyed && gbHL2.lib != null && gbHL2.groupName != null && gbHL2.frameData != null) {
                var frameData2: FrameData = gbHL2.frameData;
                gbHL2.rawTile.setPosition(frameData2.x, frameData2.y);
                gbHL2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float = frameData2.realX;
                var realY2: Float = frameData2.realY;
                var realWid2: Float = frameData2.realWid;
                var realHei2: Float = frameData2.realHei;
                var38 = new h2d.col.IPoint();
                var rpPivot = gbHL2.pivot;
                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                    var38.x = -Std.int(gbHL2.pivot.coordX + realX2);
                    var38.y = -Std.int(gbHL2.pivot.coordY + realY2);
                } else {
                    var rpPivot2 = gbHL2.pivot;
                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                        var38.x = -Std.int(realWid2 * gbHL2.pivot.centerFactorX + realX2);
                        var38.y = -Std.int(realHei2 * gbHL2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = gbHL2.rawTile.width;
                var rawTileHeight: Float = gbHL2.rawTile.height;
                var38 = new h2d.col.IPoint();
                var rpPivot3 = gbHL2.pivot;
                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                    var38.x = -Std.int(gbHL2.pivot.coordX);
                    var38.y = -Std.int(gbHL2.pivot.coordY);
                } else {
                    var rpPivot4 = gbHL2.pivot;
                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                        var38.x = -Std.int(rawTileWidth * gbHL2.pivot.centerFactorX);
                        var38.y = -Std.int(rawTileHeight * gbHL2.pivot.centerFactorY);
                    }
                }
            }
            gbHL2.rawTile.dx = var38.x;
            gbHL2.rawTile.dy = var38.y;
            gbHL4.posChanged = true;
            gbHL4.scaleY = var148 / gbHL2.rawTile.height;
            var gbHL5: HSprite = this.gbHL;
            var var231: Float = Std.int(this.get_pixelScale() * 2.0);
            gbHL5.posChanged = true;
            gbHL5.y = var231;
        }
        if (this.btn != null) {
            this.btn.get_pixelScale = this.get_pixelScale;
            this.btn.onResize();
            var btn2: ControlIcon = this.btn;
            var var239: Int = Skill.ICONBG_SIZE;
            var var241: Int = (this.mainBg == null ? 0 : 2);
            var dim117:Float = (var239 + var241);
            var var250: Float = Std.int(this.get_pixelScale() * dim117) >> 1;
            var var256: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 12);
            var var260: Int = Std.int(this.get_pixelScale() * var256);
            var var266: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 12);
            var var270: Int = Std.int(this.get_pixelScale() * var266);
            var var272: Int = Skill.ICONBG_SIZE;
            var var274: Int = (this.mainBg == null ? 0 : 2);
            var dim124:Float = (var272 + var274);
            var var48: Int = Std.int(this.get_pixelScale() * dim124);
            var py128:Float = var260 - (var270 - var48 >> 1);
            btn2.posChanged = true;
            btn2.x = var250;
            btn2.posChanged = true;
            btn2.y = py128;
        }
        if (this.customIcon != null) {
            var customIcon2: h2d.Bitmap = this.customIcon;
            var pixelScale9: Float = this.get_pixelScale();
            customIcon2.posChanged = true;
            customIcon2.scaleX = pixelScale9;
            customIcon2.posChanged = true;
            customIcon2.scaleY = pixelScale9;
            var customIcon3: h2d.Bitmap = this.customIcon;
            var var295: Int = Skill.ICONBG_SIZE;
            var var297: Int = (this.mainBg == null ? 0 : 2);
            var dim140:Float = (var295 + var297);
            var var306: Float = Std.int(this.get_pixelScale() * dim140) >> 1;
            var var312: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 12);
            var var316: Int = Std.int(this.get_pixelScale() * var312);
            var var322: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 12);
            var var326: Int = Std.int(this.get_pixelScale() * var322);
            var var328: Int = Skill.ICONBG_SIZE;
            var var330: Int = (this.mainBg == null ? 0 : 2);
            var dim147:Float = (var328 + var330);
            var var336: Int = Std.int(this.get_pixelScale() * dim147);
            var py151:Float = var316 - (var326 - var336 >> 1);
            customIcon3.posChanged = true;
            customIcon3.x = var306;
            customIcon3.posChanged = true;
            customIcon3.y = py151;
        }
        if (this.icon != null) {
            var icon2: h2d.Bitmap = this.icon;
            var pixelScale10: Float = this.get_pixelScale();
            icon2.posChanged = true;
            icon2.scaleX = pixelScale10;
            icon2.posChanged = true;
            icon2.scaleY = pixelScale10;
            var icon3: h2d.Bitmap = this.icon;
            var iconBgX: Float = this.iconBg.x;
            var var357: Float = Skill.ICONBG_SIZE * 0.5;
            var var365: Float = Std.int(iconBgX + Std.int(this.get_pixelScale() * var357));
            var iconBgY: Float = this.iconBg.y;
            var var372: Float = Skill.ICONBG_SIZE * 0.5;
            var var379: Float = Std.int(iconBgY + Std.int(this.get_pixelScale() * var372));
            icon3.posChanged = true;
            icon3.x = var365;
            icon3.posChanged = true;
            icon3.y = var379;
        }
        if (this.upIcon != null) {
            var upIcon2: h2d.Bitmap = this.upIcon;
            var iconBgX2: Float = this.iconBg.x;
            var var391: Float = Skill.ICONBG_SIZE * 0.5;
            var var398: Float = Std.int(iconBgX2 + Std.int(this.get_pixelScale() * var391));
            var pixelScale11: Float = this.get_pixelScale();
            upIcon2.posChanged = true;
            upIcon2.x = var398;
            upIcon2.posChanged = true;
            upIcon2.y = pixelScale11;
            var upIcon3: h2d.Bitmap = this.upIcon;
            var pixelScale12: Float = this.get_pixelScale();
            upIcon3.posChanged = true;
            upIcon3.scaleX = pixelScale12;
            upIcon3.posChanged = true;
            upIcon3.scaleY = pixelScale12;
        }
        if (this.tierIcon1 != null) {
            var tierIcon12: h2d.Bitmap = this.tierIcon1;
            var var414: Float = this.get_pixelScale() * 0.5;
            tierIcon12.posChanged = true;
            tierIcon12.scaleX = var414;
            tierIcon12.posChanged = true;
            tierIcon12.scaleY = var414;
            var tierIcon13: h2d.Bitmap = this.tierIcon1;
            var var420: Float = Skill.ICONBG_SIZE;
            var var424: Int = Std.int(this.get_pixelScale() * var420);
            var var430: Float = var424 + 2.0 * this.get_pixelScale();
            tierIcon13.posChanged = true;
            tierIcon13.x = 0.0;
            tierIcon13.posChanged = true;
            tierIcon13.y = var430;
        }
        if (this.tierIcon2 != null) {
            var tierIcon22: h2d.Bitmap = this.tierIcon2;
            var var439: Float = this.get_pixelScale() * 0.5;
            tierIcon22.posChanged = true;
            tierIcon22.scaleX = var439;
            tierIcon22.posChanged = true;
            tierIcon22.scaleY = var439;
            var tierIcon23: h2d.Bitmap = this.tierIcon2;
            var var448: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var var452: Float = Std.int(this.get_pixelScale() * var448);
            var size2: h2d.col.Bounds = this.tierIcon2.getSize(null);
            var var456: Float = var452 - size2.xMax;
            var var459: Float = Skill.ICONBG_SIZE;
            var var463: Int = Std.int(this.get_pixelScale() * var459);
            var var469: Float = var463 + 2.0 * this.get_pixelScale();
            tierIcon23.posChanged = true;
            tierIcon23.x = var456;
            tierIcon23.posChanged = true;
            tierIcon23.y = var469;
        }
        if (this.cdOvl != null) {
            var cdOvl2: h2d.Bitmap = this.cdOvl;
            cdOvl2.posChanged = true;
            cdOvl2.x = this.iconBg.x;
            cdOvl2.posChanged = true;
            cdOvl2.y = this.iconBg.y;
            var cdOvlTile: h2d.Tile = this.cdOvl.tile;
            var var484: Float = Skill.ICONBG_SIZE;
            var var488: Int = Std.int(this.get_pixelScale() * var484);
            var var490: Float = Skill.ICONBG_SIZE;
            cdOvlTile.scaleToSize(var488, Std.int(this.get_pixelScale() * var490));
            var cdTxt2: Text = this.cdTxt;
            var var497: Int = Skill.ICONBG_SIZE;
            var var499: Int = (this.mainBg == null ? 0 : 2);
            var dim241:Float = (var497 + var499);
            var assigned:Float = Std.int(this.get_pixelScale() * dim241);
            cdTxt2.maxWidthWanted = assigned;
            cdTxt2.onResize();
            var cdTxt3: Text = this.cdTxt;
            var iconBgY2: Float = this.iconBg.y;
            var var514: Float = Skill.ICONBG_SIZE * 0.5;
            var var523: Float = Std.int(iconBgY2 + Std.int(this.get_pixelScale() * var514)) >> 1;
            cdTxt3.posChanged = true;
            cdTxt3.y = var523;
        }
        if (this.cptFlow != null && this.cptTxt != null) {
            this.cptFlow.set_borderWidth(10);
            this.cptFlow.set_horizontalAlign(h2d.FlowAlign.Left);
            this.cptFlow.set_verticalAlign(h2d.FlowAlign.Top);
            this.cptTxt.onResize();
        }
        if (this.heartsFlow != null && this.heartsTxt != null) {
            this.heartsFlow.set_borderWidth(10);
            this.heartsFlow.set_horizontalAlign(h2d.FlowAlign.Left);
            this.heartsFlow.set_verticalAlign(h2d.FlowAlign.Bottom);
            this.heartsFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 2.0));
            var heartsFlow2: h2d.Flow = this.heartsFlow;
            var var557: Float = this.get_pixelScale() * 0.3;
            heartsFlow2.posChanged = true;
            heartsFlow2.scaleX = var557;
            heartsFlow2.posChanged = true;
            heartsFlow2.scaleY = var557;
            var heartsFlow3: h2d.Flow = this.heartsFlow;
            var var563: Float = Skill.ICONBG_SIZE;
            var var581: Float = Std.int(this.get_pixelScale() * var563) * 0.5 - this.heartsFlow.get_outerWidth() * this.heartsFlow.scaleX * 0.5 + this.get_pixelScale();
            var var593: Float = -this.heartsFlow.get_outerHeight() * this.heartsFlow.scaleY - 2.0 * this.get_pixelScale();
            heartsFlow3.posChanged = true;
            heartsFlow3.x = var581;
            heartsFlow3.posChanged = true;
            heartsFlow3.y = var593;
            var heartsIconFlow2: h2d.Flow = this.heartsIconFlow;
            var var600: Float = this.get_pixelScale() * 0.5;
            heartsIconFlow2.posChanged = true;
            heartsIconFlow2.scaleX = var600;
            heartsIconFlow2.posChanged = true;
            heartsIconFlow2.scaleY = var600;
            this.heartsTxt.onResize();
        }
        if (this.lvlTxt != null) {
            this.lvlTxt.onResize();
            var lvlTxt3: Text = this.lvlTxt;
            var var612: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            lvlTxt3.set_maxWidth(Std.int(this.get_pixelScale() * var612) / this.lvlTxt.scaleX);
            var lvlTxt2: Text = this.lvlTxt;
            var var634: Float = this.lvlTxt.font.size * this.lvlTxt.scaleY * 0.5 * -1.0 + this.get_pixelScale();
            lvlTxt2.posChanged = true;
            lvlTxt2.y = var634;
            var lvlBg2: HSprite = this.lvlBg;
            var pixelScale15: Float = this.get_pixelScale();
            lvlBg2.posChanged = true;
            lvlBg2.scaleX = pixelScale15;
            lvlBg2.posChanged = true;
            lvlBg2.scaleY = pixelScale15;
            var lvlBg3: HSprite = this.lvlBg;
            var var647: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var var651: Int = Std.int(this.get_pixelScale() * var647);
            var lvlBg4: HSprite = this.lvlBg;
            var var672: h2d.col.IPoint;
            if (!lvlBg4.destroyed && lvlBg4.lib != null && lvlBg4.groupName != null && lvlBg4.frameData != null) {
                var frameData3: FrameData = lvlBg4.frameData;
                lvlBg4.rawTile.setPosition(frameData3.x, frameData3.y);
                lvlBg4.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float = frameData3.realX;
                var realY3: Float = frameData3.realY;
                var realWid3: Float = frameData3.realWid;
                var realHei3: Float = frameData3.realHei;
                var672 = new h2d.col.IPoint();
                var rpPivot5 = lvlBg4.pivot;
                if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                    var672.x = -Std.int(lvlBg4.pivot.coordX + realX3);
                    var672.y = -Std.int(lvlBg4.pivot.coordY + realY3);
                } else {
                    var rpPivot6 = lvlBg4.pivot;
                    if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                        var672.x = -Std.int(realWid3 * lvlBg4.pivot.centerFactorX + realX3);
                        var672.y = -Std.int(realHei3 * lvlBg4.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float = lvlBg4.rawTile.width;
                var rawTileHeight2: Float = lvlBg4.rawTile.height;
                var672 = new h2d.col.IPoint();
                var rpPivot7 = lvlBg4.pivot;
                if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                    var672.x = -Std.int(lvlBg4.pivot.coordX);
                    var672.y = -Std.int(lvlBg4.pivot.coordY);
                } else {
                    var rpPivot8 = lvlBg4.pivot;
                    if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                        var672.x = -Std.int(rawTileWidth2 * lvlBg4.pivot.centerFactorX);
                        var672.y = -Std.int(rawTileHeight2 * lvlBg4.pivot.centerFactorY);
                    }
                }
            }
            lvlBg4.rawTile.dx = var672.x;
            lvlBg4.rawTile.dy = var672.y;
            var newSize:Float = var651;
            var rawTileWidth3: Float = lvlBg4.rawTile.width;
            var var746: Float = newSize - rawTileWidth3 * this.get_pixelScale();
            var var749: Float = Std.int(var746) >> 1;
            var var754: Float = -5.0 * this.get_pixelScale();
            lvlBg3.posChanged = true;
            lvlBg3.x = var749;
            lvlBg3.posChanged = true;
            lvlBg3.y = var754;
        }
        var w: Int = 3;
        if (this.ammoBarMode && this.ammoIcons[0] != null && this.ammoIcons[1] != null) {
            var var782: Float = this.ammoIcons[1].scaleY / this.ammoIcons[0].scaleY;
            var r: Float = (var782 < 0.0 ? -var782 : var782);
            var var786: Float = Skill.ICONBG_SIZE;
            var var790: Int = Std.int(this.get_pixelScale() * var786);
            var h = var790 - 4.0 * this.get_pixelScale();
            var var799: h2d.Bitmap = this.ammoIcons[0];
            var var807: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var var811: Int = Std.int(this.get_pixelScale() * var807);
            var var819: Float = var811 - (w + 3) * this.get_pixelScale();
            var799.posChanged = true;
            var799.x = var819;
            var var824: h2d.Bitmap = this.ammoIcons[0];
            var var829: Float = Skill.ICONBG_SIZE;
            var var833: Float = Std.int(this.get_pixelScale() * var829);
            var var837: Float = var833 - this.get_pixelScale();
            var824.posChanged = true;
            var824.y = var837;
            var var842: h2d.Bitmap = this.ammoIcons[0];
            var var848: Float = w * this.get_pixelScale();
            var842.posChanged = true;
            var842.scaleX = var848;
            var var853: h2d.Bitmap = this.ammoIcons[0];
            var853.posChanged = true;
            var853.scaleY = -h;
            var var861: h2d.Bitmap = this.ammoIcons[1];
            var var869: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
            var var873: Int = Std.int(this.get_pixelScale() * var869);
            var var881: Float = var873 - (w + 3) * this.get_pixelScale();
            var861.posChanged = true;
            var861.x = var881;
            var var886: h2d.Bitmap = this.ammoIcons[1];
            var var891: Float = Skill.ICONBG_SIZE;
            var var895: Float = Std.int(this.get_pixelScale() * var891);
            var var899: Float = var895 - this.get_pixelScale();
            var886.posChanged = true;
            var886.y = var899;
            var var904: h2d.Bitmap = this.ammoIcons[1];
            var var910: Float = w * this.get_pixelScale();
            var904.posChanged = true;
            var904.scaleX = var910;
            var var915: h2d.Bitmap = this.ammoIcons[1];
            var915.posChanged = true;
            var915.scaleY = -h * r;
        } else {
            var i = 0;
            var bg:Float = Skill.ICONBG_SIZE;
            var totalHei = Std.int(this.get_pixelScale()*bg) - this.get_pixelScale();
            var h = totalHei / this.ammoIcons.length - this.get_pixelScale();
            for (e in this.ammoIcons) {
                var width:Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
                var px = Std.int(this.get_pixelScale()*width) - (w+3)*this.get_pixelScale();
                e.posChanged = true;
                e.x = px;
                var oy = 2.0 * this.get_pixelScale();
                e.posChanged = true;
                e.y = oy + totalHei * i / this.ammoIcons.length;
                var sx = w*this.get_pixelScale();
                e.posChanged = true;
                e.scaleX = sx;
                e.posChanged = true;
                e.scaleY = h;
                i++;
            }
        }
        if (this.maxAmmoText != null) {
            this.maxAmmoText.onResize();
            var maxAmmoBox2: HSprite = this.maxAmmoBox;
            var var985: Float = 11.0 * this.get_pixelScale();
            maxAmmoBox2.posChanged = true;
            maxAmmoBox2.scaleX = var985;
            var maxAmmoBox3: HSprite = this.maxAmmoBox;
            var var991: Float = 9.0 * this.get_pixelScale();
            maxAmmoBox3.posChanged = true;
            maxAmmoBox3.scaleY = var991;
            var maxAmmoBox4: HSprite = this.maxAmmoBox;
            var pixelScale24: Float = this.get_pixelScale();
            var var998: Float = Skill.ICONBG_SIZE;
            var var1009: Float = Std.int(this.get_pixelScale() * var998) - this.maxAmmoBox.scaleY - this.get_pixelScale();
            maxAmmoBox4.posChanged = true;
            maxAmmoBox4.x = pixelScale24;
            maxAmmoBox4.posChanged = true;
            maxAmmoBox4.y = var1009;
            var maxAmmoText2: Text = this.maxAmmoText;
            var maxAmmoBoxX: Float = this.maxAmmoBox.x;
            var maxAmmoBoxScaleX: Float = this.maxAmmoBox.scaleX;
            var maxAmmoText3: Text = this.maxAmmoText;
            var var1027: Float = maxAmmoBoxX + (maxAmmoBoxScaleX - Std.int(maxAmmoText3.get_textWidth() * maxAmmoText3.scaleX)) * 0.5;
            var maxAmmoBoxY: Float = this.maxAmmoBox.y;
            var maxAmmoBoxScaleY: Float = this.maxAmmoBox.scaleY;
            var maxAmmoText4: Text = this.maxAmmoText;
            var var1045: Float = maxAmmoBoxY + (maxAmmoBoxScaleY - Std.int(maxAmmoText4.get_textHeight() * maxAmmoText4.scaleY) - this.get_pixelScale()) * 0.5;
            maxAmmoText2.posChanged = true;
            maxAmmoText2.x = var1027;
            maxAmmoText2.posChanged = true;
            maxAmmoText2.y = var1045;
        }
        if (this.btn != null) {
            this.btn.set_visible(!Main.ME.options.hideControls);
        }
        var buffFlow2: h2d.Flow = this.buffFlow;
        var pixelScale25: Float = this.get_pixelScale();
        buffFlow2.posChanged = true;
        buffFlow2.scaleX = pixelScale25;
        buffFlow2.posChanged = true;
        buffFlow2.scaleY = pixelScale25;
        this.buffFlow.reflow();
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        super.syncPos();
        var var9: Float = Skill.ICONBG_SIZE + (this.mainBg == null ? 0 : 2);
        var var21: Int = Std.int(this.get_pixelScale() * var9);
        var var23: Int = Skill.ICONBG_SIZE;
        var var13: Int = (this.mainBg == null ? 0 : 12);
        var var27: Float = this.get_pixelScale() * (var23 + var13);
        super.addBounds(relativeTo, out, 0.0, 0.0, var21, Std.int(var27));
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        super.sync(ctx);
        if (this.boxHL != null) {
            var var21: Float = 0.2 * Math.cos(ctx.time * 10.0);
            this.gbHL.alpha = 0.5 + var21;
            var var28: Float = 0.2 * Math.cos(ctx.time * 10.0);
            this.boxHL.alpha = 0.8 + var28;
        }
        if (this.buffFlow.visible) {
            var buffFlow2: h2d.Flow = this.buffFlow;
            var var11: Int = Skill.ICONBG_SIZE;
            var var13: Int = (this.mainBg == null ? 0 : 2);
            var var44: Float = Std.int(this.get_pixelScale() * (var11 + var13)) - this.buffFlow.get_outerWidth() * this.buffFlow.scaleX;
            var var62: Float = this.buffFlow.get_outerHeight() * this.buffFlow.scaleY * -0.5 + 1.5 * this.get_pixelScale() * Math.cos(ctx.time * 8.0);
            buffFlow2.posChanged = true;
            buffFlow2.x = var44 * 0.5;
            buffFlow2.posChanged = true;
            buffFlow2.y = var62;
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
