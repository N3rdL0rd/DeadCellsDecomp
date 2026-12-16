// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import ui.HUD;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import ui.Tooltip;
import ui.hud.MiniMap;
import ui.icon.Icon;
import tool.Cooldown.Weapon;
import en.Active;
class LegendaryAltar extends en.Interactive {
    public static var __eclids: Array<Int> = [14296, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.LegendaryAltar);

    public var item: tool.InventItem;
    public var locked: Bool;
    public var icon: Icon;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        var wantedDir: Int;
        var pf: Platform;
        var cx2: Int;
        var var37: Int;
        var pf2: Platform;
        var cx3: Int;
        var var52: Int;
        super(lvl, x, y);
        for (z in (cast pr.Level.inlineL41(lvl.entitiesByClass, 3929) : Array<en.inter.ZDoor>)) {
            if (z.get_pf() == super.get_pf() && z.cx + 1 >= this.cx && this.cx >= z.cx - 1) {
                wantedDir = (z.cx < this.cx ? 1 : -1);
                pf = super.get_pf();
                cx2 = this.cx;
                if (wantedDir == -1) {
                    var37 = cx2 - pf.left;
                } else {
                    var37 = pf.left + pf.wid - 1 - cx2;
                }
                if (var37 > 3) {
                    this.cx += 3 * wantedDir;
                } else {
                    pf2 = super.get_pf();
                    cx3 = this.cx;
                    if (-wantedDir == -1) {
                        var52 = cx3 - pf2.left;
                    } else {
                        var52 = pf2.left + pf2.wid - 1 - cx3;
                    }
                    if (var52 > 3) {
                        this.cx -= 3 * wantedDir;
                    }
                }
                break;
            }
        }
        this.hasGravity = false;
        this.activationPriority = 5.0;
        this.item = i;
        this.xr = 0.5;
        this.hei = 38.400000000000006;
        this.onScreenPadding = 720;
        this.locked = true;
        super.setAffectS(80, 99999.0);
    }

    public override function initGfx(): Void {
        var var4: Null<Int>;
        var var33: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var item3: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var131: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
        if (this.item == null) {
            var4 = Const.DP_ROOM_WALLS;
        } else {
            var4 = Const.DP_ROOM_MAIN_BACK;
        }
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var var20: String = "atlas/gameElements_n.png";
        super.initSprite(assetsGameElements, "steleLegendary", 0.5, cast 1, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        if (this.item != null) {
            super.createConfLight("LegendaryAltar").offY = -5.0;
        }
        if (this.item != null) {
            super.setGlowColor(16776036, 16746266, null, null);
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(var73):
                    var33 = var73;
                    var20 = var73;
                case Active(var74):
                    var33 = var74;
                    var20 = var74;
                case Talisman(var75):
                    var33 = var75;
                    var20 = var75;
                case BagItem(var76):
                    var33 = var76;
                    var20 = var76;
                case __D_Passive:
                    var20 = null;
                case Consumable(var78):
                    var33 = var78;
                    var20 = var78;
                case PreciousLoot(var79):
                    var33 = var79;
                    var20 = var79;
                case Meta(var80):
                    var33 = var80;
                    var20 = var80;
                case Perk(var81):
                    var33 = var81;
                    var20 = var81;
                case Skin(var82):
                    var33 = var82;
                    var20 = var82;
                case Head(var83):
                    var33 = var83;
                    var20 = var83;
                case Aspect(var84):
                    var33 = var84;
                    var20 = var84;
                case BossRushStatueUnlock(var85):
                    var33 = var85;
                    var20 = var85;
            }
            this.icon = Icon.createItemIcon(var20, null);
            this.icon.setCenterRatio(0.5, 0.5);
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem = Data.item;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam245):
                        var33 = enumParam245;
                    case Active(enumParam246):
                        var33 = enumParam246;
                    case Talisman(enumParam247):
                        var33 = enumParam247;
                    case BagItem(enumParam248):
                        var33 = enumParam248;
                    case __D_Passive:
                        var33 = null;
                    case Consumable(enumParam249):
                        var33 = enumParam249;
                    case PreciousLoot(enumParam250):
                        var33 = enumParam250;
                    case Meta(enumParam251):
                        var33 = enumParam251;
                    case Perk(enumParam252):
                        var33 = enumParam252;
                    case Skin(enumParam253):
                        var33 = enumParam253;
                    case Head(enumParam254):
                        var33 = enumParam254;
                    case Aspect(enumParam255):
                        var33 = enumParam255;
                    case BossRushStatueUnlock(enumParam256):
                        var33 = enumParam256;
                }
                item4._itemData = dataItem.byId.get(var33);
            }
            var var104: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item4._itemData;
            if (var104.group != 4 && var104.group != 5 && var104.group != 6) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item3.kind;
                    switch (kind3) {
                        case Weapon(enumParam257):
                            var33 = enumParam257;
                        case Active(enumParam258):
                            var33 = enumParam258;
                        case Talisman(enumParam259):
                            var33 = enumParam259;
                        case BagItem(enumParam260):
                            var33 = enumParam260;
                        case __D_Passive:
                            var33 = null;
                        case Consumable(enumParam261):
                            var33 = enumParam261;
                        case PreciousLoot(enumParam262):
                            var33 = enumParam262;
                        case Meta(enumParam263):
                            var33 = enumParam263;
                        case Perk(enumParam264):
                            var33 = enumParam264;
                        case Skin(enumParam265):
                            var33 = enumParam265;
                        case Head(enumParam266):
                            var33 = enumParam266;
                        case Aspect(enumParam267):
                            var33 = enumParam267;
                        case BossRushStatueUnlock(enumParam268):
                            var33 = enumParam268;
                    }
                    item3._itemData = dataItem2.byId.get(var33);
                }
                var131 = item3._itemData;
                var45 = var131.group == 0 || var131.group == 1 || var131.group == 2 || var131.group == 3;
            } else {
                var45 = true;
            }
            if (!var45) {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam269):
                            var33 = enumParam269;
                        case Active(enumParam270):
                            var33 = enumParam270;
                        case Talisman(enumParam271):
                            var33 = enumParam271;
                        case BagItem(enumParam272):
                            var33 = enumParam272;
                        case __D_Passive:
                            var33 = null;
                        case Consumable(enumParam273):
                            var33 = enumParam273;
                        case PreciousLoot(enumParam274):
                            var33 = enumParam274;
                        case Meta(enumParam275):
                            var33 = enumParam275;
                        case Perk(enumParam276):
                            var33 = enumParam276;
                        case Skin(enumParam277):
                            var33 = enumParam277;
                        case Head(enumParam278):
                            var33 = enumParam278;
                        case Aspect(enumParam279):
                            var33 = enumParam279;
                        case BossRushStatueUnlock(enumParam280):
                            var33 = enumParam280;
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
                            bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectleech", 0, (null : libs.heaps.slib.TileFlipMode)), null);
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
        } else {
            super.setGlowColor(12648734, 6096448, null, null);
        }
    }

    public override function minimapTracking(): Void {
        var var12: String = "";
        var var10: h2d.Tile = cast null;
        super.minimapTracking();
        if (this.item != null) {
            var minimap2: MiniMap = HUD.ME.minimap;
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(var9):
                    var12 = var9;
                    var10 = Assets.getItem(var9);
                case Active(var18):
                    var12 = var18;
                    var10 = Assets.getItem(var18);
                case Talisman(var20):
                    var12 = var20;
                    var10 = Assets.getItem(var20);
                case BagItem(var22):
                    var12 = var22;
                    var10 = Assets.getItem(var22);
                case __D_Passive:
                    var10 = null;
                case Consumable(var25):
                    var12 = var25;
                    var10 = Assets.getItem(var25);
                case PreciousLoot(var27):
                    var12 = var27;
                    var10 = Assets.getItem(var27);
                case Meta(var29):
                    var12 = var29;
                    var10 = Assets.getItem(var29);
                case Perk(var31):
                    var12 = var31;
                    var10 = Assets.getItem(var31);
                case Skin(var33):
                    var12 = var33;
                    var10 = Assets.getItem(var33);
                case Head(var35):
                    var12 = var35;
                    var10 = Assets.getItem(var35);
                case Aspect(var37):
                    var12 = var37;
                    var10 = Assets.getItem(var37);
                case BossRushStatueUnlock(var39):
                    var12 = var39;
                    var10 = Assets.getItem(var39);
            }
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam61):
                    var12 = enumParam61;
                case Active(enumParam62):
                    var12 = enumParam62;
                case Talisman(enumParam63):
                    var12 = enumParam63;
                case BagItem(enumParam64):
                    var12 = enumParam64;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam65):
                    var12 = enumParam65;
                case PreciousLoot(enumParam66):
                    var12 = enumParam66;
                case Meta(enumParam67):
                    var12 = enumParam67;
                case Perk(enumParam68):
                    var12 = enumParam68;
                case Skin(enumParam69):
                    var12 = enumParam69;
                case Head(enumParam70):
                    var12 = enumParam70;
                case Aspect(enumParam71):
                    var12 = enumParam71;
                case BossRushStatueUnlock(enumParam72):
                    var12 = enumParam72;
            }
            minimap2.track(this, null, null, null, null, var10, null, var12);
        } else {
            HUD.ME.minimap.stopTracking(this);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.icon != null) {
            this.icon.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function onFocus(): Void {
        var var8: Null<Int>;
        super.onFocus();
        if (this.item != null && !this.locked) {
            var e: Tooltip = super.createLargeTip(null);
            e.set_uMaxWid(200.0);
            e.clampInScreen = true;
            var item2: tool.InventItem = this.item;
            if (this.item.canBeSold(null) && !this._level.game.isScoring()) {
                var8 = this.item.getSellValue(null);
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
        var var5: LevelMap;
        var var70: LevelMap;
        var byCx: Int;
        var var72: Int;
        var byYr: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var96: LevelMap;
        var var98: Int;
        var var99: Int;
        var var114: Bool;
        var var24: Null<Int>;
        var var25: Entity;
        var var29: Bool;
        var var117: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var149: Bool;
        var var190: Int;
        var var191: Int;
        var var192: Int;
        var var37: Int;
        var var194: LevelMap;
        var var227: LevelMap;
        var var42: Bool;
        var var281: LevelMap;
        var var283: Int;
        var var286: Int;
        var var45: Bool;
        var var46: SpotFlags;
        var var291: Int;
        var var297: LevelMap;
        var var22: LevelMap;
        var var49: Bool;
        var var388: LevelMap;
        var var390: Int;
        var var393: Int;
        var var50: Bool;
        var var398: SpotFlags;
        var var402: Int;
        var var407: Bool;
        var var410: Int;
        var var411: Int;
        var var413: Int;
        var var415: Int;
        var var416: Bool;
        var var417: Int;
        var var418: Int;
        var var419: Int;
        var var420: Int;
        var var422: Int;
        var var426: Int;
        var var54: Int;
        var var55: Int;
        var var427: Bool;
        var var57: Int;
        var var430: LevelMap;
        var wid2: Int;
        var var449: Bool;
        var wid3: Int;
        var var463: LevelMap;
        var var63: Bool;
        var var517: LevelMap;
        var var519: Int;
        var wid4: Int;
        var var522: Int;
        var var65: Bool;
        var var527: SpotFlags;
        var var531: Int;
        var var537: Int;
        var var543: Int;
        var var546: LevelMap;
        var wid5: Int;
        var var568: Bool;
        var wid6: Int;
        var var582: LevelMap;
        var var637: Bool;
        var var639: LevelMap;
        var var641: Int;
        var wid7: Int;
        var var644: Int;
        var var647: Bool;
        var var650: SpotFlags;
        var var654: Int;
        var var660: Int;
        var var664: Int;
        var var665: Int;
        var var666: Int;
        var var667: Int;
        var var66: ((Int, Int) -> Bool);
        var var671: Int;
        var var672: Int;
        var var674: Int;
        var var676: Int;
        var var677: Bool;
        var var678: Int;
        var var679: Int;
        var var680: Int;
        var var681: Int;
        var var685: Int;
        var var689: Int;
        var var690: Int;
        var var691: Int;
        var var692: Bool;
        var var695: Int;
        var var699: Int;
        var var705: Int;
        var var709: Int;
        var var714: LevelMap;
        var var727: Int;
        if (super.canBeActivated(by) && this.item != null) {
            if (by._level != null) {
                if (by._level == null) {
                    var5 = null;
                } else {
                    var5 = by._level.map;
                }
                if (var5 != null) {
                    if (by._level == null) {
                        var70 = null;
                    } else {
                        var70 = by._level.map;
                    }
                    byCx = by.cx;
                    var72 = by.cy + 1;
                    if (byCx < 0 || byCx >= var70.wid || var72 < 0 || var72 >= var70.hei || var70.collisions[byCx + var72 * var70.wid] & 1 != 0) {
                        byYr = by.yr;
                        if (by._level == null) {
                            var10 = null;
                        } else {
                            var10 = by._level.map;
                        }
                        groundYr = var10.getGroundYr(by.cx, by.cy, by.xr, by.yr);
                        if (byYr >= groundYr && by.dy == 0.0) {
                            var20 = true;
                        } else {
                            if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                                if (by._level == null) {
                                    var96 = null;
                                } else {
                                    var96 = by._level.map;
                                }
                                var98 = by.cx;
                                var99 = by.cy;
                                var20 = var98 >= 0 && var98 < var96.wid && var99 >= 0 && var99 < var96.hei && var96.collisions[var98 + var99 * var96.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        }
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                var96 = null;
                            } else {
                                var96 = by._level.map;
                            }
                            var98 = by.cx;
                            var99 = by.cy;
                            var20 = var98 >= 0 && var98 < var96.wid && var99 >= 0 && var99 < var96.hei && var96.collisions[var98 + var99 * var96.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    var20 = false;
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20) {
            var114 = false;
            var24 = null;
            var25 = by;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var29 = false;
            } else {
                if (by._level == null) {
                    var117 = null;
                } else {
                    var117 = by._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                var29 = cx2 < 0 || cx2 >= var117.wid || cy2 < 0 || cy2 >= var117.hei || var117.collisions[cx2 + cy2 * var117.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var29) {
            var149 = by.sightCheckCase(this.cx - 1, this.cy, false, null) || by.sightCheckCase(this.cx + 1, this.cy, false, null);
        } else {
            var var158: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
            var var169: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
            var var178: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var189: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            if (var24 != null) {
                var190 = var158;
                var191 = var169;
                var192 = var178;
                var37 = var189;
                if (by._level == null) {
                    var194 = null;
                } else {
                    var194 = by._level.map;
                }
                if (var158 >= 0 && var158 < var194.wid && var169 >= 0 && var169 < var194.hei) {
                    if (var158 < 0 || var158 >= var194.wid || var169 < 0 || var169 >= var194.hei || var194.collisions[var158 + var169 * var194.wid] & 1 != 0 && var194.collisions[var158 + var169 * var194.wid] & 4 == 0) {
                        if (var114) {
                            if (by._level == null) {
                                var227 = null;
                            } else {
                                var227 = by._level.map;
                            }
                            if (var158 >= 0 && var158 < var227.wid && var169 >= 0 && var169 < var227.hei) {
                                if (var227.collisions[var158 + var169 * var227.wid] & 8 != 0) {
                                    if (var158 < 0 || var158 >= var227.wid || var169 + 1 < 0 || var169 + 1 >= var227.hei || var227.collisions[var158 + (var169 + 1) * var227.wid] & 1 != 0) {
                                        var42 = var158 >= 0 && var158 < var227.wid && var169 - 1 >= 0 && var169 - 1 < var227.hei && var227.collisions[var158 + (var169 - 1) * var227.wid] & 512 != 0;
                                    } else {
                                        var42 = true;
                                    }
                                } else {
                                    var42 = false;
                                }
                            } else {
                                var42 = false;
                            }
                        } else {
                            var42 = false;
                        }
                    } else {
                        var42 = true;
                    }
                } else {
                    if (var114) {
                        if (by._level == null) {
                            var227 = null;
                        } else {
                            var227 = by._level.map;
                        }
                        if (var158 >= 0 && var158 < var227.wid && var169 >= 0 && var169 < var227.hei) {
                            if (var227.collisions[var158 + var169 * var227.wid] & 8 != 0) {
                                if (var158 < 0 || var158 >= var227.wid || var169 + 1 < 0 || var169 + 1 >= var227.hei || var227.collisions[var158 + (var169 + 1) * var227.wid] & 1 != 0) {
                                    var42 = var158 >= 0 && var158 < var227.wid && var169 - 1 >= 0 && var169 - 1 < var227.hei && var227.collisions[var158 + (var169 - 1) * var227.wid] & 512 != 0;
                                } else {
                                    var42 = true;
                                }
                            } else {
                                var42 = false;
                            }
                        } else {
                            var42 = false;
                        }
                    } else {
                        var42 = false;
                    }
                }
                if (!var42) {
                    if (by._level == null) {
                        var281 = null;
                    } else {
                        var281 = by._level.map;
                    }
                    var283 = cast(var24, Int);
                    var286 = var158 + var169 * var281.wid;
                    if (var286 >= var281.fastSpots.length) {
                        var45 = false;
                    } else {
                        var46 = var281.fastSpots[var286];
                        if (var46 != null) {
                            if (var283 > 31) {
                                var291 = var46.high;
                            } else {
                                var291 = var46.low;
                            }
                            var45 = var291 & 1 << var283 != 0;
                        } else {
                            var45 = false;
                        }
                    }
                } else {
                    var45 = true;
                }
                if (var45) {
                    if (by._level == null) {
                        var297 = null;
                    } else {
                        var297 = by._level.map;
                    }
                    if (var178 >= 0 && var178 < var297.wid && var189 >= 0 && var189 < var297.hei) {
                        if (var178 < 0 || var178 >= var297.wid || var189 < 0 || var189 >= var297.hei || var297.collisions[var178 + var189 * var297.wid] & 1 != 0 && var297.collisions[var178 + var189 * var297.wid] & 4 == 0) {
                            if (var114) {
                                if (by._level == null) {
                                    var22 = null;
                                } else {
                                    var22 = by._level.map;
                                }
                                if (var178 >= 0 && var178 < var22.wid && var189 >= 0 && var189 < var22.hei) {
                                    if (var22.collisions[var178 + var189 * var22.wid] & 8 != 0) {
                                        if (var178 < 0 || var178 >= var22.wid || var189 + 1 < 0 || var189 + 1 >= var22.hei || var22.collisions[var178 + (var189 + 1) * var22.wid] & 1 != 0) {
                                            var49 = var178 >= 0 && var178 < var22.wid && var189 - 1 >= 0 && var189 - 1 < var22.hei && var22.collisions[var178 + (var189 - 1) * var22.wid] & 512 != 0;
                                        } else {
                                            var49 = true;
                                        }
                                    } else {
                                        var49 = false;
                                    }
                                } else {
                                    var49 = false;
                                }
                            } else {
                                var49 = false;
                            }
                        } else {
                            var49 = true;
                        }
                    } else {
                        if (var114) {
                            if (by._level == null) {
                                var22 = null;
                            } else {
                                var22 = by._level.map;
                            }
                            if (var178 >= 0 && var178 < var22.wid && var189 >= 0 && var189 < var22.hei) {
                                if (var22.collisions[var178 + var189 * var22.wid] & 8 != 0) {
                                    if (var178 < 0 || var178 >= var22.wid || var189 + 1 < 0 || var189 + 1 >= var22.hei || var22.collisions[var178 + (var189 + 1) * var22.wid] & 1 != 0) {
                                        var49 = var178 >= 0 && var178 < var22.wid && var189 - 1 >= 0 && var189 - 1 < var22.hei && var22.collisions[var178 + (var189 - 1) * var22.wid] & 512 != 0;
                                    } else {
                                        var49 = true;
                                    }
                                } else {
                                    var49 = false;
                                }
                            } else {
                                var49 = false;
                            }
                        } else {
                            var49 = false;
                        }
                    }
                    if (!var49) {
                        if (by._level == null) {
                            var388 = null;
                        } else {
                            var388 = by._level.map;
                        }
                        var390 = cast(var24, Int);
                        var393 = var178 + var189 * var388.wid;
                        if (var393 >= var388.fastSpots.length) {
                            var50 = false;
                        } else {
                            var398 = var388.fastSpots[var393];
                            if (var398 != null) {
                                if (var390 > 31) {
                                    var402 = var398.high;
                                } else {
                                    var402 = var398.low;
                                }
                                var50 = var402 & 1 << var390 != 0;
                            } else {
                                var50 = false;
                            }
                        }
                    } else {
                        var50 = true;
                    }
                    var407 = !var50;
                } else {
                    var407 = true;
                }
                if (var407) {
                    var149 = false;
                } else {
                    var410 = var189 - var169;
                    var411 = var178 - var158;
                    var413 = (var410 < 0 ? -var410 : var410);
                    var415 = (var411 < 0 ? -var411 : var411);
                    var416 = var413 > var415;
                    if (var413 > var415) {
                        var190 = var169;
                        var191 = var158;
                        var192 = var189;
                        var37 = var178;
                    }
                    if (var192 < var190) {
                        var417 = var190;
                        var190 = var192;
                        var192 = var417;
                        var418 = var191;
                        var191 = var37;
                        var37 = var418;
                    }
                    var419 = var192 - var190;
                    var420 = var37 - var191;
                    var422 = Math.floor((var37 - var191 < 0 ? -var420 : var420));
                    var426 = Math.floor(var419 / 2.0);
                    var54 = var191;
                    var55 = (var191 < var37 ? 1 : -1);
                    var427 = true;
                    if (var416) {
                        var57 = var192 + 1;
                        for (var428 in var190...var57) {
                            if (var25._level == null) {
                                var430 = null;
                            } else {
                                var430 = var25._level.map;
                            }
                            if (var54 >= 0 && var54 < var430.wid && var428 >= 0 && var428 < var430.hei) {
                                if (var54 >= 0 && var54 < var430.wid && var428 >= 0 && var428 < var430.hei) {
                                    wid2 = var430.wid;
                                    var449 = var430.collisions[var54 + var428 * var430.wid] & 1 != 0;
                                } else {
                                    var449 = true;
                                }
                                if (var449) {
                                    wid3 = var430.wid;
                                    if (var430.collisions[var54 + var428 * var430.wid] & 4 == 0) {
                                        if (var114) {
                                            if (var25._level == null) {
                                                var463 = null;
                                            } else {
                                                var463 = var25._level.map;
                                            }
                                            if (var54 >= 0 && var54 < var463.wid && var428 >= 0 && var428 < var463.hei) {
                                                if (var463.collisions[var54 + var428 * var463.wid] & 8 != 0) {
                                                    if (var54 < 0 || var54 >= var463.wid || var428 + 1 < 0 || var428 + 1 >= var463.hei || var463.collisions[var54 + (var428 + 1) * var463.wid] & 1 != 0) {
                                                        var63 = var54 >= 0 && var54 < var463.wid && var428 - 1 >= 0 && var428 - 1 < var463.hei && var463.collisions[var54 + (var428 - 1) * var463.wid] & 512 != 0;
                                                    } else {
                                                        var63 = true;
                                                    }
                                                } else {
                                                    var63 = false;
                                                }
                                            } else {
                                                var63 = false;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    } else {
                                        var63 = true;
                                    }
                                } else {
                                    var63 = true;
                                }
                            } else {
                                if (var114) {
                                    if (var25._level == null) {
                                        var463 = null;
                                    } else {
                                        var463 = var25._level.map;
                                    }
                                    if (var54 >= 0 && var54 < var463.wid && var428 >= 0 && var428 < var463.hei) {
                                        if (var463.collisions[var54 + var428 * var463.wid] & 8 != 0) {
                                            if (var54 < 0 || var54 >= var463.wid || var428 + 1 < 0 || var428 + 1 >= var463.hei || var463.collisions[var54 + (var428 + 1) * var463.wid] & 1 != 0) {
                                                var63 = var54 >= 0 && var54 < var463.wid && var428 - 1 >= 0 && var428 - 1 < var463.hei && var463.collisions[var54 + (var428 - 1) * var463.wid] & 512 != 0;
                                            } else {
                                                var63 = true;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    } else {
                                        var63 = false;
                                    }
                                } else {
                                    var63 = false;
                                }
                            }
                            if (!var63) {
                                if (var25._level == null) {
                                    var517 = null;
                                } else {
                                    var517 = var25._level.map;
                                }
                                var519 = cast(var24, Int);
                                wid4 = var517.wid;
                                var522 = var54 + var428 * var517.wid;
                                if (var522 >= var517.fastSpots.length) {
                                    var65 = false;
                                } else {
                                    var527 = var517.fastSpots[var522];
                                    if (var527 != null) {
                                        if (var519 > 31) {
                                            var531 = var527.high;
                                        } else {
                                            var531 = var527.low;
                                        }
                                        var65 = var531 & 1 << var519 != 0;
                                    } else {
                                        var65 = false;
                                    }
                                }
                            } else {
                                var65 = true;
                            }
                            if (!var65) {
                                var427 = false;
                                break;
                            }
                            var537 = var426 - var422;
                            var426 = var537;
                            if (var537 < 0) {
                                var54 += var55;
                                var426 += var419;
                            }
                        }
                    } else {
                        var543 = var192 + 1;
                        for (var544 in var190...var543) {
                            if (var25._level == null) {
                                var546 = null;
                            } else {
                                var546 = var25._level.map;
                            }
                            if (var544 >= 0 && var544 < var546.wid && var54 >= 0 && var54 < var546.hei) {
                                if (var544 >= 0 && var544 < var546.wid && var54 >= 0 && var54 < var546.hei) {
                                    wid5 = var546.wid;
                                    var568 = var546.collisions[var544 + var54 * var546.wid] & 1 != 0;
                                } else {
                                    var568 = true;
                                }
                                if (var568) {
                                    wid6 = var546.wid;
                                    if (var546.collisions[var544 + var54 * var546.wid] & 4 == 0) {
                                        if (var114) {
                                            if (var25._level == null) {
                                                var582 = null;
                                            } else {
                                                var582 = var25._level.map;
                                            }
                                            if (var544 >= 0 && var544 < var582.wid && var54 >= 0 && var54 < var582.hei) {
                                                if (var582.collisions[var544 + var54 * var582.wid] & 8 != 0) {
                                                    if (var544 < 0 || var544 >= var582.wid || var54 + 1 < 0 || var54 + 1 >= var582.hei || var582.collisions[var544 + (var54 + 1) * var582.wid] & 1 != 0) {
                                                        var637 = var544 >= 0 && var544 < var582.wid && var54 - 1 >= 0 && var54 - 1 < var582.hei && var582.collisions[var544 + (var54 - 1) * var582.wid] & 512 != 0;
                                                    } else {
                                                        var637 = true;
                                                    }
                                                } else {
                                                    var637 = false;
                                                }
                                            } else {
                                                var637 = false;
                                            }
                                        } else {
                                            var637 = false;
                                        }
                                    } else {
                                        var637 = true;
                                    }
                                } else {
                                    var637 = true;
                                }
                            } else {
                                if (var114) {
                                    if (var25._level == null) {
                                        var582 = null;
                                    } else {
                                        var582 = var25._level.map;
                                    }
                                    if (var544 >= 0 && var544 < var582.wid && var54 >= 0 && var54 < var582.hei) {
                                        if (var582.collisions[var544 + var54 * var582.wid] & 8 != 0) {
                                            if (var544 < 0 || var544 >= var582.wid || var54 + 1 < 0 || var54 + 1 >= var582.hei || var582.collisions[var544 + (var54 + 1) * var582.wid] & 1 != 0) {
                                                var637 = var544 >= 0 && var544 < var582.wid && var54 - 1 >= 0 && var54 - 1 < var582.hei && var582.collisions[var544 + (var54 - 1) * var582.wid] & 512 != 0;
                                            } else {
                                                var637 = true;
                                            }
                                        } else {
                                            var637 = false;
                                        }
                                    } else {
                                        var637 = false;
                                    }
                                } else {
                                    var637 = false;
                                }
                            }
                            if (!var637) {
                                if (var25._level == null) {
                                    var639 = null;
                                } else {
                                    var639 = var25._level.map;
                                }
                                var641 = cast(var24, Int);
                                wid7 = var639.wid;
                                var644 = var544 + var54 * var639.wid;
                                if (var644 >= var639.fastSpots.length) {
                                    var647 = false;
                                } else {
                                    var650 = var639.fastSpots[var644];
                                    if (var650 != null) {
                                        if (var641 > 31) {
                                            var654 = var650.high;
                                        } else {
                                            var654 = var650.low;
                                        }
                                        var647 = var654 & 1 << var641 != 0;
                                    } else {
                                        var647 = false;
                                    }
                                }
                            } else {
                                var647 = true;
                            }
                            if (!var647) {
                                var427 = false;
                                break;
                            }
                            var660 = var426 - var422;
                            var426 = var660;
                            if (var660 < 0) {
                                var54 += var55;
                                var426 += var419;
                            }
                        }
                    }
                    var149 = var427;
                }
            } else {
                var664 = var158;
                var665 = var169;
                var666 = var178;
                var667 = var189;
                if (var114) {
                    var66 = by.isPositionEmptyWithoutOneWay;
                } else {
                    var66 = by.isPositionEmpty;
                }
                if (var66(var158, var169) && var66(var178, var189)) {
                    var671 = var189 - var169;
                    var672 = var178 - var158;
                    var674 = (var671 < 0 ? -var671 : var671);
                    var676 = (var672 < 0 ? -var672 : var672);
                    var677 = var674 > var676;
                    if (var674 > var676) {
                        var664 = var169;
                        var665 = var158;
                        var666 = var189;
                        var667 = var178;
                    }
                    if (var666 < var664) {
                        var678 = var664;
                        var664 = var666;
                        var666 = var678;
                        var679 = var665;
                        var665 = var667;
                        var667 = var679;
                    }
                    var680 = var666 - var664;
                    var681 = var667 - var665;
                    var685 = Math.floor((var667 - var665 < 0 ? -var681 : var681));
                    var689 = Math.floor(var680 / 2.0);
                    var690 = var665;
                    var691 = (var665 < var667 ? 1 : -1);
                    var692 = true;
                    if (var677) {
                        var695 = var666 + 1;
                        for (var696 in var664...var695) {
                            if (!var66(var690, var696)) {
                                var692 = false;
                                break;
                            }
                            var699 = var689 - var685;
                            var689 = var699;
                            if (var699 < 0) {
                                var690 += var691;
                                var689 += var680;
                            }
                        }
                    } else {
                        var705 = var666 + 1;
                        for (var706 in var664...var705) {
                            if (!var66(var706, var690)) {
                                var692 = false;
                                break;
                            }
                            var709 = var689 - var685;
                            var689 = var709;
                            if (var709 < 0) {
                                var690 += var691;
                                var689 += var680;
                            }
                        }
                    }
                    var149 = var692;
                } else {
                    var149 = false;
                }
            }
        }
        if (!var149) {
            if (this._level == null) {
                var714 = null;
            } else {
                var714 = this._level.map;
            }
        } else {
            return true;
        }
        var cx3: Int = this.cx;
        var cy3: Int = this.cy;
        if (cx3 >= 0 && cx3 < var714.wid && cy3 >= 0 && cy3 < var714.hei) {
            var727 = var714.collisions[cx3 + cy3 * var714.wid];
        } else {
            return true;
        }
        return var727 & 1 != 0;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var _createMoney: ((Int) -> Void);
        var v: Int;
        var stacks: Int;
        var var70: Float;
        var stack: Int;
        var var35: Int;
        var var77: Int;
        super.onActivate(by, lp);
        if (this.item == null) {
            return;
        }
        if (this.locked) {
            super.popError(GetText.inlineL113(Lang.t, "Eliminez les ennemis proches d'abord", null), null);
            return;
        }
        if (lp) {
            if (this.item.canBeSold(null) && !this._level.game.isScoring()) {
                var audioRecv1 = this._level.lAudio;
                var loader1: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv1.playEvent((cast loader1.loadCache("sfx/inter/pick_sell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
                this._level.fx.itemSold((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                _createMoney = (this_) -> {
        var e: en.Loot = en.Loot.create(LootType.MoneyGem(this_), this._level, this.cx, this.cy);
        e.allocateTo(by);
        e.dx = (0.03 + Math.random() * 0.12) * (Std.random(2) * 2 - 1);
        e.dy = -(0.2 + Math.random() * 0.39999999999999997);
        return;
    };
                v = this.item.getSellValue(null);
                super.popText(Lang.t.get("+::n:: {iconCoin@img}", { _n: v }), 16760576);
                stacks = (v < 6 ? v : 6);
                var70 = v / stacks;
                stack = Const.getIdealMobTier(Std.int((var70 > 0.0 ? var70 + 0.5 : (var70 < 0.0 ? var70 - 0.5 : 0.0))));
                while (v > 0) {
                    if (v < stack) {
                        var35 = v;
                    } else {
                        var35 = stack;
                    }
                    _createMoney(var35);
                    var77 = v - stack;
                    v = var77;
                    if (var77 <= 0) {
                        break;
                    }
                }
                by.onItemRecycling(this.item);
                this.onPick();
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

    public function onPick(): Void {
        var var39: Int;
        var var17: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var48: Int;
        var var53: Int;
        var var55: LevelMap;
        var isCx: Int;
        var isCy: Int;
        var var67: Int;
        if (this.item == null) {
            return;
        }
        if (!this.item.hasTag("TierUpgrade")) {
            this._level.fx.itemAltarPicked(super.get_headX(), super.get_headY(), this.item, 16760576);
        }
        for (is in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56468) : Array<en.inter.ItemAltar>)) {
            if (this._level == null) {
                var39 = -1;
            } else {
                if (this._level == null) {
                    var17 = null;
                } else {
                    var17 = this._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                if (cx2 >= 0 && cx2 < var17.wid && cy2 >= 0 && cy2 < var17.hei) {
                    var48 = var17.cellToRoom[cx2 + cy2 * var17.wid];
                } else {
                    var48 = -1;
                }
                var39 = var48;
            }
            if (is._level == null) {
                var53 = -1;
            } else {
                if (is._level == null) {
                    var55 = null;
                } else {
                    var55 = is._level.map;
                }
                isCx = is.cx;
                isCy = is.cy;
                if (isCx >= 0 && isCx < var55.wid && isCy >= 0 && isCy < var55.hei) {
                    var67 = var55.cellToRoom[isCx + isCy * var55.wid];
                } else {
                    var67 = -1;
                }
                var53 = var67;
            }
            if (var39 == var53) {
                is.disable(false);
            }
        }
        super.setGlowColor(7405585, 0, null, null);
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            if (icon2 != null && icon2.parent != null) {
                icon2.parent.removeChild(icon2);
            }
            this.icon = null;
        }
        this.setDepth(Const.DP_ROOM_WALLS);
        this.item = null;
        super.removeAllLights(false);
        this.minimapTracking();
    }

    public override function postUpdate(): Void {
        var var16: Bool;
        var var52: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var24: Bool;
        var var84: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var122: Bool;
        var var127: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var148: Bool;
        super.postUpdate();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            icon2.posChanged = true;
            icon2.x = (this.cx + this.xr) * 24.0;
            var icon3: Icon = this.icon;
            var var9: Float = super.get_headY() - 8.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 20.0);
            icon3.posChanged = true;
            icon3.y = var9;
            this.icon.alpha = (this.locked ? 0.5 : 1.0);
        }
        if (this.item != null && !this.locked) {
            var cd2: tool.Cooldown = this.cd;
            var var45: Float = 0.09 * this.cd.baseFps;
            if (cd2.fastCheck.exists(608174080)) {
                var16 = true;
            } else {
                var52 = Math.ffloor(var45 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(608174080);
                if (get2 == null || !(var52 < get2.frames) || !false) {
                    if (var52 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var52;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(608174080, var52);
                            cd2.fastCheck.set(608174080, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var16 = false;
            }
            if (!var16) {
                this._level.fx.itemTierAura(this.icon.x, this.icon.y, this.item);
            }
            var cd3: tool.Cooldown = this.cd;
            var var76: Float = 0.03 * this.cd.baseFps;
            if (cd3.fastCheck.exists(610271232)) {
                var24 = true;
            } else {
                var84 = Math.ffloor(var76 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(610271232);
                if (get3 == null || !(var84 < get3.frames) || !false) {
                    if (var84 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var84;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(610271232, var84);
                            cd3.fastCheck.set(610271232, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var24 = false;
            }
            if (!var24) {
                this._level.fx.itemUpgradeAura(this, this.icon.x, this.icon.y + 24.0, this.item);
            }
        }
        if (this.locked) {
            var cd4: tool.Cooldown = this.cd;
            var var118: Float = 0.06 * this.cd.baseFps;
            if (cd4.fastCheck.exists(612368384)) {
                var122 = true;
            } else {
                var127 = Math.ffloor(var118 * 1000.0) / 1000.0;
                get4 = cd4.fastCheck.get(612368384);
                if (get4 == null || !(var127 < get4.frames) || !false) {
                    if (var127 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var127;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(612368384, var127);
                            cd4.fastCheck.set(612368384, cdInst3);
                            cd4.cdList.push(cdInst3);
                        }
                    }
                }
                var122 = false;
            }
            var148 = !var122;
        } else {
            var148 = false;
        }
        if (var148) {
            this._level.fx.legendaryAltarBubble(super.get_headX(), super.get_headY() - 8.0, 16641932, 24.0);
        }
    }

    public override function fixedUpdate(): Void {
        var var2: Bool;
        var var10: User;
        var var17: Bool;
        var var18: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var69: Bool;
        var var89: Float;
        var var96: Float;
        var var109: Float;
        var var113: Bool;
        var fx2: Fx;
        var headX: Float;
        super.fixedUpdate();
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.numRecycling >= 0) {
            var2 = this._level.game.data.cgData.numRecycling > 0;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.game.user;
            }
            var2 = var10.itemMeta.canRecycle();
        }
        this.needsLongPress = var2;
        if (this.item != null) {
            var cd2: tool.Cooldown = this.cd;
            var var51: Float = 0.12 * this.cd.baseFps;
            if (cd2.fastCheck.exists(614465536)) {
                var17 = true;
            } else {
                var18 = Math.ffloor(var51 * 1000.0);
                var18 /= 1000.0;
                get2 = cd2.fastCheck.get(614465536);
                if (get2 == null || !(var18 < get2.frames) || !false) {
                    if (var18 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var18;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(614465536, var18);
                            cd2.fastCheck.set(614465536, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var17 = false;
            }
            var69 = !var17;
        } else {
            var69 = false;
        }
        if (var69) {
            this.locked = false;
            var d2: Float = cast 14;
            d2 *= d2;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                if (e.life > 0 && !e.destroyed && Std.is(e, en.Mob) && !e.elite && e._team == this._level.teamMob && !e.hidden) {
                    if (e == null) {
                        var89 = 99999.0;
                    } else {
                        var96 = this.cx + this.xr - (e.cx + e.xr);
                        var109 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var89 = var96 * var96 + var109 * var109;
                    }
                    var113 = var89 <= d2;
                } else {
                    var113 = false;
                }
                if (var113) {
                    this.locked = true;
                    fx2 = this._level.fx;
                    headX = super.get_headX();
                    var18 = super.get_headY();
                    var18 -= 8.0;
                    fx2.legendaryAltarLink(headX, var18, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, Math.random() * 0.2, 15695888, 2107752);
                    e.setAffectS(120, 0.4, 0.33, null);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.LegendaryAltar.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.LegendaryAltar.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
        var var5: Int = (this.locked ? 1 : 0);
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
        schema.fieldsNames.push("locked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.LegendaryAltar.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        this.locked = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
