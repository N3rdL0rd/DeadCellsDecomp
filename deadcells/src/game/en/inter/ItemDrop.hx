// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.HUD;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import ui.Tooltip;
import ui.hud.MiniMap;
import ui.icon.Icon;

class ItemDrop extends en.Interactive {
    public static var __eclids: Array<Int> = [21201, 47977, 38538];

    @:s public var deinterlaceBumpStrength: Float = 0.25;
    @:s public var item: tool.InventItem;
    @:s public var isNew: Bool;
    @:s public var inArmory: Bool;
    @:s public var floating: Bool;
    @:s public var floatCpt: Float;
    @:s public var landed: Bool = false;
    @:s public var dr: Float = 0.0;
    @:s public var rspd: Float;
    @:s public var dxAfterFloat: Null<Float>;
    @:s public var dyAfterFloat: Null<Float>;
    @:s public var allowSale: Bool;
    @:s public var wasHidden: Bool;
    @:s public var pickLocked: Bool;
    @:s public var pickOnTouch: Bool = false;
    @:s public var midFx: Bool;
    @:s public var longPressPickup: Bool = false;
    public var icon: Icon;
    public var lockIcon: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, isNew: Bool, inArmory: Bool = false) {
        var enumParam: String;
        var str: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var highActivationPriority: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var flag: Bool;
        var flag2: Bool;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var n: Int;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var tier: { var color: Int; var icon: Rows.ItemRowIcon; var id: String; };
        var options: Options;
        var options2: Options;
        var tierColor: Int;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var flag3: Bool;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag4: Bool;
        this.item = this.initItem(i);
        super(lvl, x, y);
        this.isNew = isNew;
        this.inArmory = inArmory;
        this.midFx = inArmory;
        var dir: Int = (Std.random(2) * 2 - 1 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.frict = 0.92;
        this.floatCpt = 0.0;
        this.hei = 31.200000000000003;
        this.radius = 14.399999999999999;
        this.baseWeight = 0.0;
        this.allowSale = true;
        this.pickLocked = false;
        if (!inArmory) {
            this.dy = -0.3;
            this.rspd = (0.04 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
        } else {
            this.hasGravity = false;
        }
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(var24):
                    enumParam = var24;
                    str = var24;
                case Active(var96):
                    enumParam = var96;
                    str = var96;
                case Talisman(var97):
                    enumParam = var97;
                    str = var97;
                case BagItem(var98):
                    enumParam = var98;
                    str = var98;
                case __D_Passive:
                    str = null;
                case Consumable(var100):
                    enumParam = var100;
                    str = var100;
                case PreciousLoot(var101):
                    enumParam = var101;
                    str = var101;
                case Meta(var102):
                    enumParam = var102;
                    str = var102;
                case Perk(var103):
                    enumParam = var103;
                    str = var103;
                case Skin(var104):
                    enumParam = var104;
                    str = var104;
                case Head(var105):
                    enumParam = var105;
                    str = var105;
                case Aspect(var106):
                    enumParam = var106;
                    str = var106;
                case BossRushStatueUnlock(var107):
                    enumParam = var107;
                    str = var107;
            }
            i._itemData = dataItem.byId.get(str);
        }
        if (i._itemData.group == 11) {
            this.xr = 0.2 + Math.random() * 0.6000000000000001;
        }
        this.yr = (inArmory ? 0.15 : 0.5);
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(var121):
                enumParam = var121;
                str = var121;
            case Active(var122):
                enumParam = var122;
                str = var122;
            case Talisman(var123):
                enumParam = var123;
                str = var123;
            case BagItem(var124):
                enumParam = var124;
                str = var124;
            case __D_Passive:
                str = null;
            case Consumable(var126):
                enumParam = var126;
                str = var126;
            case PreciousLoot(var127):
                enumParam = var127;
                str = var127;
            case Meta(var128):
                enumParam = var128;
                str = var128;
            case Perk(var129):
                enumParam = var129;
                str = var129;
            case Skin(var130):
                enumParam = var130;
                str = var130;
            case Head(var131):
                enumParam = var131;
                str = var131;
            case Aspect(var132):
                enumParam = var132;
                str = var132;
            case BossRushStatueUnlock(var133):
                enumParam = var133;
                str = var133;
        }
        if (str != null) {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem2 = Data.item;
                kind2 = item5.kind;
                switch (kind2) {
                    case Weapon(enumParam450):
                        enumParam = enumParam450;
                    case Active(enumParam451):
                        enumParam = enumParam451;
                    case Talisman(enumParam452):
                        enumParam = enumParam452;
                    case BagItem(enumParam453):
                        enumParam = enumParam453;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam454):
                        enumParam = enumParam454;
                    case PreciousLoot(enumParam455):
                        enumParam = enumParam455;
                    case Meta(enumParam456):
                        enumParam = enumParam456;
                    case Perk(enumParam457):
                        enumParam = enumParam457;
                    case Skin(enumParam458):
                        enumParam = enumParam458;
                    case Head(enumParam459):
                        enumParam = enumParam459;
                    case Aspect(enumParam460):
                        enumParam = enumParam460;
                    case BossRushStatueUnlock(enumParam461):
                        enumParam = enumParam461;
                }
                item5._itemData = dataItem2.byId.get(enumParam);
            }
            highActivationPriority = cast(item5._itemData.commonProps.highActivationPriority, Bool);
        } else {
            highActivationPriority = false;
        }
        if (highActivationPriority) {
            this.activationPriority = 10.0;
        } else {
            this.activationPriority = 1.0;
        }
        var item6: tool.InventItem = this.item;
        if (item6._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item6.kind;
            switch (kind3) {
                case Weapon(enumParam462):
                    enumParam = enumParam462;
                case Active(enumParam463):
                    enumParam = enumParam463;
                case Talisman(enumParam464):
                    enumParam = enumParam464;
                case BagItem(enumParam465):
                    enumParam = enumParam465;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam466):
                    enumParam = enumParam466;
                case PreciousLoot(enumParam467):
                    enumParam = enumParam467;
                case Meta(enumParam468):
                    enumParam = enumParam468;
                case Perk(enumParam469):
                    enumParam = enumParam469;
                case Skin(enumParam470):
                    enumParam = enumParam470;
                case Head(enumParam471):
                    enumParam = enumParam471;
                case Aspect(enumParam472):
                    enumParam = enumParam472;
                case BossRushStatueUnlock(enumParam473):
                    enumParam = enumParam473;
            }
            item6._itemData = dataItem3.byId.get(enumParam);
        }
        if (cast(item6._itemData.commonProps.enableAutoPick, Bool)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(232783872, 0.5 * this.cd.baseFps, false);
            this.pickOnTouch = true;
        } else {
            super.setAffectS(31, 99999.0);
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem4 = Data.item;
                kind4 = item3.kind;
                switch (kind4) {
                    case Weapon(enumParam474):
                        enumParam = enumParam474;
                    case Active(enumParam475):
                        enumParam = enumParam475;
                    case Talisman(enumParam476):
                        enumParam = enumParam476;
                    case BagItem(enumParam477):
                        enumParam = enumParam477;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam478):
                        enumParam = enumParam478;
                    case PreciousLoot(enumParam479):
                        enumParam = enumParam479;
                    case Meta(enumParam480):
                        enumParam = enumParam480;
                    case Perk(enumParam481):
                        enumParam = enumParam481;
                    case Skin(enumParam482):
                        enumParam = enumParam482;
                    case Head(enumParam483):
                        enumParam = enumParam483;
                    case Aspect(enumParam484):
                        enumParam = enumParam484;
                    case BossRushStatueUnlock(enumParam485):
                        enumParam = enumParam485;
                }
                item3._itemData = dataItem4.byId.get(enumParam);
            }
            var commonPropsLongPressPickup: Bool = cast(item3._itemData.commonProps.longPressPickup, Bool);
            if (commonPropsLongPressPickup) {
                this.longPressPickup = true;
            }
        }
        var item7: tool.InventItem = this.item;
        if (item7._itemData == null) {
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind5: tool.InventItemKind = item7.kind;
            switch (kind5) {
                case Weapon(enumParam486):
                    enumParam = enumParam486;
                case Active(enumParam487):
                    enumParam = enumParam487;
                case Talisman(enumParam488):
                    enumParam = enumParam488;
                case BagItem(enumParam489):
                    enumParam = enumParam489;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam490):
                    enumParam = enumParam490;
                case PreciousLoot(enumParam491):
                    enumParam = enumParam491;
                case Meta(enumParam492):
                    enumParam = enumParam492;
                case Perk(enumParam493):
                    enumParam = enumParam493;
                case Skin(enumParam494):
                    enumParam = enumParam494;
                case Head(enumParam495):
                    enumParam = enumParam495;
                case Aspect(enumParam496):
                    enumParam = enumParam496;
                case BossRushStatueUnlock(enumParam497):
                    enumParam = enumParam497;
            }
            item7._itemData = dataItem5.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = (cast item7._itemData);
        @:bypassAccessor this.floating = inf == null || inf.commonProps.disableFloatAnim != true;
        if (isNew) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if (levelMap.hasColl(cx2, cy2)) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                flag = levelMap2.collisions[this.cx + this.cy * levelMap2.wid] & 128 != 0;
            } else {
                flag = false;
            }
            var flag5: Bool = flag && !this.cd.fastCheck.exists(234881024);
            flag2 = !flag5;
        } else {
            flag2 = false;
        }
        if (flag2) {
            var fx2: Fx = this._level.fx;
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem6 = Data.item;
                kind6 = item4.kind;
                switch (kind6) {
                    case Weapon(enumParam498):
                        enumParam = enumParam498;
                    case Active(enumParam499):
                        enumParam = enumParam499;
                    case Talisman(enumParam500):
                        enumParam = enumParam500;
                    case BagItem(enumParam501):
                        enumParam = enumParam501;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam502):
                        enumParam = enumParam502;
                    case PreciousLoot(enumParam503):
                        enumParam = enumParam503;
                    case Meta(enumParam504):
                        enumParam = enumParam504;
                    case Perk(enumParam505):
                        enumParam = enumParam505;
                    case Skin(enumParam506):
                        enumParam = enumParam506;
                    case Head(enumParam507):
                        enumParam = enumParam507;
                    case Aspect(enumParam508):
                        enumParam = enumParam508;
                    case BossRushStatueUnlock(enumParam509):
                        enumParam = enumParam509;
                }
                item4._itemData = dataItem6.byId.get(enumParam);
            }
            if (item4._itemData.tier1 == null) {
                n = 11648214;
            } else {
                if (item4._itemData == null) {
                    dataItem7 = Data.item;
                    kind7 = item4.kind;
                    switch (kind7) {
                        case Weapon(enumParam510):
                            enumParam = enumParam510;
                        case Active(enumParam511):
                            enumParam = enumParam511;
                        case Talisman(enumParam512):
                            enumParam = enumParam512;
                        case BagItem(enumParam513):
                            enumParam = enumParam513;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam514):
                            enumParam = enumParam514;
                        case PreciousLoot(enumParam515):
                            enumParam = enumParam515;
                        case Meta(enumParam516):
                            enumParam = enumParam516;
                        case Perk(enumParam517):
                            enumParam = enumParam517;
                        case Skin(enumParam518):
                            enumParam = enumParam518;
                        case Head(enumParam519):
                            enumParam = enumParam519;
                        case Aspect(enumParam520):
                            enumParam = enumParam520;
                        case BossRushStatueUnlock(enumParam521):
                            enumParam = enumParam521;
                    }
                    item4._itemData = dataItem7.byId.get(enumParam);
                }
                tier = (item4._itemData : Data.Item).tier1;
                if (Main.ME == null) {
                    options = null;
                } else {
                    options = Main.ME.options;
                }
                if (options != null) {
                    if (Main.ME == null) {
                        options2 = null;
                    } else {
                        options2 = Main.ME.options;
                    }
                    tierColor = options2.getTierColor(tier.id);
                } else {
                    tierColor = tier.color;
                }
                n = tierColor;
            }
            fx2.lootSpawn(this, 1.5, 3, n);
        }
        if (this._level == null) {
            levelMap3 = null;
        } else {
            levelMap3 = this._level.map;
        }
        var cx3: Int = this.cx;
        var cy3: Int = this.cy;
        if (levelMap3.hasColl(cx3, cy3)) {
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            flag3 = levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 128 != 0;
        } else {
            flag3 = false;
        }
        this.wasHidden = flag3 && !this.cd.fastCheck.exists(234881024);
        if (this._level == null) {
            levelMap5 = null;
        } else {
            levelMap5 = this._level.map;
        }
        var cx4: Int = this.cx;
        var cy4: Int = this.cy;
        if (levelMap5.hasColl(cx4, cy4)) {
            if (this._level == null) {
                levelMap6 = null;
            } else {
                levelMap6 = this._level.map;
            }
            flag4 = levelMap6.collisions[this.cx + this.cy * levelMap6.wid] & 128 != 0;
        } else {
            flag4 = false;
        }
        if (flag4 && !this.cd.fastCheck.exists(234881024)) {
            this.visible = false;
        }
        if (pr.Game.ME.hero != null) {
            this.lastStablePt = pr.Game.ME.hero.lastStablePt;
        }
        this.colLayer = 16;
    }

    public override function canUpdate(): Bool {
        var flag: Bool;
        if (!super.canUpdate()) {
            if (this._level != null) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            return true;
        }
        return !flag && this.dy != 0.0;
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function initItem(i: tool.InventItem): tool.InventItem {
        var enumParam: String;
        var flag: Bool;
        if (i.hasAffix("Legendary")) {
            if (i._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var iKind: tool.InventItemKind;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam57):
                        enumParam = enumParam57;
                    case Active(enumParam58):
                        enumParam = enumParam58;
                    case Talisman(enumParam59):
                        enumParam = enumParam59;
                    case BagItem(enumParam60):
                        enumParam = enumParam60;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam61):
                        enumParam = enumParam61;
                    case PreciousLoot(enumParam62):
                        enumParam = enumParam62;
                    case Meta(enumParam63):
                        enumParam = enumParam63;
                    case Perk(enumParam64):
                        enumParam = enumParam64;
                    case Skin(enumParam65):
                        enumParam = enumParam65;
                    case Head(enumParam66):
                        enumParam = enumParam66;
                    case Aspect(enumParam67):
                        enumParam = enumParam67;
                    case BossRushStatueUnlock(enumParam68):
                        enumParam = enumParam68;
                }
                i._itemData = dataItem.byId.get(enumParam);
            }
            flag = (i._itemData.commonProps : Data.Item_commonProps).legendaryForm != null;
        } else {
            flag = false;
        }
        if (!flag) {
            return i;
        }
        if (i._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind2: tool.InventItemKind = i.kind;
            switch (iKind2) {
                case Weapon(enumParam69):
                    enumParam = enumParam69;
                case Active(enumParam70):
                    enumParam = enumParam70;
                case Talisman(enumParam71):
                    enumParam = enumParam71;
                case BagItem(enumParam72):
                    enumParam = enumParam72;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam73):
                    enumParam = enumParam73;
                case PreciousLoot(enumParam74):
                    enumParam = enumParam74;
                case Meta(enumParam75):
                    enumParam = enumParam75;
                case Perk(enumParam76):
                    enumParam = enumParam76;
                case Skin(enumParam77):
                    enumParam = enumParam77;
                case Head(enumParam78):
                    enumParam = enumParam78;
                case Aspect(enumParam79):
                    enumParam = enumParam79;
                case BossRushStatueUnlock(enumParam80):
                    enumParam = enumParam80;
            }
            i._itemData = dataItem2.byId.get(enumParam);
        }
        var legForm: tool.InventItem = i.clone(true, i._itemData.commonProps.legendaryForm);
        return legForm;
    }

    public function floatForS(s: Float, dxAfter: Null<Float>, dyAfter: Null<Float>): Void {
        if (this.inArmory) {
            return;
        }
        this.dxAfterFloat = dxAfter;
        this.dyAfterFloat = dyAfter;
        this.hasGravity = false;
        this.rspd = 0.0;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(912261120, s * this.cd.baseFps, false);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "itemFloat") {
            this.hasGravity = true;
            this.rspd = (0.01 + Math.random() * 0.019999999999999997) * (Std.random(2) * 2 - 1);
            var dxAfterFloat: Float = (this.dxAfterFloat == null ? (0.01 + Math.random() * 0.03) * (Std.random(2) * 2 - 1) : cast(this.dxAfterFloat, Float));
            this.dx = dxAfterFloat;
            var dyAfterFloat: Float = (this.dyAfterFloat == null ? -(0.1 + Math.random() * 0.1) : cast(this.dyAfterFloat, Float));
            this.dy = dyAfterFloat;
        }
    }

    public override function init(): Void {
        super.init();
        var itemKind: tool.InventItemKind = this.item.kind;
        var enumParam: String;
        switch (itemKind) {
            case Weapon(enumParam21):
                enumParam = enumParam21;
            case Active(enumParam22):
                enumParam = enumParam22;
            case Talisman(enumParam23):
                enumParam = enumParam23;
            case BagItem(enumParam24):
                enumParam = enumParam24;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam25):
                enumParam = enumParam25;
            case PreciousLoot(enumParam26):
                enumParam = enumParam26;
            case Meta(enumParam27):
                enumParam = enumParam27;
            case Perk(enumParam28):
                enumParam = enumParam28;
            case Skin(enumParam29):
                enumParam = enumParam29;
            case Head(enumParam30):
                enumParam = enumParam30;
            case Aspect(enumParam31):
                enumParam = enumParam31;
            case BossRushStatueUnlock(enumParam32):
                enumParam = enumParam32;
        }
        if (tool.DLC.itemIsPressHidden(enumParam)) {
            super.destroy();
        }
    }

    public override function initGfx(): Void {
        var flag: Bool;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var tierColor: Int;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var tier: { var color: Int; var icon: Rows.ItemRowIcon; var id: String; };
        var options: Options;
        var options2: Options;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var enumParam: String;
        super.initSprite(assetsGameElements, "empty", 0.5, cast 1, ((this._level == null ? null : this._level.map).hasMarker("FakeBlackWall", this.cx, this.cy) || (this._level == null ? null : this._level.map).hasMarker("SecretBlackWall", this.cx, this.cy) || ((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)) != null && (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).rTemplate == "PrisonArmory") ? Const.DP_ROOM_FRONT_HERO : Const.DP_FOREGROUND), null, null, null);
        super.set_easeSpritePos(true);
        var allowLight: Bool = true;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 21201) : Array<en.inter.ItemDrop>)) {
            if (e != this) {
                var value: Float;
                if (e == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (e == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float = this.cx + this.xr - (e.cx + e.xr);
                        var value4: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                flag = value <= 3.0;
            } else {
                flag = false;
            }
            if (flag && e.cachedLights != null && e.cachedLights.length > 0) {
                allowLight = false;
                break;
            }
        }
        if (allowLight) {
            var l: tool.EntityLight = super.createConfLight("Item");
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind2 = item.kind;
                switch (kind2) {
                    case Weapon(enumParam201):
                        enumParam = enumParam201;
                    case Active(enumParam202):
                        enumParam = enumParam202;
                    case Talisman(enumParam203):
                        enumParam = enumParam203;
                    case BagItem(enumParam204):
                        enumParam = enumParam204;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam205):
                        enumParam = enumParam205;
                    case PreciousLoot(enumParam206):
                        enumParam = enumParam206;
                    case Meta(enumParam207):
                        enumParam = enumParam207;
                    case Perk(enumParam208):
                        enumParam = enumParam208;
                    case Skin(enumParam209):
                        enumParam = enumParam209;
                    case Head(enumParam210):
                        enumParam = enumParam210;
                    case Aspect(enumParam211):
                        enumParam = enumParam211;
                    case BossRushStatueUnlock(enumParam212):
                        enumParam = enumParam212;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            if (item._itemData.tier1 == null) {
                tierColor = 11648214;
            } else {
                if (item._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item.kind;
                    switch (kind3) {
                        case Weapon(enumParam213):
                            enumParam = enumParam213;
                        case Active(enumParam214):
                            enumParam = enumParam214;
                        case Talisman(enumParam215):
                            enumParam = enumParam215;
                        case BagItem(enumParam216):
                            enumParam = enumParam216;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam217):
                            enumParam = enumParam217;
                        case PreciousLoot(enumParam218):
                            enumParam = enumParam218;
                        case Meta(enumParam219):
                            enumParam = enumParam219;
                        case Perk(enumParam220):
                            enumParam = enumParam220;
                        case Skin(enumParam221):
                            enumParam = enumParam221;
                        case Head(enumParam222):
                            enumParam = enumParam222;
                        case Aspect(enumParam223):
                            enumParam = enumParam223;
                        case BossRushStatueUnlock(enumParam224):
                            enumParam = enumParam224;
                    }
                    item._itemData = dataItem2.byId.get(enumParam);
                }
                tier = (item._itemData : Data.Item).tier1;
                if (Main.ME == null) {
                    options = null;
                } else {
                    options = Main.ME.options;
                }
                if (options != null) {
                    if (Main.ME == null) {
                        options2 = null;
                    } else {
                        options2 = Main.ME.options;
                    }
                    tierColor = options2.getTierColor(tier.id);
                } else {
                    tierColor = tier.color;
                }
            }
            l.invalidateDebug = true;
            l.l.setColor(tierColor);
        }
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam189):
                enumParam = enumParam189;
            case Active(enumParam190):
                enumParam = enumParam190;
            case Talisman(enumParam191):
                enumParam = enumParam191;
            case BagItem(enumParam192):
                enumParam = enumParam192;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam193):
                enumParam = enumParam193;
            case PreciousLoot(enumParam194):
                enumParam = enumParam194;
            case Meta(enumParam195):
                enumParam = enumParam195;
            case Perk(enumParam196):
                enumParam = enumParam196;
            case Skin(enumParam197):
                enumParam = enumParam197;
            case Head(enumParam198):
                enumParam = enumParam198;
            case Aspect(enumParam199):
                enumParam = enumParam199;
            case BossRushStatueUnlock(enumParam200):
                enumParam = enumParam200;
        }
        this.icon = Icon.createItemIcon(enumParam, null);
        this.icon.setCenterRatio(0.5, cast 1);
        this._level.scroller.addChildAt(this.icon, this.curLayer);
        this.updateAffixIcon();
    }

    public function updateAffixIcon(): Void {
        var enumParam: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var flag: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var flag2: Bool;
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId: haxe.ds.StringMap<Dynamic>;
        var affix: Rows.AffixRow;
        var bmp: h2d.Bitmap = null;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam203):
                    enumParam = enumParam203;
                case Active(enumParam204):
                    enumParam = enumParam204;
                case Talisman(enumParam205):
                    enumParam = enumParam205;
                case BagItem(enumParam206):
                    enumParam = enumParam206;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam207):
                    enumParam = enumParam207;
                case PreciousLoot(enumParam208):
                    enumParam = enumParam208;
                case Meta(enumParam209):
                    enumParam = enumParam209;
                case Perk(enumParam210):
                    enumParam = enumParam210;
                case Skin(enumParam211):
                    enumParam = enumParam211;
                case Head(enumParam212):
                    enumParam = enumParam212;
                case Aspect(enumParam213):
                    enumParam = enumParam213;
                case BossRushStatueUnlock(enumParam214):
                    enumParam = enumParam214;
            }
            item3._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = (cast item3._itemData);
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam215):
                        enumParam = enumParam215;
                    case Active(enumParam216):
                        enumParam = enumParam216;
                    case Talisman(enumParam217):
                        enumParam = enumParam217;
                    case BagItem(enumParam218):
                        enumParam = enumParam218;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam219):
                        enumParam = enumParam219;
                    case PreciousLoot(enumParam220):
                        enumParam = enumParam220;
                    case Meta(enumParam221):
                        enumParam = enumParam221;
                    case Perk(enumParam222):
                        enumParam = enumParam222;
                    case Skin(enumParam223):
                        enumParam = enumParam223;
                    case Head(enumParam224):
                        enumParam = enumParam224;
                    case Aspect(enumParam225):
                        enumParam = enumParam225;
                    case BossRushStatueUnlock(enumParam226):
                        enumParam = enumParam226;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            var itemData2: Rows.ItemRow2 = (cast item4._itemData);
            flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
        } else {
            flag = true;
        }
        if (!flag) {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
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
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            flag2 = item5._itemData.group == 7;
        } else {
            flag2 = true;
        }
        if (flag2) {
            if (this.item.hasAffix("QuadDamage")) {
                bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectQuad"), null);
            } else {
                if (this.item.hasAffix("DoubleDamage")) {
                    bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectDouble"), null);
                } else {
                    if (this.item.hasAffix("Leech")) {
                        bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectLeech"), null);
                    } else {
                        for (a in this.item.affixes) {
                            dataAffix = Data.affix;
                            byId = dataAffix.byId;
                            affix = dataAffix.byId.get(a);
                            if (affix.group == 3 && !cast(affix.commonProps.isBadAffix, Bool)) {
                                bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectStar"), null);
                                break;
                            }
                        }
                    }
                }
            }
        } else {
            if (this.item.isHealing()) {
                if (this.item.hasAffix("InfectedFood")) {
                    bmp = new h2d.Bitmap(Assets.ui.getTile("iconNegativeAffix12"), null);
                } else {
                    if (this.item.hasAffix("CursedFood")) {
                        bmp = new h2d.Bitmap(Assets.ui.getTile("iconCursed12"), null);
                    }
                }
            }
        }
        if (bmp != null) {
            var bmpTile: h2d.Tile = bmp.tile;
            bmpTile.dx = -Std.int(0.0 * bmpTile.width);
            bmpTile.dy = -Std.int(bmpTile.height);
            bmp.x = -11.0;
            bmp.y = -1.0;
            this.icon.addChild(bmp);
        }
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var flag: Bool;
        if (levelMap.hasColl(cx2, cy2)) {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            flag = levelMap2.collisions[this.cx + this.cy * levelMap2.wid] & 128 != 0;
        } else {
            flag = false;
        }
        if (!flag || this.cd.fastCheck.exists(234881024)) {
            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
            if (!levelMap3.hasMarker("NoMinimap", this.cx, this.cy)) {
                var minimap: MiniMap;
                minimap = HUD.ME.minimap;
                var enumParam: String;
                var item: h2d.Tile;
                switch (this.item.kind) {
                    case Weapon(var67):
                        enumParam = var67;
                        item = Assets.getItem(var67);
                    case Active(var68):
                        enumParam = var68;
                        item = Assets.getItem(var68);
                    case Talisman(var70):
                        enumParam = var70;
                        item = Assets.getItem(var70);
                    case BagItem(var72):
                        enumParam = var72;
                        item = Assets.getItem(var72);
                    case __D_Passive:
                        item = null;
                    case Consumable(var75):
                        enumParam = var75;
                        item = Assets.getItem(var75);
                    case PreciousLoot(var77):
                        enumParam = var77;
                        item = Assets.getItem(var77);
                    case Meta(var79):
                        enumParam = var79;
                        item = Assets.getItem(var79);
                    case Perk(var81):
                        enumParam = var81;
                        item = Assets.getItem(var81);
                    case Skin(var83):
                        enumParam = var83;
                        item = Assets.getItem(var83);
                    case Head(var85):
                        enumParam = var85;
                        item = Assets.getItem(var85);
                    case Aspect(var87):
                        enumParam = var87;
                        item = Assets.getItem(var87);
                    case BossRushStatueUnlock(var89):
                        enumParam = var89;
                        item = Assets.getItem(var89);
                }
                switch (this.item.kind) {
                    case Weapon(enumParam108):
                        enumParam = enumParam108;
                    case Active(enumParam109):
                        enumParam = enumParam109;
                    case Talisman(enumParam110):
                        enumParam = enumParam110;
                    case BagItem(enumParam111):
                        enumParam = enumParam111;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam112):
                        enumParam = enumParam112;
                    case PreciousLoot(enumParam113):
                        enumParam = enumParam113;
                    case Meta(enumParam114):
                        enumParam = enumParam114;
                    case Perk(enumParam115):
                        enumParam = enumParam115;
                    case Skin(enumParam116):
                        enumParam = enumParam116;
                    case Head(enumParam117):
                        enumParam = enumParam117;
                    case Aspect(enumParam118):
                        enumParam = enumParam118;
                    case BossRushStatueUnlock(enumParam119):
                        enumParam = enumParam119;
                }
                minimap.track(this, null, null, null, null, item, null, enumParam);
            }
        }
    }

    public override function onFocus(): Void {
        var owner = this;
        var str:String;
        var str2:String;
        var itemData: Rows.ItemRow2;
        super.onFocus();
        var mobs: Array<en.Mob> = ([] : Array<en.Mob>);
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var flag: Bool;
            if (item._team != owner._level.teamHero) {
                var value: Float;
                if (owner == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (owner == null) {
                        value2 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var value3: Float = item.cx + item.xr - (owner.cx + owner.xr);
                        var value4: Float = item.cy + item.yr - rpHalf * item.hei - (owner.cy + owner.yr - rpHalf * owner.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                flag = value <= (cast 10);
            } else {
                flag = false;
            }
            if (flag && item.aTarget != null) {
                mobs.push(item);
            }
        }
        if (mobs.length > 0 && !this.item.isHealing()) {
            return;
        }
        var tooltip: Tooltip = super.createLargeTip(null);
        if (this.item.getGroup() != 9) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item4.kind;
                switch (kind2) {
                    case Weapon(var37):
                        str = var37;
                        str2 = var37;
                    case Active(var111):
                        str = var111;
                        str2 = var111;
                    case Talisman(var112):
                        str = var112;
                        str2 = var112;
                    case BagItem(var113):
                        str = var113;
                        str2 = var113;
                    case __D_Passive:
                        str2 = null;
                    case Consumable(var115):
                        str = var115;
                        str2 = var115;
                    case PreciousLoot(var116):
                        str = var116;
                        str2 = var116;
                    case Meta(var117):
                        str = var117;
                        str2 = var117;
                    case Perk(var118):
                        str = var118;
                        str2 = var118;
                    case Skin(var119):
                        str = var119;
                        str2 = var119;
                    case Head(var120):
                        str = var120;
                        str2 = var120;
                    case Aspect(var121):
                        str = var121;
                        str2 = var121;
                    case BossRushStatueUnlock(var122):
                        str = var122;
                        str2 = var122;
                }
                item4._itemData = dataItem.byId.get(str2);
            }
            var itemData2: Rows.ItemRow2 = (cast item4._itemData);
            var flag2: Bool;
            if (itemData2.group != 4 && itemData2.group != 5 && itemData2.group != 6) {
                var item3: tool.InventItem = this.item;
                if (item3._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item3.kind;
                    switch (kind3) {
                        case Weapon(var136):
                            str = var136;
                            str2 = var136;
                        case Active(var137):
                            str = var137;
                            str2 = var137;
                        case Talisman(var138):
                            str = var138;
                            str2 = var138;
                        case BagItem(var139):
                            str = var139;
                            str2 = var139;
                        case __D_Passive:
                            str2 = null;
                        case Consumable(var141):
                            str = var141;
                            str2 = var141;
                        case PreciousLoot(var142):
                            str = var142;
                            str2 = var142;
                        case Meta(var143):
                            str = var143;
                            str2 = var143;
                        case Perk(var144):
                            str = var144;
                            str2 = var144;
                        case Skin(var145):
                            str = var145;
                            str2 = var145;
                        case Head(var146):
                            str = var146;
                            str2 = var146;
                        case Aspect(var147):
                            str = var147;
                            str2 = var147;
                        case BossRushStatueUnlock(var148):
                            str = var148;
                            str2 = var148;
                    }
                    item3._itemData = dataItem2.byId.get(str2);
                }
                itemData = (cast item3._itemData);
                flag2 = itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3;
            } else {
                flag2 = true;
            }
            var flag3: Bool;
            if (!flag2) {
                var item5: tool.InventItem = this.item;
                if (item5._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind4: tool.InventItemKind = item5.kind;
                    switch (kind4) {
                        case Weapon(var168):
                            str = var168;
                            str2 = var168;
                        case Active(var169):
                            str = var169;
                            str2 = var169;
                        case Talisman(var170):
                            str = var170;
                            str2 = var170;
                        case BagItem(var171):
                            str = var171;
                            str2 = var171;
                        case __D_Passive:
                            str2 = null;
                        case Consumable(var173):
                            str = var173;
                            str2 = var173;
                        case PreciousLoot(var174):
                            str = var174;
                            str2 = var174;
                        case Meta(var175):
                            str = var175;
                            str2 = var175;
                        case Perk(var176):
                            str = var176;
                            str2 = var176;
                        case Skin(var177):
                            str = var177;
                            str2 = var177;
                        case Head(var178):
                            str = var178;
                            str2 = var178;
                        case Aspect(var179):
                            str = var179;
                            str2 = var179;
                        case BossRushStatueUnlock(var180):
                            str = var180;
                            str2 = var180;
                    }
                    item5._itemData = dataItem3.byId.get(str2);
                }
                flag3 = item5._itemData.group == 7;
            } else {
                flag3 = true;
            }
            if (flag3 || this.item.isHealing()) {
                tooltip.set_uMaxWid(200.0);
                tooltip.clampInScreen = true;
                var item6: tool.InventItem = this.item;
                var rpAlt = null;
                tooltip.newItem(item6, rpAlt, (!this.longPressPickup && this.allowSale && this.item.canBeSold(null) && !this._level.game.isScoring() && !this._level.game.isTraining() && this._level.map.id != "RichterCastle") ? this.item.getSellValue(null) : null);
                this._level.game.hud.showCanBeEquippedHighlightFor(this.item);
            } else {
                var item7: tool.InventItem = this.item;
                var rtNeutral: Bool = false;
                var kind5: tool.InventItemKind = item7.kind;
                switch (kind5) {
                    case Weapon(_):
                        var rtName = item7.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (item7.hasLevels()) {
                            var rpSpace = " ";
                            rtSuffix = (rpSpace : LocaleString).add(item7.getNameSuffix());
                        } else {
                            var rpSpace = "";
                            rtSuffix = rpSpace;
                        }
                        str = (rtName : LocaleString).add(rtSuffix);
                    case Active(_):
                        var rtName = item7.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (item7.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        str = (rtName : LocaleString).add(rtSuffix);
                    case Talisman(_):
                        var rtName = item7.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (item7.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        str = (rtName : LocaleString).add(rtSuffix);
                    case BagItem(_):
                        var rtName = item7.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (item7.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        str = (rtName : LocaleString).add(rtSuffix);
                    case __D_Passive:
                        str = "";
                    case Consumable(_):
                        var rtName = item7.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (item7.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        str = (rtName : LocaleString).add(rtSuffix);
                    case PreciousLoot(_):
                        var rtName = item7.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (item7.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        str = (rtName : LocaleString).add(rtSuffix);
                    case Meta(_):
                        var rtName = item7.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (item7.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        str = (rtName : LocaleString).add(rtSuffix);
                    case Perk(_):
                        var rtName = item7.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (item7.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        str = (rtName : LocaleString).add(rtSuffix);
                    case Skin(_):
                        var rtName = item7.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (item7.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        str = (rtName : LocaleString).add(rtSuffix);
                    case Head(_):
                        var rtName = item7.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (item7.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        str = (rtName : LocaleString).add(rtSuffix);
                    case Aspect(_):
                        var rtName = item7.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (item7.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        str = (rtName : LocaleString).add(rtSuffix);
                    case BossRushStatueUnlock(_):
                        var rtName = item7.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (item7.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        str = (rtName : LocaleString).add(rtSuffix);
                }
                tooltip.title(str);
                tooltip.text(this.item.getGameplayDesc(null), null, null);
                if (!this.longPressPickup && this.allowSale && this.item.canBeSold(null) && !this._level.game.isScoring() && !this._level.game.isTraining() && this._level.map.id != "RichterCastle") {
                    tooltip.takeAndSell(GetText.inlineL113(Lang.t, "Ramasser", null), GetText.inlineL113(Lang.t, "Recycler ({::v::@GO}{iconCoin@img})", { _v: this.item.getSellValue(null) }));
                } else {
                    tooltip.activate(GetText.inlineL113(Lang.t, "Ramasser", null), null, this.longPressPickup);
                }
            }
        } else {
            tooltip.title(GetText.inlineL113(Lang.t, "Artefact inconnu", null));
            tooltip.activate(GetText.inlineL113(Lang.t, "Ramasser", null), null, null);
        }
    }

    public override function removeLargeTip(instant: Bool = false): Void {
        super.removeLargeTip(instant);
        this._level.game.hud.hideCanBeEquippedHighlight();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        @:bypassAccessor spr2.y -= 5.0;
        super.set_sprAlpha((this.pickLocked ? 0.4 : 1.0));
        var n: Int;
        var flag: Bool;
        if (!this.pickLocked) {
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag = false;
        }
        var y: Float;
        if (flag && this.floating) {
            var spr3: HSprite = this.spr;
            y = spr3.y + Math.sin(this.__uid + this.floatCpt * 0.1) * 2.0;
            spr3.posChanged = true;
            @:bypassAccessor spr3.y = y;
            this.floatCpt += super.get_tmod();
        }
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        @:bypassAccessor icon2.x = this.spr.x;
        icon2.posChanged = true;
        @:bypassAccessor icon2.y = this.spr.y;
        if (this.collisionMode != CollisionMode.None && this.visible && !this.isOutOfGame) {
            this.spawnFx();
        }
        var flag2: Bool;
        flag2 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag2 || this.inArmory) {
            var rotationOwner = this;
            var dr2: Float = rotationOwner.dr;
            var initialAngle: Float = 0.0;
            var iconRotation: Float = this.icon.rotation;
            var initialAngle2: Float = initialAngle;
            while (initialAngle2 < -3.141592653589793) {
                initialAngle2 += 6.283185307179586;
            }
            while (initialAngle2 > 3.141592653589793) {
                initialAngle2 -= 6.283185307179586;
            }
            initialAngle = initialAngle2;
            var iconRotation3: Float = iconRotation;
            while (iconRotation3 < -3.141592653589793) {
                iconRotation3 += 6.283185307179586;
            }
            while (iconRotation3 > 3.141592653589793) {
                iconRotation3 -= 6.283185307179586;
            }
            var value: Float = initialAngle - iconRotation3;
            while (value < -3.141592653589793) {
                value += 6.283185307179586;
            }
            while (value > 3.141592653589793) {
                value -= 6.283185307179586;
            }
            rotationOwner.dr = dr2 + value * 0.05 * super.get_tmod();
            this.dr *= Math.pow(0.95, super.get_tmod());
            var icon3: Icon = this.icon;
            icon3.posChanged = true;
            @:bypassAccessor icon3.rotation += this.dr;
            var iconRotation2: Float = this.icon.rotation;
            var flag3: Bool;
            if ((iconRotation2 < 0.0 ? -iconRotation2 : iconRotation2) <= 0.02) {
                var dr3: Float;
                dr3 = this.dr;
                flag3 = (dr3 < 0.0 ? -dr3 : dr3) <= 0.002;
            } else {
                flag3 = false;
            }
            if (flag3) {
                var icon4: Icon;
                icon4 = this.icon;
                icon4.posChanged = true;
                @:bypassAccessor icon4.rotation = 0.0;
            }
        } else {
            var flag4: Bool;
            if (this.landed) {
                var flag5: Bool;
                flag5 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                flag4 = !flag5;
            } else {
                flag4 = false;
            }
            if (flag4) {
                var icon5: Icon;
                icon5 = this.icon;
                var dx2: Float;
                dx2 = this.dx;
                var rotation: Float;
                rotation = icon5.rotation + (dx2 > 0.0 ? 1 : (dx2 < 0.0 ? -1 : 0)) * 0.06 * super.get_tmod();
                icon5.posChanged = true;
                @:bypassAccessor icon5.rotation = rotation;
            } else {
                var icon6: Icon;
                icon6 = this.icon;
                icon6.posChanged = true;
                @:bypassAccessor icon6.y -= this.icon.tile.height * 0.5;
                var icon7: Icon;
                icon7 = this.icon;
                var rotation2: Float;
                rotation2 = icon7.rotation + this.rspd * super.get_tmod();
                icon7.posChanged = true;
                @:bypassAccessor icon7.rotation = rotation2;
                this.rspd *= Math.pow(0.9, super.get_tmod());
            }
        }
        this.icon.alpha = this.sprAlpha;
        var icon8: Icon = this.icon;
        var sprScaleX: Float = this.spr.scaleX;
        icon8.posChanged = true;
        @:bypassAccessor icon8.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
        var icon9: Icon = this.icon;
        icon9.posChanged = true;
        @:bypassAccessor icon9.scaleY = this.spr.scaleY;
        var icon10: Icon = this.icon;
        var rotation3: Float = this.icon.rotation;
        while (rotation3 < -3.141592653589793) {
            rotation3 += 6.283185307179586;
        }
        while (rotation3 > 3.141592653589793) {
            rotation3 -= 6.283185307179586;
        }
        icon10.posChanged = true;
        @:bypassAccessor icon10.rotation = rotation3;
        this.icon.set_visible(this.visible);
        if (this.pickLocked && this.lockIcon == null) {
            var n2: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            var rtSpriteSmooth: Null<Bool> = null;
            var rtSpriteParent: h2d.Object = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n2 == null) {
                n2 = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "lock", n2);
            if (rtSpriteParent != null) {
                rtSpriteParent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = cast(centerFactorX, Float);
            pivot.centerFactorY = cast(centerFactorY, Float);
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (rtSpriteSmooth != null) {
                hSprite.smooth = rtSpriteSmooth;
            }
            this.lockIcon = hSprite;
            this._level.scroller.addChildAt(this.lockIcon, Const.DP_FOREGROUND);
        }
        if (!this.pickLocked && this.lockIcon != null) {
            var lockIcon2: HSprite = this.lockIcon;
            if (lockIcon2 != null && lockIcon2.parent != null) {
                lockIcon2.parent.removeChild(lockIcon2);
            }
            this.lockIcon = null;
        }
        if (this.lockIcon != null) {
            this.lockIcon.set_visible(this.visible);
            var lockIcon3: HSprite = this.lockIcon;
            lockIcon3.posChanged = true;
            var x: Float;
            if (this.spr != null) {
                x = this.spr.x;
            } else {
                x = (this.cx + this.xr) * 24.0;
            }
            @:bypassAccessor lockIcon3.x = x;
            lockIcon3.posChanged = true;
            var value2: Float;
            if (this.spr != null) {
                value2 = this.spr.y;
            } else {
                value2 = (this.cy + this.yr) * 24.0;
            }
            @:bypassAccessor lockIcon3.y = value2 - this.hei * 0.5;
        }
    }

    public override function dispose(): Void {
        super.dispose();
        this.icon.removeChildren();
        var icon: Icon = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
        if (this.lockIcon != null) {
            var lockIcon: HSprite = this.lockIcon;
            if (lockIcon != null && lockIcon.parent != null) {
                lockIcon.parent.removeChild(lockIcon);
            }
            this.lockIcon = null;
        }
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (!this.landed) {
            this.landed = true;
            this.dy = -(0.1 + Math.random() * 0.04999999999999999);
            this.dr *= 0.2;
            if (floors > 0.2) {
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/env/hit_blade.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.25, null, null);
            }
            var icon: Icon = this.icon;
            var rotation: Float = icon.rotation;
            var iconRotation: Float = this.icon.rotation;
            var value: Float = 0.0;
            while (value < -3.141592653589793) {
                value += 6.283185307179586;
            }
            while (value > 3.141592653589793) {
                value -= 6.283185307179586;
            }
            var iconRotation2: Float = iconRotation;
            while (iconRotation2 < -3.141592653589793) {
                iconRotation2 += 6.283185307179586;
            }
            while (iconRotation2 > 3.141592653589793) {
                iconRotation2 -= 6.283185307179586;
            }
            var value2: Float = value - iconRotation2;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            icon.rotation = rotation + value2 * 0.5;
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
            var flag: Bool;
        if (super.canBeActivated(by) && this.visible) {
            if (by._level != null) {
                var levelMap: LevelMap;
                if (by._level == null) {
                    levelMap = null;
                } else {
                    levelMap = by._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (by._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = by._level.map;
                    }
                    var byCx: Int;
                    byCx = by.cx;
                    var n: Int;
                    n = by.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(byCx, n)) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = by._level.map;
                            }
                            cx = by.cx;
                            cy = by.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
            var flag2: Bool;
        if (flag) {
            var levelMap4: LevelMap;
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if (!(levelMap4.hasColl(cx2, cy2))) {
                var hasColl: Bool;
                var rtFlag:Bool = false;
                var rtLimit:Null<Int> = null;
                var rtOwner:Entity = by;
                if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                    var levelMap5: LevelMap;
                    if (by._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = by._level.map;
                    }
                    var cx3: Int;
                    cx3 = this.cx;
                    var cy3: Int;
                    cy3 = this.cy;
                    hasColl = levelMap5.hasColl(cx3, cy3);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    flag2 = by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
                } else {
                    var n2: Int;
                    n2 = Std.int((by.cx + by.xr) * 24.0 / 24.0);
                    var n3: Int;
                    n3 = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
                    var n4: Int;
                    n4 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var n5: Int;
                    n5 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    if (rtLimit != null) {
                        var n6: Int;
                        n6 = n2;
                        var n7: Int;
                        n7 = n3;
                        var n8: Int;
                        n8 = n4;
                        var n9: Int;
                        n9 = n5;
                        var levelMap7: LevelMap;
                        if (by._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = by._level.map;
                        }
                        var levelMap6: LevelMap;
                        var flag3: Bool;
                        if (!(n2 >= 0 && n2 < levelMap7.wid && n3 >= 0 && n3 < levelMap7.hei) || levelMap7.hasColl(n2, n3) && levelMap7.collisions[n2 + n3 * levelMap7.wid] & 4 == 0) {
                            if (rtFlag) {
                                if (by._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = by._level.map;
                                }
                                if (n2 >= 0 && n2 < levelMap6.wid && n3 >= 0 && n3 < levelMap6.hei) {
                                    if (levelMap6.collisions[n2 + n3 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n2, n3 + 1)) {
                                            var rtIndex = n3 - 1;
                                            flag3 = n2 >= 0 && n2 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n2 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag3 = true;
                                        }
                                    } else {
                                        flag3 = false;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = true;
                        }
                        var flag4: Bool;
                        if (!flag3) {
                            var levelMap8: LevelMap;
                            if (by._level == null) {
                                levelMap8 = null;
                            } else {
                                levelMap8 = by._level.map;
                            }
                            var rtLimit2: Int;
                            rtLimit2 = cast(rtLimit, Int);
                            var n10: Int;
                            n10 = n2 + n3 * levelMap8.wid;
                            if (n10 >= levelMap8.fastSpots.length) {
                                flag4 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap8.fastSpots[n10];
                                if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                            }
                        } else {
                            flag4 = true;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var levelMap9: LevelMap;
                            if (by._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = by._level.map;
                            }
                            var levelMap10: LevelMap;
                            var flag6: Bool;
                            if (!(n4 >= 0 && n4 < levelMap9.wid && n5 >= 0 && n5 < levelMap9.hei) || levelMap9.hasColl(n4, n5) && levelMap9.collisions[n4 + n5 * levelMap9.wid] & 4 == 0) {
                                if (rtFlag) {
                                    if (by._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = by._level.map;
                                    }
                                    if (n4 >= 0 && n4 < levelMap10.wid && n5 >= 0 && n5 < levelMap10.hei) {
                                        if (levelMap10.collisions[n4 + n5 * levelMap10.wid] & 8 != 0) {
                                            if (levelMap10.hasColl(n4, n5 + 1)) {
                                                var rtIndex = n5 - 1;
                                                flag6 = n4 >= 0 && n4 < levelMap10.wid && rtIndex >= 0 && rtIndex < levelMap10.hei && levelMap10.collisions[n4 + (rtIndex) * levelMap10.wid] & 512 != 0;
                                            } else {
                                                flag6 = true;
                                            }
                                        } else {
                                            flag6 = false;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = true;
                            }
                            var flag7: Bool;
                            if (!flag6) {
                                var levelMap11: LevelMap;
                                if (by._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = by._level.map;
                                }
                                var rtLimit3: Int;
                                rtLimit3 = cast(rtLimit, Int);
                                var n11: Int;
                                n11 = n4 + n5 * levelMap11.wid;
                                if (n11 >= levelMap11.fastSpots.length) {
                                    flag7 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap11.fastSpots[n11];
                                    if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag7 = true; } else { flag7 = false; }
                                }
                            } else {
                                flag7 = true;
                            }
                            flag5 = !flag7;
                        } else {
                            flag5 = true;
                        }
                        if (flag5) {
                            flag2 = false;
                        } else {
                            var n12: Int;
                            n12 = n5 - n3;
                            var n13: Int;
                            n13 = n4 - n2;
                            var n14: Int;
                            n14 = (n12 < 0 ? -n12 : n12);
                            var n15: Int;
                            n15 = (n13 < 0 ? -n13 : n13);
                            var flag8: Bool;
                            flag8 = n14 > n15;
                            if (flag8) {
                                n6 = n3;
                                n7 = n2;
                                n8 = n5;
                                n9 = n4;
                            }
                            if (n8 < n6) {
                                var n16: Int;
                                n16 = n6;
                                n6 = n8;
                                n8 = n16;
                                var n17: Int;
                                n17 = n7;
                                n7 = n9;
                                n9 = n17;
                            }
                            var n18: Int;
                            n18 = n8 - n6;
                            var n19: Int;
                            n19 = n9 - n7;
                            var n20: Int;
                            var n21: Int = (n19 < 0 ? -n19 : n19);
                            n20 = Math.floor(n21);
                            var n22: Int;
                            n22 = Math.floor(n18 / 2.0);
                            var n23: Int;
                            n23 = n7;
                            var n24: Int;
                            n24 = (n7 < n9 ? 1 : -1);
                            var flag9: Bool;
                            flag9 = true;
                            if (flag8) {
                                var n25: Int;
                                for (i in n6...(n8 + 1)) {
                                    var levelMap12: LevelMap;
                                    if (rtOwner._level == null) {
                                        levelMap12 = null;
                                    } else {
                                        levelMap12 = rtOwner._level.map;
                                    }
                                    var levelMap13: LevelMap;
                                    var flag10: Bool;
                                    if (!(n23 >= 0 && n23 < levelMap12.wid && i >= 0 && i < levelMap12.hei) || (n23 >= 0 && n23 < levelMap12.wid && i >= 0 && i < levelMap12.hei ? levelMap12.collisions[n23 + i * levelMap12.wid] & 1 != 0 : true) && levelMap12.collisions[n23 + i * levelMap12.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap13 = null;
                                            } else {
                                                levelMap13 = rtOwner._level.map;
                                            }
                                            if (n23 >= 0 && n23 < levelMap13.wid && i >= 0 && i < levelMap13.hei) {
                                                if (levelMap13.collisions[n23 + i * levelMap13.wid] & 8 != 0) {
                                                    if (levelMap13.hasColl(n23, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag10 = n23 >= 0 && n23 < levelMap13.wid && rtIndex >= 0 && rtIndex < levelMap13.hei && levelMap13.collisions[n23 + (rtIndex) * levelMap13.wid] & 512 != 0;
                                                    } else {
                                                        flag10 = true;
                                                    }
                                                } else {
                                                    flag10 = false;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = true;
                                    }
                                    var flag11: Bool;
                                    if (!flag10) {
                                        var levelMap14: LevelMap;
                                        if (rtOwner._level == null) {
                                            levelMap14 = null;
                                        } else {
                                            levelMap14 = rtOwner._level.map;
                                        }
                                        var rtLimit4: Int;
                                        rtLimit4 = cast(rtLimit, Int);
                                        var wid4: Int;
                                        var n26: Int;
                                        n26 = n23 + i * levelMap14.wid;
                                        if (n26 >= levelMap14.fastSpots.length) {
                                            flag11 = false;
                                        } else {
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap14.fastSpots[n26];
                                            if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                    if (!flag11) {
                                        flag9 = false;
                                        break;
                                    }
                                    var n27: Int;
                                    n27 = n22 - n20;
                                    n22 = n27;
                                    if (n27 < 0) {
                                        n23 += n24;
                                        n22 += n18;
                                    }
                                }
                            } else {
                                var n28: Int;
                                for (i2 in n6...(n8 + 1)) {
                                    var levelMap15: LevelMap;
                                    if (rtOwner._level == null) {
                                        levelMap15 = null;
                                    } else {
                                        levelMap15 = rtOwner._level.map;
                                    }
                                    var levelMap16: LevelMap;
                                    var flag12: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap15.wid && n23 >= 0 && n23 < levelMap15.hei) || (i2 >= 0 && i2 < levelMap15.wid && n23 >= 0 && n23 < levelMap15.hei ? levelMap15.collisions[i2 + n23 * levelMap15.wid] & 1 != 0 : true) && levelMap15.collisions[i2 + n23 * levelMap15.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap16 = null;
                                            } else {
                                                levelMap16 = rtOwner._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap16.wid && n23 >= 0 && n23 < levelMap16.hei) {
                                                if (levelMap16.collisions[i2 + n23 * levelMap16.wid] & 8 != 0) {
                                                    if (levelMap16.hasColl(i2, n23 + 1)) {
                                                        var rtIndex = n23 - 1;
                                                        flag12 = i2 >= 0 && i2 < levelMap16.wid && rtIndex >= 0 && rtIndex < levelMap16.hei && levelMap16.collisions[i2 + (rtIndex) * levelMap16.wid] & 512 != 0;
                                                    } else {
                                                        flag12 = true;
                                                    }
                                                } else {
                                                    flag12 = false;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    var flag13: Bool;
                                    if (!flag12) {
                                        var levelMap17: LevelMap;
                                        if (rtOwner._level == null) {
                                            levelMap17 = null;
                                        } else {
                                            levelMap17 = rtOwner._level.map;
                                        }
                                        var rtLimit5: Int;
                                        rtLimit5 = cast(rtLimit, Int);
                                        var wid7: Int;
                                        var n29: Int;
                                        n29 = i2 + n23 * levelMap17.wid;
                                        if (n29 >= levelMap17.fastSpots.length) {
                                            flag13 = false;
                                        } else {
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap17.fastSpots[n29];
                                            if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag13 = true; } else { flag13 = false; }
                                        }
                                    } else {
                                        flag13 = true;
                                    }
                                    if (!flag13) {
                                        flag9 = false;
                                        break;
                                    }
                                    var n30: Int;
                                    n30 = n22 - n20;
                                    n22 = n30;
                                    if (n30 < 0) {
                                        n23 += n24;
                                        n22 += n18;
                                    }
                                }
                            }
                            flag2 = flag9;
                        }
                    } else {
                        var n31: Int;
                        n31 = n2;
                        var n32: Int;
                        n32 = n3;
                        var n33: Int;
                        n33 = n4;
                        var n34: Int;
                        n34 = n5;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                        if (rtFlag) {
                            isPositionEmptyWithoutOneWay = by.isPositionEmptyWithoutOneWay;
                        } else {
                            isPositionEmptyWithoutOneWay = by.isPositionEmpty;
                        }
                        if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                            flag2 = false;
                        } else {
                            var n35: Int;
                            n35 = n5 - n3;
                            var n36: Int;
                            n36 = n4 - n2;
                            var n37: Int;
                            n37 = (n35 < 0 ? -n35 : n35);
                            var n38: Int;
                            n38 = (n36 < 0 ? -n36 : n36);
                            var flag14: Bool;
                            flag14 = n37 > n38;
                            if (flag14) {
                                n31 = n3;
                                n32 = n2;
                                n33 = n5;
                                n34 = n4;
                            }
                            if (n33 < n31) {
                                var n39: Int;
                                n39 = n31;
                                n31 = n33;
                                n33 = n39;
                                var n40: Int;
                                n40 = n32;
                                n32 = n34;
                                n34 = n40;
                            }
                            var n41: Int;
                            n41 = n33 - n31;
                            var n42: Int;
                            n42 = n34 - n32;
                            var n43: Int;
                            var n44: Int = (n42 < 0 ? -n42 : n42);
                            n43 = Math.floor(n44);
                            var n45: Int;
                            n45 = Math.floor(n41 / 2.0);
                            var n46: Int;
                            n46 = n32;
                            var n47: Int;
                            n47 = (n32 < n34 ? 1 : -1);
                            var flag15: Bool;
                            flag15 = true;
                            if (flag14) {
                                var n48: Int;
                                for (i3 in n31...(n33 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(n46, i3)) {
                                        flag15 = false;
                                        break;
                                    }
                                    var n49: Int;
                                    n49 = n45 - n43;
                                    n45 = n49;
                                    if (n49 < 0) {
                                        n46 += n47;
                                        n45 += n41;
                                    }
                                }
                            } else {
                                var n50: Int;
                                for (i4 in n31...(n33 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n46)) {
                                        flag15 = false;
                                        break;
                                    }
                                    var n51: Int;
                                    n51 = n45 - n43;
                                    n45 = n51;
                                    if (n51 < 0) {
                                        n46 += n47;
                                        n45 += n41;
                                    }
                                }
                            }
                            flag2 = flag15;
                        }
                    }
                }
            } else {
                flag2 = true;
            }
        } else {
            flag2 = false;
        }
        if (flag2 && !this.pickLocked) {
            return !this.cd.fastCheck.exists(425721856);
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var itemKind: tool.InventItemKind;
        var enumParam: String;
        super.onActivate(by, lp);
        if (this.life <= 0 || this.destroyed || this.pickLocked || this.cd.fastCheck.exists(425721856)) {
            return;
        }
        if (lp && !this.longPressPickup) {
            this.recycle(by);
        } else {
            if (lp == this.longPressPickup) {
                if (!this.item.isUsefulFor(by)) {
                    super.popError(GetText.inlineL113(Lang.t, "Pas utile pour l'instant", null), null);
                } else {
                    this.removeLargeTip(true);
                    itemKind = this.item.kind;
                    switch (itemKind) {
                        case Weapon(enumParam72):
                            enumParam = enumParam72;
                        case Active(enumParam73):
                            enumParam = enumParam73;
                        case Talisman(enumParam74):
                            enumParam = enumParam74;
                        case BagItem(enumParam75):
                            enumParam = enumParam75;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam76):
                            enumParam = enumParam76;
                        case PreciousLoot(enumParam77):
                            enumParam = enumParam77;
                        case Meta(enumParam78):
                            enumParam = enumParam78;
                        case Perk(enumParam79):
                            enumParam = enumParam79;
                        case Skin(enumParam80):
                            enumParam = enumParam80;
                        case Head(enumParam81):
                            enumParam = enumParam81;
                        case Aspect(enumParam82):
                            enumParam = enumParam82;
                        case BossRushStatueUnlock(enumParam83):
                            enumParam = enumParam83;
                    }
                    if (enumParam == "TridentMapQuarter") {
                        var audioRecv1 = this._level.lAudio;
                        var loader1: hxd.res.Loader = hxd.Res.get_loader();
                        audioRecv1.playEvent((cast loader1.loadCache("sfx/inter/pick_blueprint.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                    } else {
                        if (this.item.hasTag("Key")) {
                            var audioRecv = this._level.lAudio;
                            var loader: hxd.res.Loader = hxd.Res.get_loader();
                            audioRecv.playEvent((cast loader.loadCache("sfx/inter/pick_key.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
                        }
                    }
                    by.pickItem(this, this.item, null);
                }
            }
        }
    }

    public function recycle(by: en.Hero): Void {
        if (!this.longPressPickup && this.allowSale && this.item.canBeSold(null) && !this._level.game.isScoring() && !this._level.game.isTraining() && this._level.map.id != "RichterCastle") {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/inter/pick_sell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
            this._level.fx.itemSold((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
            var _createMoney: ((Int) -> Void) = (this_) -> {
        var e: en.Loot = en.Loot.create(LootType.MoneyGem(this_), this._level, this.cx, this.cy);
        e.allocateTo(by);
        e.dx = (0.03 + Math.random() * 0.12) * (Std.random(2) * 2 - 1);
        e.dy = -(0.2 + Math.random() * 0.39999999999999997);
        return;
    };
            var v: Int = this.item.getSellValue(null);
            super.popText(Lang.t.get("+::n:: {iconCoin@img}", { _n: v }), 16760576);
            var stacks: Int = (v < 6 ? v : 6);
            var value: Float = v / stacks;
            var stack: Int = Const.getIdealMobTier(Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0))));
            while (v > 0) {
                _createMoney(v < stack ? v : stack);
                var n: Int;
                n = v - stack;
                v = n;
                if (n <= 0) {
                    break;
                }
            }
            by.onItemRecycling(this.item);
            super.destroy();
        } else {
            super.popError(GetText.inlineL113(Lang.t, "Impossible de vendre cet objet.", null), null);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.icon.set_visible(!this.isOutOfGame && this.visible);
    }

    public function spawnFx(): Void {
        var flag: Bool;
        if (!this.item.hasAffix("InfectedFood") && !this.item.hasAffix("CursedFood")) {
            flag = false;
        } else {
            var cd2: tool.Cooldown = this.cd;
            var value: Float = 0.03 * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(-1786773504)) {
                flag2 = true;
            } else {
                cd2._setF(-1786773504, value, false);
                flag2 = false;
            }
            flag = !flag2;
        }
        if (flag) {
            this._level.fx.smellSmoke(this, 8825939, null);
        }
        var flag3: Bool;
        if (!this.item.hasAffix("InfectedFood") && !this.item.hasAffix("CursedFood") && !this.pickLocked) {
            var flag4: Bool;
            if (this._level != null) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag4 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
                            flag4 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag4 = false;
                        }
                    }
                } else {
                    flag4 = false;
                }
            } else {
                flag4 = false;
            }
            flag3 = flag4 || this.inArmory;
        } else {
            flag3 = false;
        }
        if (flag3 && !this.cd._hasSetF(608174080, 0.09 * this.cd.baseFps, false)) {
            this._level.fx.itemTierAura(this.icon.x, this.icon.y - this.hei * 0.5 + 3.0, this.item);
        }
        if (this.item.getUpgradeLevel() > 0 && !this.cd._hasSetF(627048448, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.itemUpgradeAura(this, this.icon.x, this.icon.y, this.item, this.midFx);
        }
    }

    public function replaceItem(newItem: tool.InventItem): Void {
        this.item = newItem;
        var item: h2d.Tile;
        switch (this.item.kind) {
            case Weapon(enumParam69):
                item = Assets.getItem(enumParam69);
            case Active(enumParam70):
                item = Assets.getItem(enumParam70);
            case Talisman(enumParam71):
                item = Assets.getItem(enumParam71);
            case BagItem(enumParam72):
                item = Assets.getItem(enumParam72);
            case __D_Passive:
                item = null;
            case Consumable(enumParam73):
                item = Assets.getItem(enumParam73);
            case PreciousLoot(enumParam74):
                item = Assets.getItem(enumParam74);
            case Meta(enumParam75):
                item = Assets.getItem(enumParam75);
            case Perk(enumParam76):
                item = Assets.getItem(enumParam76);
            case Skin(enumParam77):
                item = Assets.getItem(enumParam77);
            case Head(enumParam78):
                item = Assets.getItem(enumParam78);
            case Aspect(enumParam79):
                item = Assets.getItem(enumParam79);
            case BossRushStatueUnlock(enumParam80):
                item = Assets.getItem(enumParam80);
        }
        this.icon.tile = item;
        var iconTile: h2d.Tile = this.icon.tile;
        iconTile.dx = -Std.int(0.5 * iconTile.width);
        iconTile.dy = -Std.int(iconTile.height);
        if (this.isOnScreen) {
            this._level.fx.smokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 12533951, null, null);
        }
    }

    public function patchUsingOptions(): Void {
        if (this.item == null) {
            return;
        }
        if (this.item.isWrongHealingKind()) {
            this.replaceItem(tool.InventItem.fixHealingKind(this.item));
            this.minimapTracking();
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero.focused != null && this == gameHero.focused) {
                this._level.game.hero.clearFocus();
            }
        }
    }

    public override function onDropAsLoot(): Void {
        var enumParam: String;
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        var flag4: Bool;
        var item: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var value: Null<Float>;
        var value2: Null<Float>;
        super.onDropAsLoot();
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam291):
                enumParam = enumParam291;
            case Active(enumParam292):
                enumParam = enumParam292;
            case Talisman(enumParam293):
                enumParam = enumParam293;
            case BagItem(enumParam294):
                enumParam = enumParam294;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam295):
                enumParam = enumParam295;
            case PreciousLoot(enumParam296):
                enumParam = enumParam296;
            case Meta(enumParam297):
                enumParam = enumParam297;
            case Perk(enumParam298):
                enumParam = enumParam298;
            case Skin(enumParam299):
                enumParam = enumParam299;
            case Head(enumParam300):
                enumParam = enumParam300;
            case Aspect(enumParam301):
                enumParam = enumParam301;
            case BossRushStatueUnlock(enumParam302):
                enumParam = enumParam302;
        }
        var enumParam2: String = "AnyUp";
        if (enumParam != "AnyUp") {
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam303):
                    enumParam2 = enumParam303;
                case Active(enumParam304):
                    enumParam2 = enumParam304;
                case Talisman(enumParam305):
                    enumParam2 = enumParam305;
                case BagItem(enumParam306):
                    enumParam2 = enumParam306;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam307):
                    enumParam2 = enumParam307;
                case PreciousLoot(enumParam308):
                    enumParam2 = enumParam308;
                case Meta(enumParam309):
                    enumParam2 = enumParam309;
                case Perk(enumParam310):
                    enumParam2 = enumParam310;
                case Skin(enumParam311):
                    enumParam2 = enumParam311;
                case Head(enumParam312):
                    enumParam2 = enumParam312;
                case Aspect(enumParam313):
                    enumParam2 = enumParam313;
                case BossRushStatueUnlock(enumParam314):
                    enumParam2 = enumParam314;
            }
            flag = enumParam2 == "BTUp";
        } else {
            flag = true;
        }
        if (!flag) {
            var itemKind3: tool.InventItemKind = this.item.kind;
            switch (itemKind3) {
                case Weapon(enumParam315):
                    enumParam2 = enumParam315;
                case Active(enumParam316):
                    enumParam2 = enumParam316;
                case Talisman(enumParam317):
                    enumParam2 = enumParam317;
                case BagItem(enumParam318):
                    enumParam2 = enumParam318;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam319):
                    enumParam2 = enumParam319;
                case PreciousLoot(enumParam320):
                    enumParam2 = enumParam320;
                case Meta(enumParam321):
                    enumParam2 = enumParam321;
                case Perk(enumParam322):
                    enumParam2 = enumParam322;
                case Skin(enumParam323):
                    enumParam2 = enumParam323;
                case Head(enumParam324):
                    enumParam2 = enumParam324;
                case Aspect(enumParam325):
                    enumParam2 = enumParam325;
                case BossRushStatueUnlock(enumParam326):
                    enumParam2 = enumParam326;
            }
            flag2 = enumParam2 == "BSUp";
        } else {
            flag2 = true;
        }
        if (!flag2) {
            var itemKind4: tool.InventItemKind = this.item.kind;
            switch (itemKind4) {
                case Weapon(enumParam327):
                    enumParam2 = enumParam327;
                case Active(enumParam328):
                    enumParam2 = enumParam328;
                case Talisman(enumParam329):
                    enumParam2 = enumParam329;
                case BagItem(enumParam330):
                    enumParam2 = enumParam330;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam331):
                    enumParam2 = enumParam331;
                case PreciousLoot(enumParam332):
                    enumParam2 = enumParam332;
                case Meta(enumParam333):
                    enumParam2 = enumParam333;
                case Perk(enumParam334):
                    enumParam2 = enumParam334;
                case Skin(enumParam335):
                    enumParam2 = enumParam335;
                case Head(enumParam336):
                    enumParam2 = enumParam336;
                case Aspect(enumParam337):
                    enumParam2 = enumParam337;
                case BossRushStatueUnlock(enumParam338):
                    enumParam2 = enumParam338;
            }
            flag3 = enumParam2 == "TSUp";
        } else {
            flag3 = true;
        }
        if (!flag3) {
            var itemKind5: tool.InventItemKind = this.item.kind;
            switch (itemKind5) {
                case Weapon(enumParam339):
                    enumParam2 = enumParam339;
                case Active(enumParam340):
                    enumParam2 = enumParam340;
                case Talisman(enumParam341):
                    enumParam2 = enumParam341;
                case BagItem(enumParam342):
                    enumParam2 = enumParam342;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam343):
                    enumParam2 = enumParam343;
                case PreciousLoot(enumParam344):
                    enumParam2 = enumParam344;
                case Meta(enumParam345):
                    enumParam2 = enumParam345;
                case Perk(enumParam346):
                    enumParam2 = enumParam346;
                case Skin(enumParam347):
                    enumParam2 = enumParam347;
                case Head(enumParam348):
                    enumParam2 = enumParam348;
                case Aspect(enumParam349):
                    enumParam2 = enumParam349;
                case BossRushStatueUnlock(enumParam350):
                    enumParam2 = enumParam350;
            }
            flag4 = enumParam2 == "QuarterUp";
        } else {
            flag4 = true;
        }
        if (flag4) {
            var rtPaired6120Obj = this._level.lAudio;
            var rtPaired6120Loader = hxd.Res.get_loader();
            rtPaired6120Obj.playEventAt((cast rtPaired6120Loader.loadCache("sfx/inter/drop_scroll.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        } else {
            var itemKind6: tool.InventItemKind = this.item.kind;
            switch (itemKind6) {
                case Weapon(enumParam351):
                    enumParam2 = enumParam351;
                case Active(enumParam352):
                    enumParam2 = enumParam352;
                case Talisman(enumParam353):
                    enumParam2 = enumParam353;
                case BagItem(enumParam354):
                    enumParam2 = enumParam354;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam355):
                    enumParam2 = enumParam355;
                case PreciousLoot(enumParam356):
                    enumParam2 = enumParam356;
                case Meta(enumParam357):
                    enumParam2 = enumParam357;
                case Perk(enumParam358):
                    enumParam2 = enumParam358;
                case Skin(enumParam359):
                    enumParam2 = enumParam359;
                case Head(enumParam360):
                    enumParam2 = enumParam360;
                case Aspect(enumParam361):
                    enumParam2 = enumParam361;
                case BossRushStatueUnlock(enumParam362):
                    enumParam2 = enumParam362;
            }
            var enumParam3: String = "TridentMapQuarter";
            if (enumParam2 == "TridentMapQuarter") {
                var rtPaired7546Obj = this._level.lAudio;
                var rtPaired7546Loader = hxd.Res.get_loader();
                rtPaired7546Obj.playEventAt((cast rtPaired7546Loader.loadCache("sfx/inter/drop_blueprint.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            } else {
                item = this.item;
                if (item._itemData == null) {
                    dataItem = Data.item;
                    kind = item.kind;
                    switch (kind) {
                        case Weapon(enumParam363):
                            enumParam3 = enumParam363;
                        case Active(enumParam364):
                            enumParam3 = enumParam364;
                        case Talisman(enumParam365):
                            enumParam3 = enumParam365;
                        case BagItem(enumParam366):
                            enumParam3 = enumParam366;
                        case __D_Passive:
                            enumParam3 = null;
                        case Consumable(enumParam367):
                            enumParam3 = enumParam367;
                        case PreciousLoot(enumParam368):
                            enumParam3 = enumParam368;
                        case Meta(enumParam369):
                            enumParam3 = enumParam369;
                        case Perk(enumParam370):
                            enumParam3 = enumParam370;
                        case Skin(enumParam371):
                            enumParam3 = enumParam371;
                        case Head(enumParam372):
                            enumParam3 = enumParam372;
                        case Aspect(enumParam373):
                            enumParam3 = enumParam373;
                        case BossRushStatueUnlock(enumParam374):
                            enumParam3 = enumParam374;
                    }
                    item._itemData = dataItem.byId.get(enumParam3);
                }
                if (item._itemData.group == 11) {
                    var rtPaired9345Obj = this._level.lAudio;
                    var rtPaired9345Loader = hxd.Res.get_loader();
                    rtPaired9345Obj.playEvent((cast rtPaired9345Loader.loadCache("sfx/inter/drop_goldbig.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                } else {
                    if (this.item.hasTag("Key")) {
                        var rtPaired9577Obj = this._level.lAudio;
                        var rtPaired9577Loader = hxd.Res.get_loader();
                        rtPaired9577Obj.playEvent((cast rtPaired9577Loader.loadCache("sfx/inter/drop_key.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                    } else {
                        if (this.item.isHealing()) {
                            var rtPaired9815Obj = this._level.lAudio;
                            var rtPaired9815Loader = hxd.Res.get_loader();
                            rtPaired9815Obj.playEventAt((cast rtPaired9815Loader.loadCache("sfx/inter/drop_food.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                        } else {
                            if (this.item.hasAffix("Legendary")) {
                                value = 0.3;
                                value2 = 0.7;
                                if (value2 == null) {
                                    value2 = 0.1;
                                }
                                if (value == null) {
                                    value = 0.35;
                                }
                                this._level.fx.customMask(16754176, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
                                var rtPaired10634Obj = this._level.lAudio;
                                var rtPaired10634Loader = hxd.Res.get_loader();
                                rtPaired10634Obj.playEventAt((cast rtPaired10634Loader.loadCache("sfx/inter/drop_legend.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        var self = this;
        var nextDir = (self.dir * -1 >= 0 ? 1 : -1);
        if (self.onDirChange != null && self.dir != nextDir) {
            self.onDirChange(nextDir);
        }
        @:bypassAccessor self.dir = nextDir;
        this.dx *= -1.0;
        this.dx += this.dir * 0.2;
    }

    public override function fixedUpdate(): Void {
        var rpOwner = this;
        var tier: { var color: Int; var icon: Rows.ItemRowIcon; var id: String; };
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var cx3: Int;
        var n: Int;
        var yr2: Float;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var n2: Int;
        var n3: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var cx4: Int;
        var n4: Int;
        var yr3: Float;
        var levelMap7: LevelMap;
        var levelMap8: LevelMap;
        var n5: Int;
        var n6: Int;
        var n7: Int;
        super.fixedUpdate();
            this.needsLongPress = this.longPressPickup || ((this._level.game.data.cgData != null && this._level.game.data.cgData.numRecycling >= 0 ? this._level.game.data.cgData.numRecycling > 0 : (this._level == null ? null : this._level.game.user).itemMeta.canRecycle()) && !this.longPressPickup && this.allowSale && this.item.canBeSold(null) && !this._level.game.isScoring() && !this._level.game.isTraining() && this._level.map.id != "RichterCastle");
        if (!this.cd._hasSetF(452984832, this.cd.baseFps, false)) {
            this.patchUsingOptions();
        }
        var flag: Bool;
        if (this.wasHidden) {
            var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var flag2: Bool;
            if (levelMap9.hasColl(cx2, cy2)) {
                var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                flag2 = levelMap10.collisions[this.cx + this.cy * levelMap10.wid] & 128 != 0;
            } else {
                flag2 = false;
            }
            var flag3: Bool = flag2 && !this.cd.fastCheck.exists(234881024);
            flag = !flag3;
        } else {
            flag = false;
        }
        if (flag) {
            this.wasHidden = false;
            this.visible = true;
            var fx2: Fx = this._level.fx;
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                    var enumParam: String;
                switch (kind2) {
                    case Weapon(enumParam1119):
                        enumParam = enumParam1119;
                    case Active(enumParam1120):
                        enumParam = enumParam1120;
                    case Talisman(enumParam1121):
                        enumParam = enumParam1121;
                    case BagItem(enumParam1122):
                        enumParam = enumParam1122;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1123):
                        enumParam = enumParam1123;
                    case PreciousLoot(enumParam1124):
                        enumParam = enumParam1124;
                    case Meta(enumParam1125):
                        enumParam = enumParam1125;
                    case Perk(enumParam1126):
                        enumParam = enumParam1126;
                    case Skin(enumParam1127):
                        enumParam = enumParam1127;
                    case Head(enumParam1128):
                        enumParam = enumParam1128;
                    case Aspect(enumParam1129):
                        enumParam = enumParam1129;
                    case BossRushStatueUnlock(enumParam1130):
                        enumParam = enumParam1130;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            var n8: Int;
            if (item3._itemData.tier1 == null) {
                n8 = 11648214;
            } else {
                if (item3._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item3.kind;
                    var enumParam: String;
                    switch (kind3) {
                        case Weapon(enumParam1131):
                            enumParam = enumParam1131;
                        case Active(enumParam1132):
                            enumParam = enumParam1132;
                        case Talisman(enumParam1133):
                            enumParam = enumParam1133;
                        case BagItem(enumParam1134):
                            enumParam = enumParam1134;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1135):
                            enumParam = enumParam1135;
                        case PreciousLoot(enumParam1136):
                            enumParam = enumParam1136;
                        case Meta(enumParam1137):
                            enumParam = enumParam1137;
                        case Perk(enumParam1138):
                            enumParam = enumParam1138;
                        case Skin(enumParam1139):
                            enumParam = enumParam1139;
                        case Head(enumParam1140):
                            enumParam = enumParam1140;
                        case Aspect(enumParam1141):
                            enumParam = enumParam1141;
                        case BossRushStatueUnlock(enumParam1142):
                            enumParam = enumParam1142;
                    }
                    item3._itemData = dataItem2.byId.get(enumParam);
                }
                tier = (item3._itemData : Data.Item).tier1;
                var options: Options;
                if (Main.ME == null) {
                    options = null;
                } else {
                    options = Main.ME.options;
                }
                var tierColor: Int;
                if (options != null) {
                    var options2: Options;
                    if (Main.ME == null) {
                        options2 = null;
                    } else {
                        options2 = Main.ME.options;
                    }
                    tierColor = options2.getTierColor(tier.id);
                } else {
                    tierColor = tier.color;
                }
                n8 = tierColor;
            }
            fx2.lootSpawn(this, 1.5, 3, n8);
        }
        var flag4: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        var flag5: Bool;
        if (flag4 && !this.cd._hasSetF(467664896, 0.35 * this.cd.baseFps, false)) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item4.kind;
                    var enumParam: String;
                switch (kind4) {
                    case Weapon(enumParam1143):
                        enumParam = enumParam1143;
                    case Active(enumParam1144):
                        enumParam = enumParam1144;
                    case Talisman(enumParam1145):
                        enumParam = enumParam1145;
                    case BagItem(enumParam1146):
                        enumParam = enumParam1146;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1147):
                        enumParam = enumParam1147;
                    case PreciousLoot(enumParam1148):
                        enumParam = enumParam1148;
                    case Meta(enumParam1149):
                        enumParam = enumParam1149;
                    case Perk(enumParam1150):
                        enumParam = enumParam1150;
                    case Skin(enumParam1151):
                        enumParam = enumParam1151;
                    case Head(enumParam1152):
                        enumParam = enumParam1152;
                    case Aspect(enumParam1153):
                        enumParam = enumParam1153;
                    case BossRushStatueUnlock(enumParam1154):
                        enumParam = enumParam1154;
                }
                item4._itemData = dataItem3.byId.get(enumParam);
            }
            flag5 = item4._itemData.group != 11;
        } else {
            flag5 = false;
        }
        if (flag5) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
                var flag6: Bool;
                if (e != this && this.cx == e.cx && this.cy == e.cy) {
                    var value = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    flag6 = !value;
                } else {
                    flag6 = true;
                }
                if (!flag6) {
                    if (e.affects[31].length <= 0) {
                        continue;
                    }
                    var dir: Int = this.dir;
                    super.bump(dir * this.deinterlaceBumpStrength * (0.9 + Math.random() * 0.20000000000000007), -0.15, null);
                    this.landed = false;
                    e.cd._setF(467664896, 0.4 * e.cd.baseFps, false);
                    this.cd._setF(467664896, 0.1 * this.cd.baseFps, false);
                }
            }
        }
        var flag7: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag7) {
            this.dx *= 0.8;
            this.bdx *= 0.8;
        }
        var flag8: Bool;
        if (!this.pickLocked && this.pickOnTouch) {
            var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
            var cx5: Int = this.cx;
            var cy3: Int = this.cy;
            flag8 = !(levelMap11.hasColl(cx5, cy3));
        } else {
            flag8 = false;
        }
        var flag9: Bool;
        if (flag8 && !this.cd.fastCheck.exists(232783872) && this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            flag9 = gameHero.life > 0 && !gameHero.destroyed;
        } else {
            flag9 = false;
        }
        var flag10: Bool;
        if (flag9) {
            var gameHero2: en.Hero = this._level.game.hero;
            var value2: Float;
            if (gameHero2 == null) {
                value2 = 99999.0;
            } else {
                var value3: Float = (this.cx + this.xr) * 24.0;
                var value4: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var value5: Float = (gameHero2.cx + gameHero2.xr) * 24.0;
                var value6: Float = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
                value2 = Math.sqrt((value3 - value5) * (value3 - value5) + (value4 - value6) * (value4 - value6));
            }
            flag10 = value2 <= (24.0 : Float) * 0.8;
        } else {
            flag10 = false;
        }
        if (flag10) {
            this.onActivate(this._level.game.hero, false);
        }
        var flag11: Bool;
        if (this.collisionMode != CollisionMode.None && this.collisionMode != CollisionMode.IgnoreWalls) {
            var levelMap12: LevelMap = (this._level == null ? null : this._level.map);
            var cx6: Int = this.cx;
            var cy4: Int = this.cy;
            var flag12: Bool;
            if (levelMap12.hasColl(cx6, cy4)) {
                var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                flag12 = levelMap13.collisions[this.cx + this.cy * levelMap13.wid] & 128 != 0;
            } else {
                flag12 = false;
            }
            var flag13: Bool = flag12 && !this.cd.fastCheck.exists(234881024);
            flag11 = !flag13;
        } else {
            flag11 = false;
        }
        var hasColl: Bool;
        if (flag11) {
            var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
            var cx7: Int = this.cx;
            var cy5: Int = this.cy;
            hasColl = levelMap14.hasColl(cx7, cy5);
        } else {
            hasColl = false;
        }
        var pt: h2d.col.IPoint;
        if (hasColl && !this.cd._hasSetF(-1784676352, 99999.0 * this.cd.baseFps, false)) {
            var inBlock: Bool = false;
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 9440) : Array<en.inter.HiddenBlock>)) {
                if (e1.cx == this.cx && e1.cy == this.cy) {
                    inBlock = true;
                    break;
                }
            }
            if (!inBlock) {
                var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper((cast Bresenham.getDisc(this.cx, this.cy, 8) : Array<h2d.col.IPoint>));
                for (i in 0...dh.elementsCount) {
                    var flag14: Bool;
                    if (!dh.all[i].out) {
                        var all: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i];
                        var item5: h2d.col.IPoint = all.item;
                        var item2: h2d.col.IPoint = item5;
                        var levelMap15: LevelMap = (rpOwner._level == null ? null : rpOwner._level.map);
                        var x2: Int = item2.x;
                        var y2: Int = item2.y;
                        if (x2 >= 0 && x2 < levelMap15.wid && y2 >= 0 && y2 < levelMap15.hei) {
                            flag14 = levelMap15.collisions[x2 + y2 * levelMap15.wid] & 1 != 0;
                        } else {
                            flag14 = true;
                        }
                    } else {
                        flag14 = false;
                    }
                    if (flag14) {
                        dh.all[i].out = true;
                    }
                }
                for (i2 in 0...dh.elementsCount) {
                    if (!dh.all[i2].out) {
                        var all2: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i2];
                        var item6: h2d.col.IPoint = all2.item;
                        var item7: h2d.col.IPoint = item6;
                        var cx8: Int = rpOwner.cx;
                        var cx9: Float = cx8;
                        var xr2: Float = rpOwner.xr;
                        var value7: Float = cx9 + xr2;
                        var cy6: Int = rpOwner.cy;
                        var cy7: Float = cy6;
                        var yr4: Float = rpOwner.yr;
                        var value8: Float = cy7 + yr4;
                        var value9: Float = value8 - 0.020833333333333332 * rpOwner.hei;
                        var x3: Int = item7.x;
                        var value10: Float = x3 + 0.5;
                        var y3: Int = item7.y;
                        var value11: Float = y3 + 0.5;
                        var all3: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i2];
                        all3.score += -Math.sqrt((value7 - value10) * (value7 - value10) + (value9 - value11) * (value9 - value11));
                    }
                }
                for (i3 in 0...dh.elementsCount) {
                    if (!dh.all[i3].out) {
                        var all4: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i3];
                        var item8: h2d.col.IPoint = all4.item;
                        var item9: h2d.col.IPoint = item8;
                        var levelMap16: LevelMap = (rpOwner._level == null ? null : rpOwner._level.map);
                        var x4: Int = item9.x;
                        var y4: Int = item9.y;
                        var n9: Int = y4 + 1;
                        var all5: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i3];
                        var score2: Float = all5.score;
                        var flag15: Bool;
                        if (x4 >= 0 && x4 < levelMap16.wid && n9 >= 0 && n9 < levelMap16.hei) {
                            flag15 = levelMap16.collisions[x4 + n9 * levelMap16.wid] & 1 != 0;
                        } else {
                            flag15 = true;
                        }
                        all5.score = score2 + (flag15 ? 5.0 : 0.0);
                    }
                }
                pt = dh.getBest();
                if (pt != null) {
                    super.setPosCase(pt.x, pt.y, null, null);
                }
            }
        }
        var levelMap17: LevelMap = (this._level == null ? null : this._level.map);
        var spotK: Int = 12;
        var n10: Int = this.cx + (this.cy - 8) * levelMap17.wid;
        var flag16: Bool;
        if (n10 >= levelMap17.fastSpots.length) {
            flag16 = false;
        } else {
            var fastSpot: SpotFlags = levelMap17.fastSpots[n10];
            if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag16 = true; } else { flag16 = false; }
        }
        if (flag16) {
            var dh1: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper((cast Bresenham.getDisc(this.lastStablePt.cx, this.lastStablePt.cy, 8) : Array<h2d.col.IPoint>));
            for (i4 in 0...dh1.elementsCount) {
                var flag17: Bool;
                if (!dh1.all[i4].out) {
                    var all6: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh1.all[i4];
                    var item10: h2d.col.IPoint = all6.item;
                    var item11: h2d.col.IPoint = item10;
                    var levelMap18: LevelMap = (rpOwner._level == null ? null : rpOwner._level.map);
                    var x5: Int = item11.x;
                    var y5: Int = item11.y;
                    flag17 = !!levelMap18.hasColl(x5, y5);
                } else {
                    flag17 = false;
                }
                if (flag17) {
                    dh1.all[i4].out = true;
                }
            }
            for (i5 in 0...dh1.elementsCount) {
                if (!dh1.all[i5].out) {
                    var all7: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh1.all[i5];
                    var item12: h2d.col.IPoint = all7.item;
                    var item13: h2d.col.IPoint = item12;
                    var cx10: Int = rpOwner.cx;
                    var cx11: Float = cx10;
                    var xr3: Float = rpOwner.xr;
                    var value12: Float = cx11 + xr3;
                    var cy8: Int = rpOwner.cy;
                    var cy9: Float = cy8;
                    var yr5: Float = rpOwner.yr;
                    var value13: Float = cy9 + yr5;
                    var value14: Float = value13 - 0.020833333333333332 * rpOwner.hei;
                    var x6: Int = item13.x;
                    var value15: Float = x6 + 0.5;
                    var y6: Int = item13.y;
                    var value16: Float = y6 + 0.5;
                    var all8: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh1.all[i5];
                    all8.score += -Math.sqrt((value12 - value15) * (value12 - value15) + (value14 - value16) * (value14 - value16));
                }
            }
            for (i6 in 0...dh1.elementsCount) {
                if (!dh1.all[i6].out) {
                    var all9: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh1.all[i6];
                    var item14: h2d.col.IPoint = all9.item;
                    var item15: h2d.col.IPoint = item14;
                    var levelMap19: LevelMap = (rpOwner._level == null ? null : rpOwner._level.map);
                    var x7: Int = item15.x;
                    var y7: Int = item15.y;
                    var n11: Int = y7 + 1;
                    var all10: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh1.all[i6];
                    var score3: Float = all10.score;
                    var flag18: Bool;
                    if (x7 >= 0 && x7 < levelMap19.wid && n11 >= 0 && n11 < levelMap19.hei) {
                        flag18 = levelMap19.collisions[x7 + n11 * levelMap19.wid] & 1 != 0;
                    } else {
                        flag18 = true;
                    }
                    all10.score = score3 + (flag18 ? 10.0 : 0.0);
                }
            }
            for (i7 in 0...dh1.elementsCount) {
                if (!dh1.all[i7].out) {
                    var all11: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh1.all[i7];
                    var item16: h2d.col.IPoint = all11.item;
                    item16;
                    var all12: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh1.all[i7];
                    all12.score += Math.random() * 2.0;
                }
            }
            pt = dh1.getBest();
            if (pt != null) {
                var dir3: Int = ((this : en.inter.ItemDrop).dir * -1 >= 0 ? 1 : -1);
                if ((this : en.inter.ItemDrop).onDirChange != null && (this : en.inter.ItemDrop).dir != dir3) {
                    (this : en.inter.ItemDrop).onDirChange(dir3);
                }
                @:bypassAccessor (this : en.inter.ItemDrop).dir = dir3;
                super.setPosCase(pt.x, pt.y, null, null);
            } else {
                super.destroy();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ItemDrop.__eclids;
    }
}
