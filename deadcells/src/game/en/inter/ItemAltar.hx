// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;
import ui.Tooltip;
import ui.hud.MiniMap;
import ui.icon.Icon;
import tool.Cooldown.Weapon;
import en.Active;
class ItemAltar extends en.Interactive {
    public static var __eclids: Array<Int> = [56468, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ItemAltar);

    public var item: tool.InventItem;
    public var isEnabled: Bool;
    public var icon: Icon;
    public var linked: Bool;
    public var link: HSprite;
    public var linkGlow: HSprite;
    public var off: HSprite;
    public var offsetAlpha: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        this.offsetAlpha = 0.4;
        super(lvl, x, y);
        this.item = i;
        this.xr = 0.5;
        this.isEnabled = true;
        this.hei = 38.400000000000006;
        super.setAffectS(80, 99999.0);
    }

    public override function initGfx(): Void {
        var var33: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var item3: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var127: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var45: Bool;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var46: Bool;
        var bmp: h2d.Bitmap;
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var affix: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var bmpTile: h2d.Tile;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var var19: String = "atlas/gameElements_n.png";
        super.initSprite(assetsGameElements, "steleWeapon", 0.5, cast 1, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        super.createConfLight("ItemAltar").offY = -5.0;
        super.setGlowColor(6808827, 2847654, null, null);
        if (this.isEnabled) {
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(var69):
                    var33 = var69;
                    var19 = var69;
                case Active(var70):
                    var33 = var70;
                    var19 = var70;
                case Talisman(var71):
                    var33 = var71;
                    var19 = var71;
                case BagItem(var72):
                    var33 = var72;
                    var19 = var72;
                case __D_Passive:
                    var19 = null;
                case Consumable(var74):
                    var33 = var74;
                    var19 = var74;
                case PreciousLoot(var75):
                    var33 = var75;
                    var19 = var75;
                case Meta(var76):
                    var33 = var76;
                    var19 = var76;
                case Perk(var77):
                    var33 = var77;
                    var19 = var77;
                case Skin(var78):
                    var33 = var78;
                    var19 = var78;
                case Head(var79):
                    var33 = var79;
                    var19 = var79;
                case Aspect(var80):
                    var33 = var80;
                    var19 = var80;
                case BossRushStatueUnlock(var81):
                    var33 = var81;
                    var19 = var81;
            }
            this.icon = Icon.createItemIcon(var19, null);
            this.icon.setCenterRatio(0.5, 0.5);
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem = Data.item;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam236):
                        var33 = enumParam236;
                    case Active(enumParam237):
                        var33 = enumParam237;
                    case Talisman(enumParam238):
                        var33 = enumParam238;
                    case BagItem(enumParam239):
                        var33 = enumParam239;
                    case __D_Passive:
                        var33 = null;
                    case Consumable(enumParam240):
                        var33 = enumParam240;
                    case PreciousLoot(enumParam241):
                        var33 = enumParam241;
                    case Meta(enumParam242):
                        var33 = enumParam242;
                    case Perk(enumParam243):
                        var33 = enumParam243;
                    case Skin(enumParam244):
                        var33 = enumParam244;
                    case Head(enumParam245):
                        var33 = enumParam245;
                    case Aspect(enumParam246):
                        var33 = enumParam246;
                    case BossRushStatueUnlock(enumParam247):
                        var33 = enumParam247;
                }
                item4._itemData = dataItem.byId.get(var33);
            }
            var var100: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item4._itemData;
            if (var100.group != 4 && var100.group != 5 && var100.group != 6) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item3.kind;
                    switch (kind3) {
                        case Weapon(enumParam248):
                            var33 = enumParam248;
                        case Active(enumParam249):
                            var33 = enumParam249;
                        case Talisman(enumParam250):
                            var33 = enumParam250;
                        case BagItem(enumParam251):
                            var33 = enumParam251;
                        case __D_Passive:
                            var33 = null;
                        case Consumable(enumParam252):
                            var33 = enumParam252;
                        case PreciousLoot(enumParam253):
                            var33 = enumParam253;
                        case Meta(enumParam254):
                            var33 = enumParam254;
                        case Perk(enumParam255):
                            var33 = enumParam255;
                        case Skin(enumParam256):
                            var33 = enumParam256;
                        case Head(enumParam257):
                            var33 = enumParam257;
                        case Aspect(enumParam258):
                            var33 = enumParam258;
                        case BossRushStatueUnlock(enumParam259):
                            var33 = enumParam259;
                    }
                    item3._itemData = dataItem2.byId.get(var33);
                }
                var127 = item3._itemData;
                var45 = var127.group == 0 || var127.group == 1 || var127.group == 2 || var127.group == 3;
            } else {
                var45 = true;
            }
            if (!var45) {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam260):
                            var33 = enumParam260;
                        case Active(enumParam261):
                            var33 = enumParam261;
                        case Talisman(enumParam262):
                            var33 = enumParam262;
                        case BagItem(enumParam263):
                            var33 = enumParam263;
                        case __D_Passive:
                            var33 = null;
                        case Consumable(enumParam264):
                            var33 = enumParam264;
                        case PreciousLoot(enumParam265):
                            var33 = enumParam265;
                        case Meta(enumParam266):
                            var33 = enumParam266;
                        case Perk(enumParam267):
                            var33 = enumParam267;
                        case Skin(enumParam268):
                            var33 = enumParam268;
                        case Head(enumParam269):
                            var33 = enumParam269;
                        case Aspect(enumParam270):
                            var33 = enumParam270;
                        case BossRushStatueUnlock(enumParam271):
                            var33 = enumParam271;
                    }
                    item5._itemData = dataItem3.byId.get(var33);
                }
                var46 = item5._itemData.group == 7;
            } else {
                var46 = true;
            }
            if (var46) {
                bmp = null;
                if (this.item.hasAffix("QuadDamage")) {
                    bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectQuad", 0, (null : libs.heaps.slib.TileFlipMode)), null);
                } else {
                    if (this.item.hasAffix("DoubleDamage")) {
                        bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectDouble", 0, (null : libs.heaps.slib.TileFlipMode)), null);
                    } else {
                        if (this.item.hasAffix("Leech")) {
                            bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectLeech", 0, (null : libs.heaps.slib.TileFlipMode)), null);
                        } else {
                            for (a in this.item.affixes) {
                                dataAffix = Data.affix;
                                byId2 = dataAffix.byId;
                                affix = dataAffix.byId.get(a);
                                if (affix.group == 3 && !cast(affix.commonProps.isBadAffix, Bool)) {
                                    bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectStar", 0, (null : libs.heaps.slib.TileFlipMode)), null);
                                    break;
                                }
                            }
                        }
                    }
                }
                if (bmp != null) {
                    bmpTile = bmp.tile;
                    bmpTile.dx = -Std.int(0.0 * bmpTile.width);
                    bmpTile.dy = -Std.int(bmpTile.height);
                    bmp.posChanged = true;
                    bmp.x = -11.0;
                    bmp.posChanged = true;
                    bmp.y = 11.0;
                    this.icon.addChild(bmp);
                }
            }
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function minimapTracking(): Void {
        var var13: String = "";
        var var11: h2d.Tile = cast null;
        super.minimapTracking();
        if (this.isEnabled) {
            var minimap2: MiniMap = HUD.ME.minimap;
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(var10):
                    var13 = var10;
                    var11 = Assets.getItem(var10);
                case Active(var18):
                    var13 = var18;
                    var11 = Assets.getItem(var18);
                case Talisman(var20):
                    var13 = var20;
                    var11 = Assets.getItem(var20);
                case BagItem(var22):
                    var13 = var22;
                    var11 = Assets.getItem(var22);
                case __D_Passive:
                    var11 = null;
                case Consumable(var25):
                    var13 = var25;
                    var11 = Assets.getItem(var25);
                case PreciousLoot(var27):
                    var13 = var27;
                    var11 = Assets.getItem(var27);
                case Meta(var29):
                    var13 = var29;
                    var11 = Assets.getItem(var29);
                case Perk(var31):
                    var13 = var31;
                    var11 = Assets.getItem(var31);
                case Skin(var33):
                    var13 = var33;
                    var11 = Assets.getItem(var33);
                case Head(var35):
                    var13 = var35;
                    var11 = Assets.getItem(var35);
                case Aspect(var37):
                    var13 = var37;
                    var11 = Assets.getItem(var37);
                case BossRushStatueUnlock(var39):
                    var13 = var39;
                    var11 = Assets.getItem(var39);
            }
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam61):
                    var13 = enumParam61;
                case Active(enumParam62):
                    var13 = enumParam62;
                case Talisman(enumParam63):
                    var13 = enumParam63;
                case BagItem(enumParam64):
                    var13 = enumParam64;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam65):
                    var13 = enumParam65;
                case PreciousLoot(enumParam66):
                    var13 = enumParam66;
                case Meta(enumParam67):
                    var13 = enumParam67;
                case Perk(enumParam68):
                    var13 = enumParam68;
                case Skin(enumParam69):
                    var13 = enumParam69;
                case Head(enumParam70):
                    var13 = enumParam70;
                case Aspect(enumParam71):
                    var13 = enumParam71;
                case BossRushStatueUnlock(enumParam72):
                    var13 = enumParam72;
            }
            minimap2.track(this, null, null, null, null, var11, null, var13);
        } else {
            HUD.ME.minimap.stopTracking(this);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.icon != null) {
            this.icon.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.link != null) {
            this.link.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.linkGlow != null) {
            this.linkGlow.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.off != null) {
            this.off.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.isEnabled && this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public function drawLink(a: en.inter.ItemAltar, b: en.inter.ItemAltar): Void {
        a.linked = true;
        b.linked = true;
        var var5: Null<Int> = 0;
        var var8: Null<Float> = 0.5;
        var var9: Null<Float> = 0.5;
        if (var9 == null) {
            var9 = 0.0;
        }
        if (var8 == null) {
            var8 = 0.0;
        }
        if (var5 == null) {
            var5 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "steleWeaponLink", var5, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var8, Float);
        pivot2.centerFactorY = cast(var9, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        a.link = hSprite;
        a.link.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(a.link, a.curLayer);
        var var63: Null<Int> = 0;
        var var65: Null<Float> = 0.5;
        var var27: Null<Float> = 0.5;
        if (var27 == null) {
            var27 = 0.0;
        }
        if (var65 == null) {
            var65 = 0.0;
        }
        if (var63 == null) {
            var63 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "steleWeaponLinkGlow", var63, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var65, Float);
        pivot3.centerFactorY = cast(var27, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        a.linkGlow = hSprite2;
        this._level.scroller.addChildAt(a.linkGlow, a.curLayer);
        super.setGlowColor(895743, null, null, a.linkGlow);
        var aLinkGlow: HSprite = a.linkGlow;
        var aLink: HSprite = a.link;
        aLink.posChanged = true;
        aLinkGlow.posChanged = true;
        var var100: Float = (a.cx + a.xr) * 24.0 + (b.cx + b.xr) * 24.0;
        aLinkGlow.x = aLink.x = var100 * 0.5;
        var aLinkGlow2: HSprite = a.linkGlow;
        var aLink2: HSprite = a.link;
        aLink2.posChanged = true;
        aLinkGlow2.posChanged = true;
        var var126: Float = (a.cy + a.yr) * 24.0 - a.hei * 0.5 + ((b.cy + b.yr) * 24.0 - b.hei * 0.5);
        aLinkGlow2.y = aLink2.y = var126 * 0.5 - 6.0;
        var var38: LevelMap;
        if (this._level == null) {
            var38 = null;
        } else {
            var38 = this._level.map;
        }
        var var40: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var38.infos.flagsProps;
        var var139: Bool;
        if (null != null) {
            var139 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var139 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var40 != null) {
                    var139 = infosFlagsProps.gameplayFlags & 1 << cast(var40, Int) != 0;
                } else {
                    if (null != null) {
                        var139 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var139 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var139 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && var38.infos.group != 3 && var38.infos.group != 1) {
            var var173: pr.Level = this._level;
            var var180: Int = Std.int(0.5 * (a.cx + b.cx));
            var var32: Null<Bool> = true;
            if (var32 == null) {
                var32 = false;
            }
            (new en.inter.DarknessRemover(var173, var180, a.cy, cast 6, var32)).init();
        }
    }

    public function getHighestSellValue(): Int {
        var highest: Int;
        if (this.item.canBeSold(null)) {
            highest = this.item.getSellValue(null);
        } else {
            highest = 0;
        }
        for (is in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56468) : Array<en.inter.ItemAltar>)) {
            var var28: Int;
            if (this._level == null) {
                var28 = -1;
            } else {
                var var14: LevelMap;
                if (this._level == null) {
                    var14 = null;
                } else {
                    var14 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var var37: Int;
                if (cx2 >= 0 && cx2 < var14.wid && cy2 >= 0 && cy2 < var14.hei) {
                    var37 = var14.cellToRoom[cx2 + cy2 * var14.wid];
                } else {
                    var37 = -1;
                }
                var28 = var37;
            }
            var var42: Int;
            if (is._level == null) {
                var42 = -1;
            } else {
                var var44: LevelMap;
                if (is._level == null) {
                    var44 = null;
                } else {
                    var44 = is._level.map;
                }
                var isCx: Int;
                isCx = is.cx;
                var isCy: Int;
                isCy = is.cy;
                var var56: Int;
                if (isCx >= 0 && isCx < var44.wid && isCy >= 0 && isCy < var44.hei) {
                    var56 = var44.cellToRoom[isCx + isCy * var44.wid];
                } else {
                    var56 = -1;
                }
                var42 = var56;
            }
            if (var28 == var42 && is.cy == this.cy && is.item.canBeSold(null) && highest < is.item.getSellValue(null)) {
                highest = is.item.getSellValue(null);
            }
        }
        return highest;
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.isEnabled) {
            var e: Tooltip = super.createLargeTip(null);
            e.set_uMaxWid(200.0);
            e.clampInScreen = true;
            var item2: tool.InventItem = this.item;
            var var8: Null<Int>;
            if (this.item.canBeSold(null) && !this._level.game.isScoring()) {
                var8 = this.getHighestSellValue();
            } else {
                var8 = null;
            }
            e.newItem(item2, null, var8);
            this._level.game.hud.showCanBeEquippedHighlightFor(this.item);
        }
    }

    public override function removeLargeTip(instant: Bool = false): Void {
        super.removeLargeTip(instant);
        this._level.game.hud.hideCanBeEquippedHighlight();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var19: Bool;
        if (super.canBeActivated(by) && this.isEnabled) {
            if (by._level != null) {
                var var4: LevelMap;
                if (by._level == null) {
                    var4 = null;
                } else {
                    var4 = by._level.map;
                }
                if (var4 != null) {
                    var var72: LevelMap;
                    if (by._level == null) {
                        var72 = null;
                    } else {
                        var72 = by._level.map;
                    }
                    var byCx: Int;
                    byCx = by.cx;
                    var var74: Int;
                    var74 = by.cy + 1;
                    var var98: LevelMap;
                    var var100: Int;
                    var var101: Int;
                    if (byCx < 0 || byCx >= var72.wid || var74 < 0 || var74 >= var72.hei || var72.collisions[byCx + var74 * var72.wid] & 1 != 0) {
                        var byYr: Float;
                        byYr = by.yr;
                        var var9: LevelMap;
                        if (by._level == null) {
                            var9 = null;
                        } else {
                            var9 = by._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var9.getGroundYr(by.cx, by.cy, by.xr, by.yr);
                        if (byYr >= groundYr && by.dy == 0.0) {
                            var19 = true;
                        } else {
                            if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                                if (by._level == null) {
                                    var98 = null;
                                } else {
                                    var98 = by._level.map;
                                }
                                var100 = by.cx;
                                var101 = by.cy;
                                var19 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
                            } else {
                                var19 = false;
                            }
                        }
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                var98 = null;
                            } else {
                                var98 = by._level.map;
                            }
                            var100 = by.cx;
                            var101 = by.cy;
                            var19 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    var19 = false;
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        var var117: LevelMap;
        if (var19) {
            if (this._level == null) {
                var117 = null;
            } else {
                var117 = this._level.map;
            }
        } else {
            return false;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var var138: Bool;
        var var23: Null<Int>;
        var var24: Entity;
        var var28: Bool;
        if (!(cx2 < 0 || cx2 >= var117.wid || cy2 < 0 || cy2 >= var117.hei || var117.collisions[cx2 + cy2 * var117.wid] & 1 != 0)) {
            var138 = false;
            var23 = null;
            var24 = by;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var28 = false;
            } else {
                var var141: LevelMap;
                if (by._level == null) {
                    var141 = null;
                } else {
                    var141 = by._level.map;
                }
                var cx3: Int;
                cx3 = this.cx;
                var cy3: Int;
                cy3 = this.cy;
                var28 = cx3 < 0 || cx3 >= var141.wid || cy3 < 0 || cy3 >= var141.hei || var141.collisions[cx3 + cy3 * var141.wid] & 1 != 0;
            }
        } else {
            return true;
        }
        if (var28) {
            if (!by.sightCheckCase(this.cx - 1, this.cy, false, null)) {
                return by.sightCheckCase(this.cx + 1, this.cy, false, null);
            }
            return true;
        }
        var var182: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
        var var193: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
        var var202: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var213: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        if (var23 != null) {
            var var214: Int = var182;
            var var36: Int = var193;
            var var37: Int = var202;
            var var38: Int = var213;
            var var216: LevelMap;
            if (by._level == null) {
                var216 = null;
            } else {
                var216 = by._level.map;
            }
            var var21: LevelMap;
            var var44: Bool;
            if (var182 >= 0 && var182 < var216.wid && var193 >= 0 && var193 < var216.hei) {
                if (var182 < 0 || var182 >= var216.wid || var193 < 0 || var193 >= var216.hei || var216.collisions[var182 + var193 * var216.wid] & 1 != 0 && var216.collisions[var182 + var193 * var216.wid] & 4 == 0) {
                    if (var138) {
                        if (by._level == null) {
                            var21 = null;
                        } else {
                            var21 = by._level.map;
                        }
                        if (var182 >= 0 && var182 < var21.wid && var193 >= 0 && var193 < var21.hei) {
                            if (var21.collisions[var182 + var193 * var21.wid] & 8 != 0) {
                                if (var182 < 0 || var182 >= var21.wid || var193 + 1 < 0 || var193 + 1 >= var21.hei || var21.collisions[var182 + (var193 + 1) * var21.wid] & 1 != 0) {
                                    var44 = var182 >= 0 && var182 < var21.wid && var193 - 1 >= 0 && var193 - 1 < var21.hei && var21.collisions[var182 + (var193 - 1) * var21.wid] & 512 != 0;
                                } else {
                                    var44 = true;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = false;
                    }
                } else {
                    var44 = true;
                }
            } else {
                if (var138) {
                    if (by._level == null) {
                        var21 = null;
                    } else {
                        var21 = by._level.map;
                    }
                    if (var182 >= 0 && var182 < var21.wid && var193 >= 0 && var193 < var21.hei) {
                        if (var21.collisions[var182 + var193 * var21.wid] & 8 != 0) {
                            if (var182 < 0 || var182 >= var21.wid || var193 + 1 < 0 || var193 + 1 >= var21.hei || var21.collisions[var182 + (var193 + 1) * var21.wid] & 1 != 0) {
                                var44 = var182 >= 0 && var182 < var21.wid && var193 - 1 >= 0 && var193 - 1 < var21.hei && var21.collisions[var182 + (var193 - 1) * var21.wid] & 512 != 0;
                            } else {
                                var44 = true;
                            }
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = false;
                    }
                } else {
                    var44 = false;
                }
            }
            var var47: Bool;
            if (!var44) {
                var var302: LevelMap;
                if (by._level == null) {
                    var302 = null;
                } else {
                    var302 = by._level.map;
                }
                var var304: Int;
                var304 = cast(var23, Int);
                var var307: Int;
                var307 = var182 + var193 * var302.wid;
                if (var307 >= var302.fastSpots.length) {
                    var47 = false;
                } else {
                    var var48: SpotFlags;
                    var48 = var302.fastSpots[var307];
                    if (var48 != null) {
                        var var312: Int;
                        if (var304 > 31) {
                            var312 = var48.high;
                        } else {
                            var312 = var48.low;
                        }
                        var47 = var312 & 1 << var304 != 0;
                    } else {
                        var47 = false;
                    }
                }
            } else {
                var47 = true;
            }
            var var428: Bool;
            if (var47) {
                var var318: LevelMap;
                if (by._level == null) {
                    var318 = null;
                } else {
                    var318 = by._level.map;
                }
                var var42: LevelMap;
                var var50: Bool;
                if (var202 >= 0 && var202 < var318.wid && var213 >= 0 && var213 < var318.hei) {
                    if (var202 < 0 || var202 >= var318.wid || var213 < 0 || var213 >= var318.hei || var318.collisions[var202 + var213 * var318.wid] & 1 != 0 && var318.collisions[var202 + var213 * var318.wid] & 4 == 0) {
                        if (var138) {
                            if (by._level == null) {
                                var42 = null;
                            } else {
                                var42 = by._level.map;
                            }
                            if (var202 >= 0 && var202 < var42.wid && var213 >= 0 && var213 < var42.hei) {
                                if (var42.collisions[var202 + var213 * var42.wid] & 8 != 0) {
                                    if (var202 < 0 || var202 >= var42.wid || var213 + 1 < 0 || var213 + 1 >= var42.hei || var42.collisions[var202 + (var213 + 1) * var42.wid] & 1 != 0) {
                                        var50 = var202 >= 0 && var202 < var42.wid && var213 - 1 >= 0 && var213 - 1 < var42.hei && var42.collisions[var202 + (var213 - 1) * var42.wid] & 512 != 0;
                                    } else {
                                        var50 = true;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = false;
                            }
                        } else {
                            var50 = false;
                        }
                    } else {
                        var50 = true;
                    }
                } else {
                    if (var138) {
                        if (by._level == null) {
                            var42 = null;
                        } else {
                            var42 = by._level.map;
                        }
                        if (var202 >= 0 && var202 < var42.wid && var213 >= 0 && var213 < var42.hei) {
                            if (var42.collisions[var202 + var213 * var42.wid] & 8 != 0) {
                                if (var202 < 0 || var202 >= var42.wid || var213 + 1 < 0 || var213 + 1 >= var42.hei || var42.collisions[var202 + (var213 + 1) * var42.wid] & 1 != 0) {
                                    var50 = var202 >= 0 && var202 < var42.wid && var213 - 1 >= 0 && var213 - 1 < var42.hei && var42.collisions[var202 + (var213 - 1) * var42.wid] & 512 != 0;
                                } else {
                                    var50 = true;
                                }
                            } else {
                                var50 = false;
                            }
                        } else {
                            var50 = false;
                        }
                    } else {
                        var50 = false;
                    }
                }
                var var51: Bool;
                if (!var50) {
                    var var409: LevelMap;
                    if (by._level == null) {
                        var409 = null;
                    } else {
                        var409 = by._level.map;
                    }
                    var var411: Int;
                    var411 = cast(var23, Int);
                    var var414: Int;
                    var414 = var202 + var213 * var409.wid;
                    if (var414 >= var409.fastSpots.length) {
                        var51 = false;
                    } else {
                        var var419: SpotFlags;
                        var419 = var409.fastSpots[var414];
                        if (var419 != null) {
                            var var423: Int;
                            if (var411 > 31) {
                                var423 = var419.high;
                            } else {
                                var423 = var419.low;
                            }
                            var51 = var423 & 1 << var411 != 0;
                        } else {
                            var51 = false;
                        }
                    }
                } else {
                    var51 = true;
                }
                var428 = !var51;
            } else {
                var428 = true;
            }
            if (var428) {
                return false;
            }
            var var431: Int = var213 - var193;
            var var432: Int = var202 - var182;
            var var434: Int = (var431 < 0 ? -var431 : var431);
            var var436: Int = (var432 < 0 ? -var432 : var432);
            var var437: Bool = var434 > var436;
            if (var434 > var436) {
                var214 = var193;
                var36 = var182;
                var37 = var213;
                var38 = var202;
            }
            if (var37 < var214) {
                var var438: Int;
                var438 = var214;
                var214 = var37;
                var37 = var438;
                var var439: Int;
                var439 = var36;
                var36 = var38;
                var38 = var439;
            }
            var var440: Int = var37 - var214;
            var var441: Int = var38 - var36;
            var var443: Int = Math.floor((var38 - var36 < 0 ? -var441 : var441));
            var var447: Int = Math.floor(var440 / 2.0);
            var var55: Int = var36;
            var var56: Int = (var36 < var38 ? 1 : -1);
            var var448: Bool = true;
            if (var437) {
                var var58: Int;
                var58 = var37 + 1;
                for (var449 in var214...var58) {
                    var var451: LevelMap;
                    if (var24._level == null) {
                        var451 = null;
                    } else {
                        var451 = var24._level.map;
                    }
                    var var484: LevelMap;
                    var var64: Bool;
                    if (var55 >= 0 && var55 < var451.wid && var449 >= 0 && var449 < var451.hei) {
                        var var470: Bool;
                        if (var55 >= 0 && var55 < var451.wid && var449 >= 0 && var449 < var451.hei) {
                            var wid2: Int;
                            wid2 = var451.wid;
                            var470 = var451.collisions[var55 + var449 * var451.wid] & 1 != 0;
                        } else {
                            var470 = true;
                        }
                        if (var470) {
                            var wid3: Int;
                            wid3 = var451.wid;
                            if (var451.collisions[var55 + var449 * var451.wid] & 4 == 0) {
                                if (var138) {
                                    if (var24._level == null) {
                                        var484 = null;
                                    } else {
                                        var484 = var24._level.map;
                                    }
                                    if (var55 >= 0 && var55 < var484.wid && var449 >= 0 && var449 < var484.hei) {
                                        if (var484.collisions[var55 + var449 * var484.wid] & 8 != 0) {
                                            if (var55 < 0 || var55 >= var484.wid || var449 + 1 < 0 || var449 + 1 >= var484.hei || var484.collisions[var55 + (var449 + 1) * var484.wid] & 1 != 0) {
                                                var64 = var55 >= 0 && var55 < var484.wid && var449 - 1 >= 0 && var449 - 1 < var484.hei && var484.collisions[var55 + (var449 - 1) * var484.wid] & 512 != 0;
                                            } else {
                                                var64 = true;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                } else {
                                    var64 = false;
                                }
                            } else {
                                var64 = true;
                            }
                        } else {
                            var64 = true;
                        }
                    } else {
                        if (var138) {
                            if (var24._level == null) {
                                var484 = null;
                            } else {
                                var484 = var24._level.map;
                            }
                            if (var55 >= 0 && var55 < var484.wid && var449 >= 0 && var449 < var484.hei) {
                                if (var484.collisions[var55 + var449 * var484.wid] & 8 != 0) {
                                    if (var55 < 0 || var55 >= var484.wid || var449 + 1 < 0 || var449 + 1 >= var484.hei || var484.collisions[var55 + (var449 + 1) * var484.wid] & 1 != 0) {
                                        var64 = var55 >= 0 && var55 < var484.wid && var449 - 1 >= 0 && var449 - 1 < var484.hei && var484.collisions[var55 + (var449 - 1) * var484.wid] & 512 != 0;
                                    } else {
                                        var64 = true;
                                    }
                                } else {
                                    var64 = false;
                                }
                            } else {
                                var64 = false;
                            }
                        } else {
                            var64 = false;
                        }
                    }
                    var var66: Bool;
                    if (!var64) {
                        var var538: LevelMap;
                        if (var24._level == null) {
                            var538 = null;
                        } else {
                            var538 = var24._level.map;
                        }
                        var var540: Int;
                        var540 = cast(var23, Int);
                        var wid4: Int;
                        wid4 = var538.wid;
                        var var543: Int;
                        var543 = var55 + var449 * var538.wid;
                        if (var543 >= var538.fastSpots.length) {
                            var66 = false;
                        } else {
                            var var548: SpotFlags;
                            var548 = var538.fastSpots[var543];
                            if (var548 != null) {
                                var var552: Int;
                                if (var540 > 31) {
                                    var552 = var548.high;
                                } else {
                                    var552 = var548.low;
                                }
                                var66 = var552 & 1 << var540 != 0;
                            } else {
                                var66 = false;
                            }
                        }
                    } else {
                        var66 = true;
                    }
                    if (!var66) {
                        var448 = false;
                        break;
                    }
                    var var558: Int;
                    var558 = var447 - var443;
                    var447 = var558;
                    if (var558 < 0) {
                        var55 += var56;
                        var447 += var440;
                    }
                }
            } else {
                var var564: Int;
                var564 = var37 + 1;
                for (var565 in var214...var564) {
                    var var567: LevelMap;
                    if (var24._level == null) {
                        var567 = null;
                    } else {
                        var567 = var24._level.map;
                    }
                    var var603: LevelMap;
                    var var658: Bool;
                    if (var565 >= 0 && var565 < var567.wid && var55 >= 0 && var55 < var567.hei) {
                        var var589: Bool;
                        if (var565 >= 0 && var565 < var567.wid && var55 >= 0 && var55 < var567.hei) {
                            var wid5: Int;
                            wid5 = var567.wid;
                            var589 = var567.collisions[var565 + var55 * var567.wid] & 1 != 0;
                        } else {
                            var589 = true;
                        }
                        if (var589) {
                            var wid6: Int;
                            wid6 = var567.wid;
                            if (var567.collisions[var565 + var55 * var567.wid] & 4 == 0) {
                                if (var138) {
                                    if (var24._level == null) {
                                        var603 = null;
                                    } else {
                                        var603 = var24._level.map;
                                    }
                                    if (var565 >= 0 && var565 < var603.wid && var55 >= 0 && var55 < var603.hei) {
                                        if (var603.collisions[var565 + var55 * var603.wid] & 8 != 0) {
                                            if (var565 < 0 || var565 >= var603.wid || var55 + 1 < 0 || var55 + 1 >= var603.hei || var603.collisions[var565 + (var55 + 1) * var603.wid] & 1 != 0) {
                                                var658 = var565 >= 0 && var565 < var603.wid && var55 - 1 >= 0 && var55 - 1 < var603.hei && var603.collisions[var565 + (var55 - 1) * var603.wid] & 512 != 0;
                                            } else {
                                                var658 = true;
                                            }
                                        } else {
                                            var658 = false;
                                        }
                                    } else {
                                        var658 = false;
                                    }
                                } else {
                                    var658 = false;
                                }
                            } else {
                                var658 = true;
                            }
                        } else {
                            var658 = true;
                        }
                    } else {
                        if (var138) {
                            if (var24._level == null) {
                                var603 = null;
                            } else {
                                var603 = var24._level.map;
                            }
                            if (var565 >= 0 && var565 < var603.wid && var55 >= 0 && var55 < var603.hei) {
                                if (var603.collisions[var565 + var55 * var603.wid] & 8 != 0) {
                                    if (var565 < 0 || var565 >= var603.wid || var55 + 1 < 0 || var55 + 1 >= var603.hei || var603.collisions[var565 + (var55 + 1) * var603.wid] & 1 != 0) {
                                        var658 = var565 >= 0 && var565 < var603.wid && var55 - 1 >= 0 && var55 - 1 < var603.hei && var603.collisions[var565 + (var55 - 1) * var603.wid] & 512 != 0;
                                    } else {
                                        var658 = true;
                                    }
                                } else {
                                    var658 = false;
                                }
                            } else {
                                var658 = false;
                            }
                        } else {
                            var658 = false;
                        }
                    }
                    var var668: Bool;
                    if (!var658) {
                        var var660: LevelMap;
                        if (var24._level == null) {
                            var660 = null;
                        } else {
                            var660 = var24._level.map;
                        }
                        var var662: Int;
                        var662 = cast(var23, Int);
                        var wid7: Int;
                        wid7 = var660.wid;
                        var var665: Int;
                        var665 = var565 + var55 * var660.wid;
                        if (var665 >= var660.fastSpots.length) {
                            var668 = false;
                        } else {
                            var var671: SpotFlags;
                            var671 = var660.fastSpots[var665];
                            if (var671 != null) {
                                var var675: Int;
                                if (var662 > 31) {
                                    var675 = var671.high;
                                } else {
                                    var675 = var671.low;
                                }
                                var668 = var675 & 1 << var662 != 0;
                            } else {
                                var668 = false;
                            }
                        }
                    } else {
                        var668 = true;
                    }
                    if (!var668) {
                        var448 = false;
                        break;
                    }
                    var var681: Int;
                    var681 = var447 - var443;
                    var447 = var681;
                    if (var681 < 0) {
                        var55 += var56;
                        var447 += var440;
                    }
                }
            }
            return var448;
        }
        var var685: Int = var182;
        var var686: Int = var193;
        var var687: Int = var202;
        var var688: Int = var213;
        var var67: ((Int, Int) -> Bool);
        if (var138) {
            var67 = by.isPositionEmptyWithoutOneWay;
        } else {
            var67 = by.isPositionEmpty;
        }
        var var693: Int;
        var var695: Int;
        if (var67(var182, var193) && var67(var202, var213)) {
            var var692: Int = var213 - var193;
            var693 = var202 - var182;
            var695 = (var692 < 0 ? -var692 : var692);
        } else {
            return false;
        }
        var var697: Int = (var693 < 0 ? -var693 : var693);
        var var698: Bool = var695 > var697;
        if (var695 > var697) {
            var685 = var193;
            var686 = var182;
            var687 = var213;
            var688 = var202;
        }
        if (var687 < var685) {
            var var699: Int = var685;
            var685 = var687;
            var687 = var699;
            var var700: Int = var686;
            var686 = var688;
            var688 = var700;
        }
        var var701: Int = var687 - var685;
        var var702: Int = var688 - var686;
        var var706: Int = Math.floor((var688 - var686 < 0 ? -var702 : var702));
        var var710: Int = Math.floor(var701 / 2.0);
        var var711: Int = var686;
        var var712: Int = (var686 < var688 ? 1 : -1);
        var var713: Bool = true;
        if (var698) {
            var var716: Int = var687 + 1;
            for (var717 in var685...var716) {
                if (!var67(var711, var717)) {
                    var713 = false;
                    break;
                }
                var var720: Int;
                var720 = var710 - var706;
                var710 = var720;
                if (var720 < 0) {
                    var711 += var712;
                    var710 += var701;
                }
            }
        } else {
            var var726: Int = var687 + 1;
            for (var727 in var685...var726) {
                if (!var67(var727, var711)) {
                    var713 = false;
                    break;
                }
                var var730: Int;
                var730 = var710 - var706;
                var710 = var730;
                if (var730 < 0) {
                    var711 += var712;
                    var710 += var701;
                }
            }
        }
        return var713;
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            if (icon2 != null && icon2.parent != null) {
                icon2.parent.removeChild(icon2);
            }
            this.icon = null;
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!this.isEnabled) {
            return;
        }
        if (lp) {
            if (this.item.canBeSold(null) && !this._level.game.isScoring()) {
                var audioRecv1 = this._level.lAudio;
                var loader1: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv1.playEvent((cast loader1.loadCache("sfx/inter/pick_sell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
                this._level.fx.itemSold((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                var _createMoney: ((Int) -> Void);
                _createMoney = (this_) -> {
        var e: en.Loot = en.Loot.create(LootType.MoneyGem(this_), this._level, this.cx, this.cy);
        e.allocateTo(by);
        e.dx = (0.03 + Math.random() * 0.12) * (Std.random(2) * 2 - 1);
        e.dy = -(0.2 + Math.random() * 0.39999999999999997);
        return;
    };
                var v: Int;
                v = this.getHighestSellValue();
                super.popText(Lang.t.get("+::n:: {iconCoin@img}", { _n: v }), 16760576);
                var stacks: Int;
                stacks = (v < 6 ? v : 6);
                var var62: Float;
                var62 = v / stacks;
                var stack: Int;
                stack = Const.getIdealMobTier(Std.int((var62 > 0.0 ? var62 + 0.5 : (var62 < 0.0 ? var62 - 0.5 : 0.0))));
                while (v > 0) {
                    var var34: Int;
                    if (v < stack) {
                        var34 = v;
                    } else {
                        var34 = stack;
                    }
                    _createMoney(var34);
                    var var69: Int;
                    var69 = v - stack;
                    v = var69;
                    if (var69 <= 0) {
                        break;
                    }
                }
                by.onItemRecycling(this.item);
                this.disable(true);
            } else {
                super.popError(GetText.inlineL113(Lang.t, "Impossible de vendre cet objet.", null), null);
            }
        } else {
            if (!this.item.isUsefulFor(by)) {
                super.popError(GetText.inlineL113(Lang.t, "Pas utile pour l'instant", null), null);
            } else {
                this.removeLargeTip(true);
                if (this.item.hasTag("Key")) {
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEvent((cast loader.loadCache("sfx/inter/pick_key.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
                }
                by.pickItem(this, this.item, null);
            }
        }
    }

    public function disable(isPicked: Bool): Void {
        if (!this.isEnabled) {
            return;
        }
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            if (icon2 != null && icon2.parent != null) {
                icon2.parent.removeChild(icon2);
            }
        }
        this.isEnabled = false;
        if (this.link != null) {
            var fx2: Fx = this._level.fx;
            var linkX: Float = this.link.x;
            var linkY: Float = this.link.y;
            var link2: HSprite = this.link;
            var var23: h2d.col.IPoint;
            if (!link2.destroyed && link2.lib != null && link2.groupName != null && link2.frameData != null) {
                var frameData2: FrameData;
                frameData2 = link2.frameData;
                link2.rawTile.setPosition(frameData2.x, frameData2.y);
                link2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float;
                realX2 = frameData2.realX;
                var realY2: Float;
                realY2 = frameData2.realY;
                var realWid2: Float;
                realWid2 = frameData2.realWid;
                var realHei2: Float;
                realHei2 = frameData2.realHei;
                var23 = new h2d.col.IPoint();
                if (!link2.pivot.isUndefined && !link2.pivot.usingFactor) {
                    var23.x = -Std.int(link2.pivot.coordX + realX2);
                    var23.y = -Std.int(link2.pivot.coordY + realY2);
                } else {
                    if (!link2.pivot.isUndefined && link2.pivot.usingFactor) {
                        var23.x = -Std.int(realWid2 * link2.pivot.centerFactorX + realX2);
                        var23.y = -Std.int(realHei2 * link2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = link2.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = link2.rawTile.height;
                var23 = new h2d.col.IPoint();
                if (!link2.pivot.isUndefined && !link2.pivot.usingFactor) {
                    var23.x = -Std.int(link2.pivot.coordX);
                    var23.y = -Std.int(link2.pivot.coordY);
                } else {
                    if (!link2.pivot.isUndefined && link2.pivot.usingFactor) {
                        var23.x = -Std.int(rawTileWidth * link2.pivot.centerFactorX);
                        var23.y = -Std.int(rawTileHeight * link2.pivot.centerFactorY);
                    }
                }
            }
            link2.rawTile.dx = var23.x;
            link2.rawTile.dy = var23.y;
            fx2.itemAltarLinkDestroyed(linkX, linkY, link2.rawTile.width * this.link.scaleX);
            var link3: HSprite = this.link;
            if (link3 != null && link3.parent != null) {
                link3.parent.removeChild(link3);
            }
            this.link = null;
            var linkGlow2: HSprite = this.linkGlow;
            if (linkGlow2 != null && linkGlow2.parent != null) {
                linkGlow2.parent.removeChild(linkGlow2);
            }
            this.linkGlow = null;
            this._level.fx.customMask(6808827, 0.35, 0.04, 0.1, 0.15000000000000002, null);
        }
        super.removeAllLights(false);
        var var34: Null<Float> = 0.5;
        var var35: Null<Float> = cast 1;
        if (var35 == null) {
            var35 = 0.0;
        }
        if (var34 == null) {
            var34 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "steleWeaponOff", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var34, Float);
        pivot2.centerFactorY = cast(var35, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.off = hSprite;
        this._level.scroller.addChildAt(this.off, this.curLayer);
        var offNrmShader: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        (cast this.off.addShader(offNrmShader) : NormalMap);
        this.off.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.off, "MainProps");
        if (!isPicked) {
            this._level.fx.itemAltarDisabled(super.get_headX(), super.get_headY(), 16711680);
            var audioRecv = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playUIEvent((cast loader.loadCache("sfx/gpfeedback/daily_itemdisappear.wav", hxd.res.Sound) : hxd.res.Sound), null);
        } else {
            if (!this.item.hasTag("TierUpgrade")) {
                this._level.fx.itemAltarPicked(super.get_headX(), super.get_headY(), this.item, 33023);
            }
            for (is in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56468) : Array<en.inter.ItemAltar>)) {
                var var186: Int;
                if (this._level == null) {
                    var186 = -1;
                } else {
                    var var65: LevelMap;
                    if (this._level == null) {
                        var65 = null;
                    } else {
                        var65 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var var195: Int;
                    if (cx2 >= 0 && cx2 < var65.wid && cy2 >= 0 && cy2 < var65.hei) {
                        var195 = var65.cellToRoom[cx2 + cy2 * var65.wid];
                    } else {
                        var195 = -1;
                    }
                    var186 = var195;
                }
                var var200: Int;
                if (is._level == null) {
                    var200 = -1;
                } else {
                    var var202: LevelMap;
                    if (is._level == null) {
                        var202 = null;
                    } else {
                        var202 = is._level.map;
                    }
                    var isCx: Int;
                    isCx = is.cx;
                    var isCy: Int;
                    isCy = is.cy;
                    var var214: Int;
                    if (isCx >= 0 && isCx < var202.wid && isCy >= 0 && isCy < var202.hei) {
                        var214 = var202.cellToRoom[isCx + isCy * var202.wid];
                    } else {
                        var214 = -1;
                    }
                    var200 = var214;
                }
                if (var186 == var200 && is.cy == this.cy) {
                    is.disable(false);
                }
            }
        }
        this.minimapTracking();
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (!this.linked) {
            var var4: Array<en.inter.ItemAltar> = ([] : Array<en.inter.ItemAltar>);
            for (var14 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56468) : Array<en.inter.ItemAltar>)) {
                var var32: Int;
                if (this._level == null) {
                    var32 = -1;
                } else {
                    var var16: LevelMap;
                    if (this._level == null) {
                        var16 = null;
                    } else {
                        var16 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var var41: Int;
                    if (cx2 >= 0 && cx2 < var16.wid && cy2 >= 0 && cy2 < var16.hei) {
                        var41 = var16.cellToRoom[cx2 + cy2 * var16.wid];
                    } else {
                        var41 = -1;
                    }
                    var32 = var41;
                }
                var var46: Int;
                if (var14._level == null) {
                    var46 = -1;
                } else {
                    var var48: LevelMap;
                    if (var14._level == null) {
                        var48 = null;
                    } else {
                        var48 = var14._level.map;
                    }
                    var cx3: Int;
                    cx3 = var14.cx;
                    var cy3: Int;
                    cy3 = var14.cy;
                    var var60: Int;
                    if (cx3 >= 0 && cx3 < var48.wid && cy3 >= 0 && cy3 < var48.hei) {
                        var60 = var48.cellToRoom[cx3 + cy3 * var48.wid];
                    } else {
                        var60 = -1;
                    }
                    var46 = var60;
                }
                if (var32 == var46 && !var14.linked && var14.cy == this.cy) {
                    var4.push(var14);
                }
            }
            var all: Array<en.inter.ItemAltar> = var4;
            var var25: ((Dynamic, Dynamic) -> Int);
            var var79: Int;
            if (all.length == 1) {
                if (var4[0] == this) {
                    this.linked = true;
                } else {
                    if (((a, b) -> Reflect.compare(a.cx, b.cx)) == null) {
                        var25 = null;
                    } else {
                        var25 = (a, b) -> Reflect.compare(a.cx, b.cx);
                    }
                    var4.sort(var25);
                    var79 = var4.length - 1;
                    for (i in 0...var79) {
                        this.drawLink(all[i], all[i + 1]);
                    }
                }
            } else {
                if (((a, b) -> Reflect.compare(a.cx, b.cx)) == null) {
                    var25 = null;
                } else {
                    var25 = (a, b) -> Reflect.compare(a.cx, b.cx);
                }
                var4.sort(var25);
                var79 = var4.length - 1;
                for (i in 0...var79) {
                    this.drawLink(all[i], all[i + 1]);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var2: Bool;
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.numRecycling >= 0) {
            var2 = this._level.game.data.cgData.numRecycling > 0;
        } else {
            var var10: User;
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.game.user;
            }
            var2 = var10.itemMeta.canRecycle();
        }
        this.needsLongPress = var2;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            icon2.posChanged = true;
            icon2.x = (this.cx + this.xr) * 24.0;
            var icon3: Icon = this.icon;
            var var9: Float = super.get_headY() - 8.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 20.0) * 3.0;
            icon3.posChanged = true;
            icon3.y = var9;
        }
        if (this.isEnabled && !this.cd._hasSetF(610271232, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.itemUpgradeAura(this, this.icon.x, this.icon.y + 24.0, this.item);
        }
        if (this.link != null) {
            var var79: Float = 1.0 - this.offsetAlpha;
            var var89: Float = Math.cos(Std.int(pr.Game.ME.ftime) / 40.0) * this.offsetAlpha;
            this.link.alpha = this.linkGlow.alpha = var79 + var89;
        }
        if (this.off != null) {
            var off2: HSprite = this.off;
            off2.posChanged = true;
            off2.x = this.spr.x;
            off2.posChanged = true;
            off2.y = this.spr.y;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ItemAltar.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ItemAltar.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
        var var5: Int = (this.isEnabled ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var5;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("isEnabled");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ItemAltar.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.offsetAlpha = 0.4;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        this.isEnabled = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
