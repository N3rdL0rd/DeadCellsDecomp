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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ItemDrop);

    public var deinterlaceBumpStrength: Float;
    public var item: tool.InventItem;
    public var isNew: Bool;
    public var inArmory: Bool;
    public var floating: Bool;
    public var floatCpt: Float;
    public var landed: Bool;
    public var dr: Float;
    public var rspd: Float;
    public var dxAfterFloat: Null<Float>;
    public var dyAfterFloat: Null<Float>;
    public var allowSale: Bool;
    public var wasHidden: Bool;
    public var pickLocked: Bool;
    public var pickOnTouch: Bool;
    public var midFx: Bool;
    public var longPressPickup: Bool;
    public var icon: Icon;
    public var lockIcon: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, isNew: Bool, inArmory: Bool = false) {
        var var26: String = "";
        var var25: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var32: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var43: LevelMap;
        var var45: LevelMap;
        var var49: Bool;
        var var299: Bool;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var325: Int;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var tier12: { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; };
        var var54: Options;
        var var352: Options;
        var var356: Int;
        var var360: LevelMap;
        var var382: LevelMap;
        var var398: Bool;
        var var405: LevelMap;
        var var50: LevelMap;
        var var59: Bool;
        this.longPressPickup = false;
        this.pickOnTouch = false;
        this.dr = 0.0;
        this.landed = false;
        this.deinterlaceBumpStrength = 0.25;
        this.item = this.initItem(i);
        super(lvl, x, y);
        this.isNew = isNew;
        this.inArmory = inArmory;
        this.midFx = inArmory;
        var var72: Int = (Std.random(2) * 2 - 1 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var72) {
            this.onDirChange(var72);
        }
        this.dir = var72;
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
                    var26 = var24;
                    var25 = var24;
                case Active(var96):
                    var26 = var96;
                    var25 = var96;
                case Talisman(var97):
                    var26 = var97;
                    var25 = var97;
                case BagItem(var98):
                    var26 = var98;
                    var25 = var98;
                case __D_Passive:
                    var25 = null;
                case Consumable(var100):
                    var26 = var100;
                    var25 = var100;
                case PreciousLoot(var101):
                    var26 = var101;
                    var25 = var101;
                case Meta(var102):
                    var26 = var102;
                    var25 = var102;
                case Perk(var103):
                    var26 = var103;
                    var25 = var103;
                case Skin(var104):
                    var26 = var104;
                    var25 = var104;
                case Head(var105):
                    var26 = var105;
                    var25 = var105;
                case Aspect(var106):
                    var26 = var106;
                    var25 = var106;
                case BossRushStatueUnlock(var107):
                    var26 = var107;
                    var25 = var107;
            }
            i._itemData = dataItem.byId.get(var25);
        }
        if (i._itemData.group == 11) {
            this.xr = 0.2 + Math.random() * 0.6000000000000001;
        }
        this.yr = (inArmory ? 0.15 : 0.5);
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(var121):
                var26 = var121;
                var25 = var121;
            case Active(var122):
                var26 = var122;
                var25 = var122;
            case Talisman(var123):
                var26 = var123;
                var25 = var123;
            case BagItem(var124):
                var26 = var124;
                var25 = var124;
            case __D_Passive:
                var25 = null;
            case Consumable(var126):
                var26 = var126;
                var25 = var126;
            case PreciousLoot(var127):
                var26 = var127;
                var25 = var127;
            case Meta(var128):
                var26 = var128;
                var25 = var128;
            case Perk(var129):
                var26 = var129;
                var25 = var129;
            case Skin(var130):
                var26 = var130;
                var25 = var130;
            case Head(var131):
                var26 = var131;
                var25 = var131;
            case Aspect(var132):
                var26 = var132;
                var25 = var132;
            case BossRushStatueUnlock(var133):
                var26 = var133;
                var25 = var133;
        }
        if (var25 != null) {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem2 = Data.item;
                kind2 = item5.kind;
                switch (kind2) {
                    case Weapon(enumParam450):
                        var26 = enumParam450;
                    case Active(enumParam451):
                        var26 = enumParam451;
                    case Talisman(enumParam452):
                        var26 = enumParam452;
                    case BagItem(enumParam453):
                        var26 = enumParam453;
                    case __D_Passive:
                        var26 = null;
                    case Consumable(enumParam454):
                        var26 = enumParam454;
                    case PreciousLoot(enumParam455):
                        var26 = enumParam455;
                    case Meta(enumParam456):
                        var26 = enumParam456;
                    case Perk(enumParam457):
                        var26 = enumParam457;
                    case Skin(enumParam458):
                        var26 = enumParam458;
                    case Head(enumParam459):
                        var26 = enumParam459;
                    case Aspect(enumParam460):
                        var26 = enumParam460;
                    case BossRushStatueUnlock(enumParam461):
                        var26 = enumParam461;
                }
                item5._itemData = dataItem2.byId.get(var26);
            }
            var32 = cast(item5._itemData.commonProps.highActivationPriority, Bool);
        } else {
            var32 = false;
        }
        if (var32) {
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
                    var26 = enumParam462;
                case Active(enumParam463):
                    var26 = enumParam463;
                case Talisman(enumParam464):
                    var26 = enumParam464;
                case BagItem(enumParam465):
                    var26 = enumParam465;
                case __D_Passive:
                    var26 = null;
                case Consumable(enumParam466):
                    var26 = enumParam466;
                case PreciousLoot(enumParam467):
                    var26 = enumParam467;
                case Meta(enumParam468):
                    var26 = enumParam468;
                case Perk(enumParam469):
                    var26 = enumParam469;
                case Skin(enumParam470):
                    var26 = enumParam470;
                case Head(enumParam471):
                    var26 = enumParam471;
                case Aspect(enumParam472):
                    var26 = enumParam472;
                case BossRushStatueUnlock(enumParam473):
                    var26 = enumParam473;
            }
            item6._itemData = dataItem3.byId.get(var26);
        }
        if (cast(item6._itemData.commonProps.enableAutoPick, Bool)) {
            var cd2: tool.Cooldown = this.cd;
            var var191: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(232783872);
            if (get2 == null || var191 >= get2.frames || !false) {
                if (var191 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var191;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(232783872, var191);
                        cd2.fastCheck.set(232783872, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.pickOnTouch = true;
        } else {
            super.setAffectS(31, 99999.0);
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem4 = Data.item;
                kind4 = item3.kind;
                switch (kind4) {
                    case Weapon(enumParam474):
                        var26 = enumParam474;
                    case Active(enumParam475):
                        var26 = enumParam475;
                    case Talisman(enumParam476):
                        var26 = enumParam476;
                    case BagItem(enumParam477):
                        var26 = enumParam477;
                    case __D_Passive:
                        var26 = null;
                    case Consumable(enumParam478):
                        var26 = enumParam478;
                    case PreciousLoot(enumParam479):
                        var26 = enumParam479;
                    case Meta(enumParam480):
                        var26 = enumParam480;
                    case Perk(enumParam481):
                        var26 = enumParam481;
                    case Skin(enumParam482):
                        var26 = enumParam482;
                    case Head(enumParam483):
                        var26 = enumParam483;
                    case Aspect(enumParam484):
                        var26 = enumParam484;
                    case BossRushStatueUnlock(enumParam485):
                        var26 = enumParam485;
                }
                item3._itemData = dataItem4.byId.get(var26);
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
                    var26 = enumParam486;
                case Active(enumParam487):
                    var26 = enumParam487;
                case Talisman(enumParam488):
                    var26 = enumParam488;
                case BagItem(enumParam489):
                    var26 = enumParam489;
                case __D_Passive:
                    var26 = null;
                case Consumable(enumParam490):
                    var26 = enumParam490;
                case PreciousLoot(enumParam491):
                    var26 = enumParam491;
                case Meta(enumParam492):
                    var26 = enumParam492;
                case Perk(enumParam493):
                    var26 = enumParam493;
                case Skin(enumParam494):
                    var26 = enumParam494;
                case Head(enumParam495):
                    var26 = enumParam495;
                case Aspect(enumParam496):
                    var26 = enumParam496;
                case BossRushStatueUnlock(enumParam497):
                    var26 = enumParam497;
            }
            item7._itemData = dataItem5.byId.get(var26);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item7._itemData;
        this.floating = inf == null || inf.commonProps.disableFloatAnim != true;
        if (isNew) {
            if (this._level == null) {
                var43 = null;
            } else {
                var43 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if (cx2 < 0 || cx2 >= var43.wid || cy2 < 0 || cy2 >= var43.hei || var43.collisions[cx2 + cy2 * var43.wid] & 1 != 0) {
                if (this._level == null) {
                    var45 = null;
                } else {
                    var45 = this._level.map;
                }
                var49 = var45.collisions[this.cx + this.cy * var45.wid] & 128 != 0;
            } else {
                var49 = false;
            }
            var var297: Bool = var49 && !this.cd.fastCheck.exists(234881024);
            var299 = !var297;
        } else {
            var299 = false;
        }
        if (var299) {
            var fx2: Fx = this._level.fx;
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem6 = Data.item;
                kind6 = item4.kind;
                switch (kind6) {
                    case Weapon(enumParam498):
                        var26 = enumParam498;
                    case Active(enumParam499):
                        var26 = enumParam499;
                    case Talisman(enumParam500):
                        var26 = enumParam500;
                    case BagItem(enumParam501):
                        var26 = enumParam501;
                    case __D_Passive:
                        var26 = null;
                    case Consumable(enumParam502):
                        var26 = enumParam502;
                    case PreciousLoot(enumParam503):
                        var26 = enumParam503;
                    case Meta(enumParam504):
                        var26 = enumParam504;
                    case Perk(enumParam505):
                        var26 = enumParam505;
                    case Skin(enumParam506):
                        var26 = enumParam506;
                    case Head(enumParam507):
                        var26 = enumParam507;
                    case Aspect(enumParam508):
                        var26 = enumParam508;
                    case BossRushStatueUnlock(enumParam509):
                        var26 = enumParam509;
                }
                item4._itemData = dataItem6.byId.get(var26);
            }
            if (item4._itemData.tier1 == null) {
                var325 = 11648214;
            } else {
                if (item4._itemData == null) {
                    dataItem7 = Data.item;
                    kind7 = item4.kind;
                    switch (kind7) {
                        case Weapon(enumParam510):
                            var26 = enumParam510;
                        case Active(enumParam511):
                            var26 = enumParam511;
                        case Talisman(enumParam512):
                            var26 = enumParam512;
                        case BagItem(enumParam513):
                            var26 = enumParam513;
                        case __D_Passive:
                            var26 = null;
                        case Consumable(enumParam514):
                            var26 = enumParam514;
                        case PreciousLoot(enumParam515):
                            var26 = enumParam515;
                        case Meta(enumParam516):
                            var26 = enumParam516;
                        case Perk(enumParam517):
                            var26 = enumParam517;
                        case Skin(enumParam518):
                            var26 = enumParam518;
                        case Head(enumParam519):
                            var26 = enumParam519;
                        case Aspect(enumParam520):
                            var26 = enumParam520;
                        case BossRushStatueUnlock(enumParam521):
                            var26 = enumParam521;
                    }
                    item4._itemData = dataItem7.byId.get(var26);
                }
                tier12 = (item4._itemData : Data.Item).tier1;
                if (Main.ME == null) {
                    var54 = null;
                } else {
                    var54 = Main.ME.options;
                }
                if (var54 != null) {
                    if (Main.ME == null) {
                        var352 = null;
                    } else {
                        var352 = Main.ME.options;
                    }
                    var356 = var352.getTierColor(tier12.id);
                } else {
                    var356 = tier12.color;
                }
                var325 = var356;
            }
            fx2.lootSpawn(this, 1.5, 3, var325);
        }
        if (this._level == null) {
            var360 = null;
        } else {
            var360 = this._level.map;
        }
        var cx3: Int = this.cx;
        var cy3: Int = this.cy;
        if (cx3 < 0 || cx3 >= var360.wid || cy3 < 0 || cy3 >= var360.hei || var360.collisions[cx3 + cy3 * var360.wid] & 1 != 0) {
            if (this._level == null) {
                var382 = null;
            } else {
                var382 = this._level.map;
            }
            var398 = var382.collisions[this.cx + this.cy * var382.wid] & 128 != 0;
        } else {
            var398 = false;
        }
        this.wasHidden = var398 && !this.cd.fastCheck.exists(234881024);
        if (this._level == null) {
            var405 = null;
        } else {
            var405 = this._level.map;
        }
        var cx4: Int = this.cx;
        var cy4: Int = this.cy;
        if (cx4 < 0 || cx4 >= var405.wid || cy4 < 0 || cy4 >= var405.hei || var405.collisions[cx4 + cy4 * var405.wid] & 1 != 0) {
            if (this._level == null) {
                var50 = null;
            } else {
                var50 = this._level.map;
            }
            var59 = var50.collisions[this.cx + this.cy * var50.wid] & 128 != 0;
        } else {
            var59 = false;
        }
        if (var59 && !this.cd.fastCheck.exists(234881024)) {
            this.visible = false;
        }
        if (pr.Game.ME.hero != null) {
            this.lastStablePt = pr.Game.ME.hero.lastStablePt;
        }
        this.colLayer = 16;
    }

    public override function canUpdate(): Bool {
        var var3: LevelMap;
        var var24: LevelMap;
        var cx2: Int;
        var var26: Int;
        var yr2: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var50: LevelMap;
        var var52: Int;
        var var53: Int;
        if (!super.canUpdate()) {
            if (this._level != null) {
                if (this._level == null) {
                    var3 = null;
                } else {
                    var3 = this._level.map;
                }
                if (var3 != null) {
                    if (this._level == null) {
                        var24 = null;
                    } else {
                        var24 = this._level.map;
                    }
                    cx2 = this.cx;
                    var26 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[cx2 + var26 * var24.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var8 = null;
                        } else {
                            var8 = this._level.map;
                        }
                        groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var18 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var50 = null;
                                } else {
                                    var50 = this._level.map;
                                }
                                var52 = this.cx;
                                var53 = this.cy;
                                var18 = var52 >= 0 && var52 < var50.wid && var53 >= 0 && var53 < var50.hei && var50.collisions[var52 + var53 * var50.wid] & 512 != 0;
                            } else {
                                var18 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var50 = null;
                            } else {
                                var50 = this._level.map;
                            }
                            var52 = this.cx;
                            var53 = this.cy;
                            var18 = var52 >= 0 && var52 < var50.wid && var53 >= 0 && var53 < var50.hei && var50.collisions[var52 + var53 * var50.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
        } else {
            return true;
        }
        return !var18 && this.dy != 0.0;
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function initItem(i: tool.InventItem): tool.InventItem {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var10: String = "";
        var var13: Bool;
        if (i.hasAffix("Legendary")) {
            if (i._itemData == null) {
                dataItem = Data.item;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(enumParam57):
                        var10 = enumParam57;
                    case Active(enumParam58):
                        var10 = enumParam58;
                    case Talisman(enumParam59):
                        var10 = enumParam59;
                    case BagItem(enumParam60):
                        var10 = enumParam60;
                    case __D_Passive:
                        var10 = null;
                    case Consumable(enumParam61):
                        var10 = enumParam61;
                    case PreciousLoot(enumParam62):
                        var10 = enumParam62;
                    case Meta(enumParam63):
                        var10 = enumParam63;
                    case Perk(enumParam64):
                        var10 = enumParam64;
                    case Skin(enumParam65):
                        var10 = enumParam65;
                    case Head(enumParam66):
                        var10 = enumParam66;
                    case Aspect(enumParam67):
                        var10 = enumParam67;
                    case BossRushStatueUnlock(enumParam68):
                        var10 = enumParam68;
                }
                i._itemData = dataItem.byId.get(var10);
            }
            var13 = (i._itemData.commonProps : Data.Item_commonProps).legendaryForm != null;
        } else {
            var13 = false;
        }
        if (!var13) {
            return i;
        }
        if (i._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind2: tool.InventItemKind = i.kind;
            switch (iKind2) {
                case Weapon(enumParam69):
                    var10 = enumParam69;
                case Active(enumParam70):
                    var10 = enumParam70;
                case Talisman(enumParam71):
                    var10 = enumParam71;
                case BagItem(enumParam72):
                    var10 = enumParam72;
                case __D_Passive:
                    var10 = null;
                case Consumable(enumParam73):
                    var10 = enumParam73;
                case PreciousLoot(enumParam74):
                    var10 = enumParam74;
                case Meta(enumParam75):
                    var10 = enumParam75;
                case Perk(enumParam76):
                    var10 = enumParam76;
                case Skin(enumParam77):
                    var10 = enumParam77;
                case Head(enumParam78):
                    var10 = enumParam78;
                case Aspect(enumParam79):
                    var10 = enumParam79;
                case BossRushStatueUnlock(enumParam80):
                    var10 = enumParam80;
            }
            i._itemData = dataItem2.byId.get(var10);
        }
        var legForm: tool.InventItem = i.clone(true, i._itemData.commonProps.legendaryForm);
        return legForm;
    }

    public function floatForS(s: Float, dxAfter: Null<Float>, dyAfter: Null<Float>): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.inArmory) {
            return;
        }
        this.dxAfterFloat = dxAfter;
        this.dyAfterFloat = dyAfter;
        this.hasGravity = false;
        this.rspd = 0.0;
        var cd2: tool.Cooldown = this.cd;
        var var22: Float = Math.ffloor(s * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(912261120);
        if (get2 == null || var22 >= get2.frames || !false) {
            if (var22 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var22;
                } else {
                    cdInst = new tool.Cooldown.CdInst(912261120, var22);
                    cd2.fastCheck.set(912261120, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var var32: Float;
        var var40: Float;
        super.onCooldownEnd(k, idx);
        if (k == "itemFloat") {
            this.hasGravity = true;
            this.rspd = (0.01 + Math.random() * 0.019999999999999997) * (Std.random(2) * 2 - 1);
            if (this.dxAfterFloat == null) {
                var32 = (0.01 + Math.random() * 0.03) * (Std.random(2) * 2 - 1);
            } else {
                var32 = cast(this.dxAfterFloat, Float);
            }
            this.dx = var32;
            if (this.dyAfterFloat == null) {
                var40 = -(0.1 + Math.random() * 0.1);
            } else {
                var40 = cast(this.dyAfterFloat, Float);
            }
            this.dy = var40;
        }
    }

    public override function init(): Void {
        var var6: String = "";
        super.init();
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam21):
                var6 = enumParam21;
            case Active(enumParam22):
                var6 = enumParam22;
            case Talisman(enumParam23):
                var6 = enumParam23;
            case BagItem(enumParam24):
                var6 = enumParam24;
            case __D_Passive:
                var6 = null;
            case Consumable(enumParam25):
                var6 = enumParam25;
            case PreciousLoot(enumParam26):
                var6 = enumParam26;
            case Meta(enumParam27):
                var6 = enumParam27;
            case Perk(enumParam28):
                var6 = enumParam28;
            case Skin(enumParam29):
                var6 = enumParam29;
            case Head(enumParam30):
                var6 = enumParam30;
            case Aspect(enumParam31):
                var6 = enumParam31;
            case BossRushStatueUnlock(enumParam32):
                var6 = enumParam32;
        }
        if (tool.DLC.itemIsPressHidden(var6)) {
            super.destroy();
        }
    }

    public override function initGfx(): Void {
        var var11: LevelMap;
        var var57: LevelMap;
        var var15: Room;
        var var64: LevelMap;
        var var69: Room;
        var var71: LevelMap;
        var var9: Null<Int>;
        var var85: Float;
        var var92: Float;
        var var105: Float;
        var var36: Bool;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var134: Int;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var tier12: { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; };
        var var45: Options;
        var var161: Options;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var6: Null<Float> = 0.5;
        var var5: Float = cast 1;
        var var8: Null<Float> = var5;
        if (this._level == null) {
            var11 = null;
        } else {
            var11 = this._level.map;
        }
        var var13: String = "FakeBlackWall";
        var hasMarker2: Bool = var11.hasMarker("FakeBlackWall", this.cx, this.cy);
        if (!hasMarker2) {
            if (this._level == null) {
                var57 = null;
            } else {
                var57 = this._level.map;
            }
            var13 = "SecretBlackWall";
            var hasMarker3: Bool = var57.hasMarker("SecretBlackWall", this.cx, this.cy);
            if (!hasMarker3) {
                if (this._level == null) {
                    var15 = null;
                } else {
                    if (this._level == null) {
                        var64 = null;
                    } else {
                        var64 = this._level.map;
                    }
                    var15 = var64.getRoomAt(this.cx, this.cy);
                }
                if (var15 != null) {
                    if (this._level == null) {
                        var69 = null;
                    } else {
                        if (this._level == null) {
                            var71 = null;
                        } else {
                            var71 = this._level.map;
                        }
                        var69 = var71.getRoomAt(this.cx, this.cy);
                    }
                    if (var69.rTemplate == "PrisonArmory") {
                        var9 = Const.DP_ROOM_FRONT_HERO;
                    } else {
                        var9 = Const.DP_FOREGROUND;
                    }
                } else {
                    var9 = Const.DP_FOREGROUND;
                }
            } else {
                var9 = Const.DP_ROOM_FRONT_HERO;
            }
        } else {
            var9 = Const.DP_ROOM_FRONT_HERO;
        }
        super.initSprite(assetsGameElements, "empty", var6, var8, var9, null, null, null);
        super.set_easeSpritePos(true);
        var allowLight: Bool = true;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 21201) : Array<en.inter.ItemDrop>)) {
            if (e != this) {
                if (e == null) {
                    var5 = 99999.0;
                } else {
                    if (e == null) {
                        var85 = 99999.0;
                    } else {
                        var92 = this.cx + this.xr - (e.cx + e.xr);
                        var105 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var85 = var92 * var92 + var105 * var105;
                    }
                    var5 = Math.sqrt(var85);
                }
                var36 = var5 <= 3.0;
            } else {
                var36 = false;
            }
            if (var36 && e.cachedLights != null && e.cachedLights.length > 0) {
                allowLight = false;
                break;
            }
        }
        if (allowLight) {
            var l: tool.EntityLight = super.createConfLight("Item");
            var item2: tool.InventItem = this.item;
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam201):
                        var13 = enumParam201;
                    case Active(enumParam202):
                        var13 = enumParam202;
                    case Talisman(enumParam203):
                        var13 = enumParam203;
                    case BagItem(enumParam204):
                        var13 = enumParam204;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam205):
                        var13 = enumParam205;
                    case PreciousLoot(enumParam206):
                        var13 = enumParam206;
                    case Meta(enumParam207):
                        var13 = enumParam207;
                    case Perk(enumParam208):
                        var13 = enumParam208;
                    case Skin(enumParam209):
                        var13 = enumParam209;
                    case Head(enumParam210):
                        var13 = enumParam210;
                    case Aspect(enumParam211):
                        var13 = enumParam211;
                    case BossRushStatueUnlock(enumParam212):
                        var13 = enumParam212;
                }
                item2._itemData = dataItem.byId.get(var13);
            }
            if (item2._itemData.tier1 == null) {
                var134 = 11648214;
            } else {
                if (item2._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item2.kind;
                    switch (kind3) {
                        case Weapon(enumParam213):
                            var13 = enumParam213;
                        case Active(enumParam214):
                            var13 = enumParam214;
                        case Talisman(enumParam215):
                            var13 = enumParam215;
                        case BagItem(enumParam216):
                            var13 = enumParam216;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam217):
                            var13 = enumParam217;
                        case PreciousLoot(enumParam218):
                            var13 = enumParam218;
                        case Meta(enumParam219):
                            var13 = enumParam219;
                        case Perk(enumParam220):
                            var13 = enumParam220;
                        case Skin(enumParam221):
                            var13 = enumParam221;
                        case Head(enumParam222):
                            var13 = enumParam222;
                        case Aspect(enumParam223):
                            var13 = enumParam223;
                        case BossRushStatueUnlock(enumParam224):
                            var13 = enumParam224;
                    }
                    item2._itemData = dataItem2.byId.get(var13);
                }
                tier12 = (item2._itemData : Data.Item).tier1;
                if (Main.ME == null) {
                    var45 = null;
                } else {
                    var45 = Main.ME.options;
                }
                if (var45 != null) {
                    if (Main.ME == null) {
                        var161 = null;
                    } else {
                        var161 = Main.ME.options;
                    }
                    var134 = var161.getTierColor(tier12.id);
                } else {
                    var134 = tier12.color;
                }
            }
            l.invalidateDebug = true;
            l.l.setColor(var134);
        }
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam189):
                var13 = enumParam189;
            case Active(enumParam190):
                var13 = enumParam190;
            case Talisman(enumParam191):
                var13 = enumParam191;
            case BagItem(enumParam192):
                var13 = enumParam192;
            case __D_Passive:
                var13 = null;
            case Consumable(enumParam193):
                var13 = enumParam193;
            case PreciousLoot(enumParam194):
                var13 = enumParam194;
            case Meta(enumParam195):
                var13 = enumParam195;
            case Perk(enumParam196):
                var13 = enumParam196;
            case Skin(enumParam197):
                var13 = enumParam197;
            case Head(enumParam198):
                var13 = enumParam198;
            case Aspect(enumParam199):
                var13 = enumParam199;
            case BossRushStatueUnlock(enumParam200):
                var13 = enumParam200;
        }
        this.icon = Icon.createItemIcon(var13, null);
        this.icon.setCenterRatio(0.5, cast 1);
        this._level.scroller.addChildAt(this.icon, this.curLayer);
        this.updateAffixIcon();
    }

    public function updateAffixIcon(): Void {
        var var11: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var16: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var17: Bool;
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var affix: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var bmp: h2d.Bitmap = null;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam203):
                    var11 = enumParam203;
                case Active(enumParam204):
                    var11 = enumParam204;
                case Talisman(enumParam205):
                    var11 = enumParam205;
                case BagItem(enumParam206):
                    var11 = enumParam206;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam207):
                    var11 = enumParam207;
                case PreciousLoot(enumParam208):
                    var11 = enumParam208;
                case Meta(enumParam209):
                    var11 = enumParam209;
                case Perk(enumParam210):
                    var11 = enumParam210;
                case Skin(enumParam211):
                    var11 = enumParam211;
                case Head(enumParam212):
                    var11 = enumParam212;
                case Aspect(enumParam213):
                    var11 = enumParam213;
                case BossRushStatueUnlock(enumParam214):
                    var11 = enumParam214;
            }
            item3._itemData = dataItem.byId.get(var11);
        }
        var var49: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item3._itemData;
        if (var49.group != 4 && var49.group != 5 && var49.group != 6) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam215):
                        var11 = enumParam215;
                    case Active(enumParam216):
                        var11 = enumParam216;
                    case Talisman(enumParam217):
                        var11 = enumParam217;
                    case BagItem(enumParam218):
                        var11 = enumParam218;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam219):
                        var11 = enumParam219;
                    case PreciousLoot(enumParam220):
                        var11 = enumParam220;
                    case Meta(enumParam221):
                        var11 = enumParam221;
                    case Perk(enumParam222):
                        var11 = enumParam222;
                    case Skin(enumParam223):
                        var11 = enumParam223;
                    case Head(enumParam224):
                        var11 = enumParam224;
                    case Aspect(enumParam225):
                        var11 = enumParam225;
                    case BossRushStatueUnlock(enumParam226):
                        var11 = enumParam226;
                }
                item4._itemData = dataItem2.byId.get(var11);
            }
            var var75: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item4._itemData;
            var16 = var75.group == 0 || var75.group == 1 || var75.group == 2 || var75.group == 3;
        } else {
            var16 = true;
        }
        if (!var16) {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam227):
                        var11 = enumParam227;
                    case Active(enumParam228):
                        var11 = enumParam228;
                    case Talisman(enumParam229):
                        var11 = enumParam229;
                    case BagItem(enumParam230):
                        var11 = enumParam230;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam231):
                        var11 = enumParam231;
                    case PreciousLoot(enumParam232):
                        var11 = enumParam232;
                    case Meta(enumParam233):
                        var11 = enumParam233;
                    case Perk(enumParam234):
                        var11 = enumParam234;
                    case Skin(enumParam235):
                        var11 = enumParam235;
                    case Head(enumParam236):
                        var11 = enumParam236;
                    case Aspect(enumParam237):
                        var11 = enumParam237;
                    case BossRushStatueUnlock(enumParam238):
                        var11 = enumParam238;
                }
                item5._itemData = dataItem3.byId.get(var11);
            }
            var17 = item5._itemData.group == 7;
        } else {
            var17 = true;
        }
        if (var17) {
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
        } else {
            if (this.item.isHealing()) {
                if (this.item.hasAffix("InfectedFood")) {
                    bmp = new h2d.Bitmap(Assets.ui.getTile("iconNegativeAffix12", 0, (null : libs.heaps.slib.TileFlipMode)), null);
                } else {
                    if (this.item.hasAffix("CursedFood")) {
                        bmp = new h2d.Bitmap(Assets.ui.getTile("iconCursed12", 0, (null : libs.heaps.slib.TileFlipMode)), null);
                    }
                }
            }
        }
        if (bmp != null) {
            var bmpTile: h2d.Tile = bmp.tile;
            bmpTile.dx = -Std.int(0.0 * bmpTile.width);
            bmpTile.dy = -Std.int(bmpTile.height);
            bmp.posChanged = true;
            bmp.x = -11.0;
            bmp.posChanged = true;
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
        var var2: LevelMap;
        var var9: LevelMap;
        var var13: Bool;
        var var61: LevelMap;
        var minimap2: MiniMap;
        var itemKind: tool.InventItemKind;
        var var25: String = "";
        var var23: h2d.Tile = cast null;
        var itemKind2: tool.InventItemKind;
        super.minimapTracking();
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (cx2 < 0 || cx2 >= var2.wid || cy2 < 0 || cy2 >= var2.hei || var2.collisions[cx2 + cy2 * var2.wid] & 1 != 0) {
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            var13 = var9.collisions[this.cx + this.cy * var9.wid] & 128 != 0;
        } else {
            var13 = false;
        }
        if (!var13 || this.cd.fastCheck.exists(234881024)) {
            if (this._level == null) {
                var61 = null;
            } else {
                var61 = this._level.map;
            }
            if (!var61.hasMarker("NoMinimap", this.cx, this.cy)) {
                minimap2 = HUD.ME.minimap;
                itemKind = this.item.kind;
                switch (itemKind) {
                    case Weapon(var67):
                        var25 = var67;
                        var23 = Assets.getItem(var67);
                    case Active(var68):
                        var25 = var68;
                        var23 = Assets.getItem(var68);
                    case Talisman(var70):
                        var25 = var70;
                        var23 = Assets.getItem(var70);
                    case BagItem(var72):
                        var25 = var72;
                        var23 = Assets.getItem(var72);
                    case __D_Passive:
                        var23 = null;
                    case Consumable(var75):
                        var25 = var75;
                        var23 = Assets.getItem(var75);
                    case PreciousLoot(var77):
                        var25 = var77;
                        var23 = Assets.getItem(var77);
                    case Meta(var79):
                        var25 = var79;
                        var23 = Assets.getItem(var79);
                    case Perk(var81):
                        var25 = var81;
                        var23 = Assets.getItem(var81);
                    case Skin(var83):
                        var25 = var83;
                        var23 = Assets.getItem(var83);
                    case Head(var85):
                        var25 = var85;
                        var23 = Assets.getItem(var85);
                    case Aspect(var87):
                        var25 = var87;
                        var23 = Assets.getItem(var87);
                    case BossRushStatueUnlock(var89):
                        var25 = var89;
                        var23 = Assets.getItem(var89);
                }
                itemKind2 = this.item.kind;
                switch (itemKind2) {
                    case Weapon(enumParam108):
                        var25 = enumParam108;
                    case Active(enumParam109):
                        var25 = enumParam109;
                    case Talisman(enumParam110):
                        var25 = enumParam110;
                    case BagItem(enumParam111):
                        var25 = enumParam111;
                    case __D_Passive:
                        var25 = null;
                    case Consumable(enumParam112):
                        var25 = enumParam112;
                    case PreciousLoot(enumParam113):
                        var25 = enumParam113;
                    case Meta(enumParam114):
                        var25 = enumParam114;
                    case Perk(enumParam115):
                        var25 = enumParam115;
                    case Skin(enumParam116):
                        var25 = enumParam116;
                    case Head(enumParam117):
                        var25 = enumParam117;
                    case Aspect(enumParam118):
                        var25 = enumParam118;
                    case BossRushStatueUnlock(enumParam119):
                        var25 = enumParam119;
                }
                minimap2.track(this, null, null, null, null, var23, null, var25);
            }
        }
    }

    public override function onFocus(): Void {
        var var16: Float;
        var var77: Float;
        var var84: Float;
        var var97: Float;
        var var25: Bool;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var39: String = "";
        var var38: String = "";
        var item3: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var152: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var161: Bool;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var43: Bool;
        var item7: tool.InventItem;
        var kind5: tool.InventItemKind;
        var onlyName: String;
        var var51: String;
        var onlyName2: String;
        var var227: String;
        var onlyName3: String;
        var var237: String;
        var onlyName4: String;
        var var247: String;
        var onlyName5: String;
        var var258: String;
        var onlyName6: String;
        var var268: String;
        var onlyName7: String;
        var var278: String;
        var onlyName8: String;
        var var288: String;
        var onlyName9: String;
        var var298: String;
        var onlyName10: String;
        var var308: String;
        var onlyName11: String;
        var var318: String;
        var onlyName12: String;
        var var328: String;
        var item6: tool.InventItem;
        var var208: Null<Int>;
        super.onFocus();
        var var3: Array<en.Mob> = ([] : Array<en.Mob>);
        for (var13 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (var13._team != this._level.teamHero) {
                if (this == null) {
                    var16 = 99999.0;
                } else {
                    if (this == null) {
                        var77 = 99999.0;
                    } else {
                        var84 = var13.cx + var13.xr - (this.cx + this.xr);
                        var97 = var13.cy + var13.yr - 0.020833333333333332 * var13.hei - (this.cy + this.yr - 0.020833333333333332 * this.hei);
                        var77 = var84 * var84 + var97 * var97;
                    }
                    var16 = Math.sqrt(var77);
                }
                var25 = var16 <= (cast 10);
            } else {
                var25 = false;
            }
            if (var25 && var13.aTarget != null) {
                var3.push(var13);
            }
        }
        if (var3.length > 0 && !this.item.isHealing()) {
            return;
        }
        var tooltip: Tooltip = super.createLargeTip(null);
        if (this.item.getGroup() != 9) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem = Data.item;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(var37):
                        var39 = var37;
                        var38 = var37;
                    case Active(var111):
                        var39 = var111;
                        var38 = var111;
                    case Talisman(var112):
                        var39 = var112;
                        var38 = var112;
                    case BagItem(var113):
                        var39 = var113;
                        var38 = var113;
                    case __D_Passive:
                        var38 = null;
                    case Consumable(var115):
                        var39 = var115;
                        var38 = var115;
                    case PreciousLoot(var116):
                        var39 = var116;
                        var38 = var116;
                    case Meta(var117):
                        var39 = var117;
                        var38 = var117;
                    case Perk(var118):
                        var39 = var118;
                        var38 = var118;
                    case Skin(var119):
                        var39 = var119;
                        var38 = var119;
                    case Head(var120):
                        var39 = var120;
                        var38 = var120;
                    case Aspect(var121):
                        var39 = var121;
                        var38 = var121;
                    case BossRushStatueUnlock(var122):
                        var39 = var122;
                        var38 = var122;
                }
                item4._itemData = dataItem.byId.get(var38);
            }
            var var125: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item4._itemData;
            if (var125.group != 4 && var125.group != 5 && var125.group != 6) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item3.kind;
                    switch (kind3) {
                        case Weapon(var136):
                            var39 = var136;
                            var38 = var136;
                        case Active(var137):
                            var39 = var137;
                            var38 = var137;
                        case Talisman(var138):
                            var39 = var138;
                            var38 = var138;
                        case BagItem(var139):
                            var39 = var139;
                            var38 = var139;
                        case __D_Passive:
                            var38 = null;
                        case Consumable(var141):
                            var39 = var141;
                            var38 = var141;
                        case PreciousLoot(var142):
                            var39 = var142;
                            var38 = var142;
                        case Meta(var143):
                            var39 = var143;
                            var38 = var143;
                        case Perk(var144):
                            var39 = var144;
                            var38 = var144;
                        case Skin(var145):
                            var39 = var145;
                            var38 = var145;
                        case Head(var146):
                            var39 = var146;
                            var38 = var146;
                        case Aspect(var147):
                            var39 = var147;
                            var38 = var147;
                        case BossRushStatueUnlock(var148):
                            var39 = var148;
                            var38 = var148;
                    }
                    item3._itemData = dataItem2.byId.get(var38);
                }
                var152 = item3._itemData;
                var161 = var152.group == 0 || var152.group == 1 || var152.group == 2 || var152.group == 3;
            } else {
                var161 = true;
            }
            if (!var161) {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(var168):
                            var39 = var168;
                            var38 = var168;
                        case Active(var169):
                            var39 = var169;
                            var38 = var169;
                        case Talisman(var170):
                            var39 = var170;
                            var38 = var170;
                        case BagItem(var171):
                            var39 = var171;
                            var38 = var171;
                        case __D_Passive:
                            var38 = null;
                        case Consumable(var173):
                            var39 = var173;
                            var38 = var173;
                        case PreciousLoot(var174):
                            var39 = var174;
                            var38 = var174;
                        case Meta(var175):
                            var39 = var175;
                            var38 = var175;
                        case Perk(var176):
                            var39 = var176;
                            var38 = var176;
                        case Skin(var177):
                            var39 = var177;
                            var38 = var177;
                        case Head(var178):
                            var39 = var178;
                            var38 = var178;
                        case Aspect(var179):
                            var39 = var179;
                            var38 = var179;
                        case BossRushStatueUnlock(var180):
                            var39 = var180;
                            var38 = var180;
                    }
                    item5._itemData = dataItem3.byId.get(var38);
                }
                var43 = item5._itemData.group == 7;
            } else {
                var43 = true;
            }
            if (!var43 && !this.item.isHealing()) {
                item7 = this.item;
                kind5 = item7.kind;
                switch (kind5) {
                    case Weapon(_):
                        onlyName = item7.getOnlyName(false);
                        if (item7.hasLevels()) {
                            var51 = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            var51 = "";
                        }
                        var39 = (onlyName : LocaleString).add(var51);
                    case Active(_):
                        onlyName2 = item7.getOnlyName(false);
                        if (item7.hasLevels()) {
                            var227 = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            var227 = "";
                        }
                        var39 = (onlyName2 : LocaleString).add(var227);
                    case Talisman(_):
                        onlyName3 = item7.getOnlyName(false);
                        if (item7.hasLevels()) {
                            var237 = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            var237 = "";
                        }
                        var39 = (onlyName3 : LocaleString).add(var237);
                    case BagItem(_):
                        onlyName4 = item7.getOnlyName(false);
                        if (item7.hasLevels()) {
                            var247 = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            var247 = "";
                        }
                        var39 = (onlyName4 : LocaleString).add(var247);
                    case __D_Passive:
                        var39 = "";
                    case Consumable(_):
                        onlyName5 = item7.getOnlyName(false);
                        if (item7.hasLevels()) {
                            var258 = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            var258 = "";
                        }
                        var39 = (onlyName5 : LocaleString).add(var258);
                    case PreciousLoot(_):
                        onlyName6 = item7.getOnlyName(false);
                        if (item7.hasLevels()) {
                            var268 = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            var268 = "";
                        }
                        var39 = (onlyName6 : LocaleString).add(var268);
                    case Meta(_):
                        onlyName7 = item7.getOnlyName(false);
                        if (item7.hasLevels()) {
                            var278 = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            var278 = "";
                        }
                        var39 = (onlyName7 : LocaleString).add(var278);
                    case Perk(_):
                        onlyName8 = item7.getOnlyName(false);
                        if (item7.hasLevels()) {
                            var288 = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            var288 = "";
                        }
                        var39 = (onlyName8 : LocaleString).add(var288);
                    case Skin(_):
                        onlyName9 = item7.getOnlyName(false);
                        if (item7.hasLevels()) {
                            var298 = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            var298 = "";
                        }
                        var39 = (onlyName9 : LocaleString).add(var298);
                    case Head(_):
                        onlyName10 = item7.getOnlyName(false);
                        if (item7.hasLevels()) {
                            var308 = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            var308 = "";
                        }
                        var39 = (onlyName10 : LocaleString).add(var308);
                    case Aspect(_):
                        onlyName11 = item7.getOnlyName(false);
                        if (item7.hasLevels()) {
                            var318 = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            var318 = "";
                        }
                        var39 = (onlyName11 : LocaleString).add(var318);
                    case BossRushStatueUnlock(_):
                        onlyName12 = item7.getOnlyName(false);
                        if (item7.hasLevels()) {
                            var328 = (" " : LocaleString).add(item7.getNameSuffix());
                        } else {
                            var328 = "";
                        }
                        var39 = (onlyName12 : LocaleString).add(var328);
                }
                tooltip.title(var39);
                tooltip.text(this.item.getGameplayDesc(null), null, null);
                if (!this.longPressPickup && this.allowSale && this.item.canBeSold(null) && !this._level.game.isScoring() && !this._level.game.isTraining() && this._level.map.id != "RichterCastle") {
                    tooltip.takeAndSell(GetText.inlineL113(Lang.t, "Ramasser", null), GetText.inlineL113(Lang.t, "Recycler ({::v::@GO}{iconCoin@img})", { _v: this.item.getSellValue(null) }));
                } else {
                    tooltip.activate(GetText.inlineL113(Lang.t, "Ramasser", null), null, this.longPressPickup);
                }
            } else {
                tooltip.set_uMaxWid(200.0);
                tooltip.clampInScreen = true;
                item6 = this.item;
                if (!this.longPressPickup && this.allowSale && this.item.canBeSold(null) && !this._level.game.isScoring() && !this._level.game.isTraining() && this._level.map.id != "RichterCastle") {
                    var208 = this.item.getSellValue(null);
                } else {
                    var208 = null;
                }
                tooltip.newItem(item6, null, var208);
                this._level.game.hud.showCanBeEquippedHighlightFor(this.item);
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
        var var8: LevelMap;
        var var68: LevelMap;
        var var9: Int;
        var var70: Int;
        var yr2: Float;
        var var13: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var94: LevelMap;
        var var96: Int;
        var var97: Int;
        var var20: Float;
        var var131: LevelMap;
        var var134: LevelMap;
        var var138: Int;
        var yr3: Float;
        var var158: LevelMap;
        var var30: Bool;
        var var170: LevelMap;
        var var172: Int;
        var var173: Int;
        var var237: LevelMap;
        var var240: LevelMap;
        var var244: Int;
        var yr4: Float;
        var var264: LevelMap;
        var groundYr2: Float;
        var var298: Bool;
        var var278: LevelMap;
        var var280: Int;
        var var281: Int;
        var var299: Bool;
        var icon5: Icon;
        var dx2: Float;
        var var311: Float;
        var icon6: Icon;
        var icon7: Icon;
        var var325: Float;
        var dr3: Float;
        var var39: Bool;
        var icon4: Icon;
        var var383: Float;
        var var392: Float;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= 5.0;
        super.set_sprAlpha((this.pickLocked ? 0.4 : 1.0));
        if (!this.pickLocked) {
            if (this._level != null) {
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                if (var8 != null) {
                    if (this._level == null) {
                        var68 = null;
                    } else {
                        var68 = this._level.map;
                    }
                    var9 = this.cx;
                    var70 = this.cy + 1;
                    if (var9 < 0 || var9 >= var68.wid || var70 < 0 || var70 >= var68.hei || var68.collisions[var9 + var70 * var68.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var13 = null;
                        } else {
                            var13 = this._level.map;
                        }
                        groundYr = var13.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var21 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var94 = null;
                                } else {
                                    var94 = this._level.map;
                                }
                                var96 = this.cx;
                                var97 = this.cy;
                                var21 = var96 >= 0 && var96 < var94.wid && var97 >= 0 && var97 < var94.hei && var94.collisions[var96 + var97 * var94.wid] & 512 != 0;
                            } else {
                                var21 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var94 = null;
                            } else {
                                var94 = this._level.map;
                            }
                            var96 = this.cx;
                            var97 = this.cy;
                            var21 = var96 >= 0 && var96 < var94.wid && var97 >= 0 && var97 < var94.hei && var94.collisions[var96 + var97 * var94.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (var21 && this.floating) {
            var spr3: HSprite = this.spr;
            var y2: Float = spr3.y;
            var20 = Math.sin(this.__uid + this.floatCpt * 0.1) * 2.0;
            spr3.posChanged = true;
            spr3.y = y2 + var20;
            this.floatCpt += super.get_tmod();
        }
        var icon2: Icon = this.icon;
        icon2.posChanged = true;
        icon2.x = this.spr.x;
        icon2.posChanged = true;
        icon2.y = this.spr.y;
        if (this.collisionMode != CollisionMode.None && this.visible && !this.isOutOfGame) {
            this.spawnFx();
        }
        if (this._level != null) {
            if (this._level == null) {
                var131 = null;
            } else {
                var131 = this._level.map;
            }
            if (var131 != null) {
                if (this._level == null) {
                    var134 = null;
                } else {
                    var134 = this._level.map;
                }
                var9 = this.cx;
                var138 = this.cy + 1;
                if (var9 < 0 || var9 >= var134.wid || var138 < 0 || var138 >= var134.hei || var134.collisions[var9 + var138 * var134.wid] & 1 != 0) {
                    yr3 = this.yr;
                    if (this._level == null) {
                        var158 = null;
                    } else {
                        var158 = this._level.map;
                    }
                    var20 = var158.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr3 >= var20 && this.dy == 0.0) {
                        var30 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var170 = null;
                            } else {
                                var170 = this._level.map;
                            }
                            var172 = this.cx;
                            var173 = this.cy;
                            var30 = var172 >= 0 && var172 < var170.wid && var173 >= 0 && var173 < var170.hei && var170.collisions[var172 + var173 * var170.wid] & 512 != 0;
                        } else {
                            var30 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var170 = null;
                        } else {
                            var170 = this._level.map;
                        }
                        var172 = this.cx;
                        var173 = this.cy;
                        var30 = var172 >= 0 && var172 < var170.wid && var173 >= 0 && var173 < var170.hei && var170.collisions[var172 + var173 * var170.wid] & 512 != 0;
                    } else {
                        var30 = false;
                    }
                }
            } else {
                var30 = false;
            }
        } else {
            var30 = false;
        }
        if (!var30 && !this.inArmory) {
            if (this.landed) {
                if (this._level != null) {
                    if (this._level == null) {
                        var237 = null;
                    } else {
                        var237 = this._level.map;
                    }
                    if (var237 != null) {
                        if (this._level == null) {
                            var240 = null;
                        } else {
                            var240 = this._level.map;
                        }
                        var9 = this.cx;
                        var244 = this.cy + 1;
                        if (var9 < 0 || var9 >= var240.wid || var244 < 0 || var244 >= var240.hei || var240.collisions[var9 + var244 * var240.wid] & 1 != 0) {
                            yr4 = this.yr;
                            if (this._level == null) {
                                var264 = null;
                            } else {
                                var264 = this._level.map;
                            }
                            groundYr2 = var264.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr4 >= groundYr2 && this.dy == 0.0) {
                                var298 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var278 = null;
                                    } else {
                                        var278 = this._level.map;
                                    }
                                    var280 = this.cx;
                                    var281 = this.cy;
                                    var298 = var280 >= 0 && var280 < var278.wid && var281 >= 0 && var281 < var278.hei && var278.collisions[var280 + var281 * var278.wid] & 512 != 0;
                                } else {
                                    var298 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var278 = null;
                                } else {
                                    var278 = this._level.map;
                                }
                                var280 = this.cx;
                                var281 = this.cy;
                                var298 = var280 >= 0 && var280 < var278.wid && var281 >= 0 && var281 < var278.hei && var278.collisions[var280 + var281 * var278.wid] & 512 != 0;
                            } else {
                                var298 = false;
                            }
                        }
                    } else {
                        var298 = false;
                    }
                } else {
                    var298 = false;
                }
                var299 = !var298;
            } else {
                var299 = false;
            }
            if (var299) {
                icon5 = this.icon;
                dx2 = this.dx;
                var311 = icon5.rotation + (dx2 > 0.0 ? 1 : (dx2 < 0.0 ? -1 : 0)) * 0.06 * super.get_tmod();
                icon5.posChanged = true;
                icon5.rotation = var311;
            } else {
                icon6 = this.icon;
                icon6.posChanged = true;
                icon6.y -= this.icon.tile.height * 0.5;
                icon7 = this.icon;
                var325 = icon7.rotation + this.rspd * super.get_tmod();
                icon7.posChanged = true;
                icon7.rotation = var325;
                this.rspd *= Math.pow(0.9, super.get_tmod());
            }
        } else {
            var dr2: Float = this.dr;
            var iconRotation: Float = this.icon.rotation;
            var var33: Float = 0.0;
            while (var33 < -3.141592653589793) {
                var33 += 6.283185307179586;
            }
            while (var33 > 3.141592653589793) {
                var33 -= 6.283185307179586;
            }
            var var197: Float = iconRotation;
            while (var197 < -3.141592653589793) {
                var197 += 6.283185307179586;
            }
            while (var197 > 3.141592653589793) {
                var197 -= 6.283185307179586;
            }
            var var203: Float = var33 - var197;
            while (var203 < -3.141592653589793) {
                var203 += 6.283185307179586;
            }
            while (var203 > 3.141592653589793) {
                var203 -= 6.283185307179586;
            }
            this.dr = dr2 + var203 * 0.05 * super.get_tmod();
            this.dr *= Math.pow(0.95, super.get_tmod());
            var icon3: Icon = this.icon;
            icon3.posChanged = true;
            icon3.rotation += this.dr;
            var iconRotation2: Float = this.icon.rotation;
            if ((iconRotation2 < 0.0 ? -iconRotation2 : iconRotation2) <= 0.02) {
                dr3 = this.dr;
                var39 = (dr3 < 0.0 ? -dr3 : dr3) <= 0.002;
            } else {
                var39 = false;
            }
            if (var39) {
                icon4 = this.icon;
                icon4.posChanged = true;
                icon4.rotation = 0.0;
            }
        }
        this.icon.alpha = this.sprAlpha;
        var icon8: Icon = this.icon;
        var sprScaleX: Float = this.spr.scaleX;
        icon8.posChanged = true;
        icon8.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
        var icon9: Icon = this.icon;
        icon9.posChanged = true;
        icon9.scaleY = this.spr.scaleY;
        var icon10: Icon = this.icon;
        var var345: Float = this.icon.rotation;
        while (var345 < -3.141592653589793) {
            var345 += 6.283185307179586;
        }
        while (var345 > 3.141592653589793) {
            var345 -= 6.283185307179586;
        }
        icon10.posChanged = true;
        icon10.rotation = var345;
        this.icon.set_visible(this.visible);
        if (this.pickLocked && this.lockIcon == null) {
            var var44: Null<Int> = 0;
            var var45: Null<Float> = 0.5;
            var var46: Null<Float> = 0.5;
            if (var46 == null) {
                var46 = 0.0;
            }
            if (var45 == null) {
                var45 = 0.0;
            }
            if (var44 == null) {
                var44 = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "lock", var44, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var45, Float);
            pivot2.centerFactorY = cast(var46, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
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
            if (this.spr != null) {
                var383 = this.spr.x;
            } else {
                var383 = (this.cx + this.xr) * 24.0;
            }
            lockIcon3.x = var383;
            lockIcon3.posChanged = true;
            if (this.spr != null) {
                var392 = this.spr.y;
            } else {
                var392 = (this.cy + this.yr) * 24.0;
            }
            lockIcon3.y = var392 - this.hei * 0.5;
        }
    }

    public override function dispose(): Void {
        super.dispose();
        this.icon.removeChildren();
        var icon2: Icon = this.icon;
        if (icon2 != null && icon2.parent != null) {
            icon2.parent.removeChild(icon2);
        }
        if (this.lockIcon != null) {
            var lockIcon2: HSprite = this.lockIcon;
            if (lockIcon2 != null && lockIcon2.parent != null) {
                lockIcon2.parent.removeChild(lockIcon2);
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
                this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/hit_blade.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.25, null, null);
            }
            var icon2: Icon = this.icon;
            var rotation2: Float = icon2.rotation;
            var iconRotation: Float = this.icon.rotation;
            var var20: Float = 0.0;
            while (var20 < -3.141592653589793) {
                var20 += 6.283185307179586;
            }
            while (var20 > 3.141592653589793) {
                var20 -= 6.283185307179586;
            }
            var var55: Float = iconRotation;
            while (var55 < -3.141592653589793) {
                var55 += 6.283185307179586;
            }
            while (var55 > 3.141592653589793) {
                var55 -= 6.283185307179586;
            }
            var var61: Float = var20 - var55;
            while (var61 < -3.141592653589793) {
                var61 += 6.283185307179586;
            }
            while (var61 > 3.141592653589793) {
                var61 -= 6.283185307179586;
            }
            icon2.posChanged = true;
            icon2.rotation = rotation2 + var61 * 0.5;
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var4: LevelMap;
        var var75: LevelMap;
        var byCx: Int;
        var var77: Int;
        var byYr: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var101: LevelMap;
        var var103: Int;
        var var104: Int;
        var var120: LevelMap;
        var var28: Bool;
        var var144: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var var176: Bool;
        var var185: Int;
        var var196: Int;
        var var205: Int;
        var var216: Int;
        var var217: Int;
        var var36: Int;
        var var37: Int;
        var var38: Int;
        var var219: LevelMap;
        var var21: LevelMap;
        var var44: Bool;
        var var305: LevelMap;
        var var307: Int;
        var var310: Int;
        var var47: Bool;
        var var48: SpotFlags;
        var var315: Int;
        var var321: LevelMap;
        var var42: LevelMap;
        var var51: Bool;
        var var412: LevelMap;
        var var414: Int;
        var var417: Int;
        var var52: Bool;
        var var422: SpotFlags;
        var var426: Int;
        var var431: Bool;
        var var434: Int;
        var var435: Int;
        var var437: Int;
        var var439: Int;
        var var440: Bool;
        var var441: Int;
        var var442: Int;
        var var443: Int;
        var var444: Int;
        var var446: Int;
        var var450: Int;
        var var56: Int;
        var var57: Int;
        var var451: Bool;
        var var59: Int;
        var var454: LevelMap;
        var wid2: Int;
        var var473: Bool;
        var wid3: Int;
        var var487: LevelMap;
        var var65: Bool;
        var var541: LevelMap;
        var var543: Int;
        var wid4: Int;
        var var546: Int;
        var var67: Bool;
        var var551: SpotFlags;
        var var555: Int;
        var var561: Int;
        var var567: Int;
        var var570: LevelMap;
        var wid5: Int;
        var var592: Bool;
        var wid6: Int;
        var var606: LevelMap;
        var var661: Bool;
        var var663: LevelMap;
        var var665: Int;
        var wid7: Int;
        var var668: Int;
        var var671: Bool;
        var var674: SpotFlags;
        var var678: Int;
        var var684: Int;
        var var688: Int;
        var var689: Int;
        var var690: Int;
        var var691: Int;
        var var68: ((Int, Int) -> Bool);
        var var695: Int;
        var var696: Int;
        var var698: Int;
        var var700: Int;
        var var701: Bool;
        var var702: Int;
        var var703: Int;
        var var704: Int;
        var var705: Int;
        var var709: Int;
        var var713: Int;
        var var714: Int;
        var var715: Int;
        var var716: Bool;
        var var719: Int;
        var var723: Int;
        var var729: Int;
        var var733: Int;
        if (super.canBeActivated(by) && this.visible) {
            if (by._level != null) {
                if (by._level == null) {
                    var4 = null;
                } else {
                    var4 = by._level.map;
                }
                if (var4 != null) {
                    if (by._level == null) {
                        var75 = null;
                    } else {
                        var75 = by._level.map;
                    }
                    byCx = by.cx;
                    var77 = by.cy + 1;
                    if (byCx < 0 || byCx >= var75.wid || var77 < 0 || var77 >= var75.hei || var75.collisions[byCx + var77 * var75.wid] & 1 != 0) {
                        byYr = by.yr;
                        if (by._level == null) {
                            var9 = null;
                        } else {
                            var9 = by._level.map;
                        }
                        groundYr = var9.getGroundYr(by.cx, by.cy, by.xr, by.yr);
                        if (byYr >= groundYr && by.dy == 0.0) {
                            var19 = true;
                        } else {
                            if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                                if (by._level == null) {
                                    var101 = null;
                                } else {
                                    var101 = by._level.map;
                                }
                                var103 = by.cx;
                                var104 = by.cy;
                                var19 = var103 >= 0 && var103 < var101.wid && var104 >= 0 && var104 < var101.hei && var101.collisions[var103 + var104 * var101.wid] & 512 != 0;
                            } else {
                                var19 = false;
                            }
                        }
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                var101 = null;
                            } else {
                                var101 = by._level.map;
                            }
                            var103 = by.cx;
                            var104 = by.cy;
                            var19 = var103 >= 0 && var103 < var101.wid && var104 >= 0 && var104 < var101.hei && var101.collisions[var103 + var104 * var101.wid] & 512 != 0;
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
        if (var19) {
            if (this._level == null) {
                var120 = null;
            } else {
                var120 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if (!(cx2 < 0 || cx2 >= var120.wid || cy2 < 0 || cy2 >= var120.hei || var120.collisions[cx2 + cy2 * var120.wid] & 1 != 0)) {
                if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                    var28 = false;
                } else {
                    if (by._level == null) {
                        var144 = null;
                    } else {
                        var144 = by._level.map;
                    }
                    cx3 = this.cx;
                    cy3 = this.cy;
                    var28 = cx3 < 0 || cx3 >= var144.wid || cy3 < 0 || cy3 >= var144.hei || var144.collisions[cx3 + cy3 * var144.wid] & 1 != 0;
                }
                if (var28) {
                    var176 = by.sightCheckCase(this.cx - 1, this.cy, false, null) || by.sightCheckCase(this.cx + 1, this.cy, false, null);
                } else {
                    var185 = Std.int((by.cx + by.xr) * 24.0 / 24.0);
                    var196 = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
                    var205 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var216 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    if (null != null) {
                        var217 = var185;
                        var36 = var196;
                        var37 = var205;
                        var38 = var216;
                        if (by._level == null) {
                            var219 = null;
                        } else {
                            var219 = by._level.map;
                        }
                        if (var185 >= 0 && var185 < var219.wid && var196 >= 0 && var196 < var219.hei) {
                            if (var185 < 0 || var185 >= var219.wid || var196 < 0 || var196 >= var219.hei || var219.collisions[var185 + var196 * var219.wid] & 1 != 0 && var219.collisions[var185 + var196 * var219.wid] & 4 == 0) {
                                if (false) {
                                    if (by._level == null) {
                                        var21 = null;
                                    } else {
                                        var21 = by._level.map;
                                    }
                                    if (var185 >= 0 && var185 < var21.wid && var196 >= 0 && var196 < var21.hei) {
                                        if (var21.collisions[var185 + var196 * var21.wid] & 8 != 0) {
                                            if (var185 < 0 || var185 >= var21.wid || var196 + 1 < 0 || var196 + 1 >= var21.hei || var21.collisions[var185 + (var196 + 1) * var21.wid] & 1 != 0) {
                                                var44 = var185 >= 0 && var185 < var21.wid && var196 - 1 >= 0 && var196 - 1 < var21.hei && var21.collisions[var185 + (var196 - 1) * var21.wid] & 512 != 0;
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
                            if (false) {
                                if (by._level == null) {
                                    var21 = null;
                                } else {
                                    var21 = by._level.map;
                                }
                                if (var185 >= 0 && var185 < var21.wid && var196 >= 0 && var196 < var21.hei) {
                                    if (var21.collisions[var185 + var196 * var21.wid] & 8 != 0) {
                                        if (var185 < 0 || var185 >= var21.wid || var196 + 1 < 0 || var196 + 1 >= var21.hei || var21.collisions[var185 + (var196 + 1) * var21.wid] & 1 != 0) {
                                            var44 = var185 >= 0 && var185 < var21.wid && var196 - 1 >= 0 && var196 - 1 < var21.hei && var21.collisions[var185 + (var196 - 1) * var21.wid] & 512 != 0;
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
                        if (!var44) {
                            if (by._level == null) {
                                var305 = null;
                            } else {
                                var305 = by._level.map;
                            }
                            var307 = cast(null, Int);
                            var310 = var185 + var196 * var305.wid;
                            if (var310 >= var305.fastSpots.length) {
                                var47 = false;
                            } else {
                                var48 = var305.fastSpots[var310];
                                if (var48 != null) {
                                    if (var307 > 31) {
                                        var315 = var48.high;
                                    } else {
                                        var315 = var48.low;
                                    }
                                    var47 = var315 & 1 << var307 != 0;
                                } else {
                                    var47 = false;
                                }
                            }
                        } else {
                            var47 = true;
                        }
                        if (var47) {
                            if (by._level == null) {
                                var321 = null;
                            } else {
                                var321 = by._level.map;
                            }
                            if (var205 >= 0 && var205 < var321.wid && var216 >= 0 && var216 < var321.hei) {
                                if (var205 < 0 || var205 >= var321.wid || var216 < 0 || var216 >= var321.hei || var321.collisions[var205 + var216 * var321.wid] & 1 != 0 && var321.collisions[var205 + var216 * var321.wid] & 4 == 0) {
                                    if (false) {
                                        if (by._level == null) {
                                            var42 = null;
                                        } else {
                                            var42 = by._level.map;
                                        }
                                        if (var205 >= 0 && var205 < var42.wid && var216 >= 0 && var216 < var42.hei) {
                                            if (var42.collisions[var205 + var216 * var42.wid] & 8 != 0) {
                                                if (var205 < 0 || var205 >= var42.wid || var216 + 1 < 0 || var216 + 1 >= var42.hei || var42.collisions[var205 + (var216 + 1) * var42.wid] & 1 != 0) {
                                                    var51 = var205 >= 0 && var205 < var42.wid && var216 - 1 >= 0 && var216 - 1 < var42.hei && var42.collisions[var205 + (var216 - 1) * var42.wid] & 512 != 0;
                                                } else {
                                                    var51 = true;
                                                }
                                            } else {
                                                var51 = false;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = true;
                                }
                            } else {
                                if (false) {
                                    if (by._level == null) {
                                        var42 = null;
                                    } else {
                                        var42 = by._level.map;
                                    }
                                    if (var205 >= 0 && var205 < var42.wid && var216 >= 0 && var216 < var42.hei) {
                                        if (var42.collisions[var205 + var216 * var42.wid] & 8 != 0) {
                                            if (var205 < 0 || var205 >= var42.wid || var216 + 1 < 0 || var216 + 1 >= var42.hei || var42.collisions[var205 + (var216 + 1) * var42.wid] & 1 != 0) {
                                                var51 = var205 >= 0 && var205 < var42.wid && var216 - 1 >= 0 && var216 - 1 < var42.hei && var42.collisions[var205 + (var216 - 1) * var42.wid] & 512 != 0;
                                            } else {
                                                var51 = true;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            }
                            if (!var51) {
                                if (by._level == null) {
                                    var412 = null;
                                } else {
                                    var412 = by._level.map;
                                }
                                var414 = cast(null, Int);
                                var417 = var205 + var216 * var412.wid;
                                if (var417 >= var412.fastSpots.length) {
                                    var52 = false;
                                } else {
                                    var422 = var412.fastSpots[var417];
                                    if (var422 != null) {
                                        if (var414 > 31) {
                                            var426 = var422.high;
                                        } else {
                                            var426 = var422.low;
                                        }
                                        var52 = var426 & 1 << var414 != 0;
                                    } else {
                                        var52 = false;
                                    }
                                }
                            } else {
                                var52 = true;
                            }
                            var431 = !var52;
                        } else {
                            var431 = true;
                        }
                        if (var431) {
                            var176 = false;
                        } else {
                            var434 = var216 - var196;
                            var435 = var205 - var185;
                            var437 = (var434 < 0 ? -var434 : var434);
                            var439 = (var435 < 0 ? -var435 : var435);
                            var440 = var437 > var439;
                            if (var437 > var439) {
                                var217 = var196;
                                var36 = var185;
                                var37 = var216;
                                var38 = var205;
                            }
                            if (var37 < var217) {
                                var441 = var217;
                                var217 = var37;
                                var37 = var441;
                                var442 = var36;
                                var36 = var38;
                                var38 = var442;
                            }
                            var443 = var37 - var217;
                            var444 = var38 - var36;
                            var446 = Math.floor((var38 - var36 < 0 ? -var444 : var444));
                            var450 = Math.floor(var443 / 2.0);
                            var56 = var36;
                            var57 = (var36 < var38 ? 1 : -1);
                            var451 = true;
                            if (var440) {
                                var59 = var37 + 1;
                                for (var452 in var217...var59) {
                                    if (by._level == null) {
                                        var454 = null;
                                    } else {
                                        var454 = by._level.map;
                                    }
                                    if (var56 >= 0 && var56 < var454.wid && var452 >= 0 && var452 < var454.hei) {
                                        if (var56 >= 0 && var56 < var454.wid && var452 >= 0 && var452 < var454.hei) {
                                            wid2 = var454.wid;
                                            var473 = var454.collisions[var56 + var452 * var454.wid] & 1 != 0;
                                        } else {
                                            var473 = true;
                                        }
                                        if (var473) {
                                            wid3 = var454.wid;
                                            if (var454.collisions[var56 + var452 * var454.wid] & 4 == 0) {
                                                if (false) {
                                                    if (by._level == null) {
                                                        var487 = null;
                                                    } else {
                                                        var487 = by._level.map;
                                                    }
                                                    if (var56 >= 0 && var56 < var487.wid && var452 >= 0 && var452 < var487.hei) {
                                                        if (var487.collisions[var56 + var452 * var487.wid] & 8 != 0) {
                                                            if (var56 < 0 || var56 >= var487.wid || var452 + 1 < 0 || var452 + 1 >= var487.hei || var487.collisions[var56 + (var452 + 1) * var487.wid] & 1 != 0) {
                                                                var65 = var56 >= 0 && var56 < var487.wid && var452 - 1 >= 0 && var452 - 1 < var487.hei && var487.collisions[var56 + (var452 - 1) * var487.wid] & 512 != 0;
                                                            } else {
                                                                var65 = true;
                                                            }
                                                        } else {
                                                            var65 = false;
                                                        }
                                                    } else {
                                                        var65 = false;
                                                    }
                                                } else {
                                                    var65 = false;
                                                }
                                            } else {
                                                var65 = true;
                                            }
                                        } else {
                                            var65 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (by._level == null) {
                                                var487 = null;
                                            } else {
                                                var487 = by._level.map;
                                            }
                                            if (var56 >= 0 && var56 < var487.wid && var452 >= 0 && var452 < var487.hei) {
                                                if (var487.collisions[var56 + var452 * var487.wid] & 8 != 0) {
                                                    if (var56 < 0 || var56 >= var487.wid || var452 + 1 < 0 || var452 + 1 >= var487.hei || var487.collisions[var56 + (var452 + 1) * var487.wid] & 1 != 0) {
                                                        var65 = var56 >= 0 && var56 < var487.wid && var452 - 1 >= 0 && var452 - 1 < var487.hei && var487.collisions[var56 + (var452 - 1) * var487.wid] & 512 != 0;
                                                    } else {
                                                        var65 = true;
                                                    }
                                                } else {
                                                    var65 = false;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    }
                                    if (!var65) {
                                        if (by._level == null) {
                                            var541 = null;
                                        } else {
                                            var541 = by._level.map;
                                        }
                                        var543 = cast(null, Int);
                                        wid4 = var541.wid;
                                        var546 = var56 + var452 * var541.wid;
                                        if (var546 >= var541.fastSpots.length) {
                                            var67 = false;
                                        } else {
                                            var551 = var541.fastSpots[var546];
                                            if (var551 != null) {
                                                if (var543 > 31) {
                                                    var555 = var551.high;
                                                } else {
                                                    var555 = var551.low;
                                                }
                                                var67 = var555 & 1 << var543 != 0;
                                            } else {
                                                var67 = false;
                                            }
                                        }
                                    } else {
                                        var67 = true;
                                    }
                                    if (!var67) {
                                        var451 = false;
                                        break;
                                    }
                                    var561 = var450 - var446;
                                    var450 = var561;
                                    if (var561 < 0) {
                                        var56 += var57;
                                        var450 += var443;
                                    }
                                }
                            } else {
                                var567 = var37 + 1;
                                for (var568 in var217...var567) {
                                    if (by._level == null) {
                                        var570 = null;
                                    } else {
                                        var570 = by._level.map;
                                    }
                                    if (var568 >= 0 && var568 < var570.wid && var56 >= 0 && var56 < var570.hei) {
                                        if (var568 >= 0 && var568 < var570.wid && var56 >= 0 && var56 < var570.hei) {
                                            wid5 = var570.wid;
                                            var592 = var570.collisions[var568 + var56 * var570.wid] & 1 != 0;
                                        } else {
                                            var592 = true;
                                        }
                                        if (var592) {
                                            wid6 = var570.wid;
                                            if (var570.collisions[var568 + var56 * var570.wid] & 4 == 0) {
                                                if (false) {
                                                    if (by._level == null) {
                                                        var606 = null;
                                                    } else {
                                                        var606 = by._level.map;
                                                    }
                                                    if (var568 >= 0 && var568 < var606.wid && var56 >= 0 && var56 < var606.hei) {
                                                        if (var606.collisions[var568 + var56 * var606.wid] & 8 != 0) {
                                                            if (var568 < 0 || var568 >= var606.wid || var56 + 1 < 0 || var56 + 1 >= var606.hei || var606.collisions[var568 + (var56 + 1) * var606.wid] & 1 != 0) {
                                                                var661 = var568 >= 0 && var568 < var606.wid && var56 - 1 >= 0 && var56 - 1 < var606.hei && var606.collisions[var568 + (var56 - 1) * var606.wid] & 512 != 0;
                                                            } else {
                                                                var661 = true;
                                                            }
                                                        } else {
                                                            var661 = false;
                                                        }
                                                    } else {
                                                        var661 = false;
                                                    }
                                                } else {
                                                    var661 = false;
                                                }
                                            } else {
                                                var661 = true;
                                            }
                                        } else {
                                            var661 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (by._level == null) {
                                                var606 = null;
                                            } else {
                                                var606 = by._level.map;
                                            }
                                            if (var568 >= 0 && var568 < var606.wid && var56 >= 0 && var56 < var606.hei) {
                                                if (var606.collisions[var568 + var56 * var606.wid] & 8 != 0) {
                                                    if (var568 < 0 || var568 >= var606.wid || var56 + 1 < 0 || var56 + 1 >= var606.hei || var606.collisions[var568 + (var56 + 1) * var606.wid] & 1 != 0) {
                                                        var661 = var568 >= 0 && var568 < var606.wid && var56 - 1 >= 0 && var56 - 1 < var606.hei && var606.collisions[var568 + (var56 - 1) * var606.wid] & 512 != 0;
                                                    } else {
                                                        var661 = true;
                                                    }
                                                } else {
                                                    var661 = false;
                                                }
                                            } else {
                                                var661 = false;
                                            }
                                        } else {
                                            var661 = false;
                                        }
                                    }
                                    if (!var661) {
                                        if (by._level == null) {
                                            var663 = null;
                                        } else {
                                            var663 = by._level.map;
                                        }
                                        var665 = cast(null, Int);
                                        wid7 = var663.wid;
                                        var668 = var568 + var56 * var663.wid;
                                        if (var668 >= var663.fastSpots.length) {
                                            var671 = false;
                                        } else {
                                            var674 = var663.fastSpots[var668];
                                            if (var674 != null) {
                                                if (var665 > 31) {
                                                    var678 = var674.high;
                                                } else {
                                                    var678 = var674.low;
                                                }
                                                var671 = var678 & 1 << var665 != 0;
                                            } else {
                                                var671 = false;
                                            }
                                        }
                                    } else {
                                        var671 = true;
                                    }
                                    if (!var671) {
                                        var451 = false;
                                        break;
                                    }
                                    var684 = var450 - var446;
                                    var450 = var684;
                                    if (var684 < 0) {
                                        var56 += var57;
                                        var450 += var443;
                                    }
                                }
                            }
                            var176 = var451;
                        }
                    } else {
                        var688 = var185;
                        var689 = var196;
                        var690 = var205;
                        var691 = var216;
                        if (false) {
                            var68 = by.isPositionEmptyWithoutOneWay;
                        } else {
                            var68 = by.isPositionEmpty;
                        }
                        if (var68(var185, var196) && var68(var205, var216)) {
                            var695 = var216 - var196;
                            var696 = var205 - var185;
                            var698 = (var695 < 0 ? -var695 : var695);
                            var700 = (var696 < 0 ? -var696 : var696);
                            var701 = var698 > var700;
                            if (var698 > var700) {
                                var688 = var196;
                                var689 = var185;
                                var690 = var216;
                                var691 = var205;
                            }
                            if (var690 < var688) {
                                var702 = var688;
                                var688 = var690;
                                var690 = var702;
                                var703 = var689;
                                var689 = var691;
                                var691 = var703;
                            }
                            var704 = var690 - var688;
                            var705 = var691 - var689;
                            var709 = Math.floor((var691 - var689 < 0 ? -var705 : var705));
                            var713 = Math.floor(var704 / 2.0);
                            var714 = var689;
                            var715 = (var689 < var691 ? 1 : -1);
                            var716 = true;
                            if (var701) {
                                var719 = var690 + 1;
                                for (var720 in var688...var719) {
                                    if (!var68(var714, var720)) {
                                        var716 = false;
                                        break;
                                    }
                                    var723 = var713 - var709;
                                    var713 = var723;
                                    if (var723 < 0) {
                                        var714 += var715;
                                        var713 += var704;
                                    }
                                }
                            } else {
                                var729 = var690 + 1;
                                for (var730 in var688...var729) {
                                    if (!var68(var730, var714)) {
                                        var716 = false;
                                        break;
                                    }
                                    var733 = var713 - var709;
                                    var713 = var733;
                                    if (var733 < 0) {
                                        var714 += var715;
                                        var713 += var704;
                                    }
                                }
                            }
                            var176 = var716;
                        } else {
                            var176 = false;
                        }
                    }
                }
            } else {
                var176 = true;
            }
        } else {
            var176 = false;
        }
        if (var176 && !this.pickLocked) {
            return !this.cd.fastCheck.exists(425721856);
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var itemKind: tool.InventItemKind;
        var var18: String = "";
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
                            var18 = enumParam72;
                        case Active(enumParam73):
                            var18 = enumParam73;
                        case Talisman(enumParam74):
                            var18 = enumParam74;
                        case BagItem(enumParam75):
                            var18 = enumParam75;
                        case __D_Passive:
                            var18 = null;
                        case Consumable(enumParam76):
                            var18 = enumParam76;
                        case PreciousLoot(enumParam77):
                            var18 = enumParam77;
                        case Meta(enumParam78):
                            var18 = enumParam78;
                        case Perk(enumParam79):
                            var18 = enumParam79;
                        case Skin(enumParam80):
                            var18 = enumParam80;
                        case Head(enumParam81):
                            var18 = enumParam81;
                        case Aspect(enumParam82):
                            var18 = enumParam82;
                        case BossRushStatueUnlock(enumParam83):
                            var18 = enumParam83;
                    }
                    if (var18 == "TridentMapQuarter") {
                        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_blueprint.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                    } else {
                        if (this.item.hasTag("Key")) {
                            this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_key.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
                        }
                    }
                    by.pickItem(this, this.item, null);
                }
            }
        }
    }

    public function recycle(by: en.Hero): Void {
        var var34: Int;
        var var75: Int;
        if (!this.longPressPickup && this.allowSale && this.item.canBeSold(null) && !this._level.game.isScoring() && !this._level.game.isTraining() && this._level.map.id != "RichterCastle") {
            this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_sell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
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
            var var68: Float = v / stacks;
            var stack: Int = Const.getIdealMobTier(Std.int((var68 > 0.0 ? var68 + 0.5 : (var68 < 0.0 ? var68 - 0.5 : 0.0))));
            while (v > 0) {
                if (v < stack) {
                    var34 = v;
                } else {
                    var34 = stack;
                }
                _createMoney(var34);
                var75 = v - stack;
                v = var75;
                if (var75 <= 0) {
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
        var var64: Bool;
        var var11: Bool;
        var var48: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var22: LevelMap;
        var var78: LevelMap;
        var cx2: Int;
        var var81: Int;
        var yr2: Float;
        var var26: LevelMap;
        var groundYr: Float;
        var var126: Bool;
        var var108: LevelMap;
        var var110: Int;
        var var111: Int;
        var var128: Bool;
        var var138: Bool;
        var var141: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var161: Bool;
        var var186: Bool;
        var var191: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var211: Bool;
        if (!this.item.hasAffix("InfectedFood") && !this.item.hasAffix("CursedFood")) {
            var64 = false;
        } else {
            var cd2: tool.Cooldown = this.cd;
            var var44: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-1786773504)) {
                var11 = true;
            } else {
                var48 = Math.ffloor(var44 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1786773504);
                if (get2 == null || var48 >= get2.frames || !false) {
                    if (var48 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var48;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1786773504, var48);
                            cd2.fastCheck.set(-1786773504, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var11 = false;
            }
            var64 = !var11;
        }
        if (var64) {
            this._level.fx.smellSmoke(this, 8825939, null);
        }
        if (!this.item.hasAffix("InfectedFood") && !this.item.hasAffix("CursedFood") && !this.pickLocked) {
            if (this._level != null) {
                if (this._level == null) {
                    var22 = null;
                } else {
                    var22 = this._level.map;
                }
                if (var22 != null) {
                    if (this._level == null) {
                        var78 = null;
                    } else {
                        var78 = this._level.map;
                    }
                    cx2 = this.cx;
                    var81 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var78.wid || var81 < 0 || var81 >= var78.hei || var78.collisions[cx2 + var81 * var78.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var26 = null;
                        } else {
                            var26 = this._level.map;
                        }
                        groundYr = var26.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var126 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var108 = null;
                                } else {
                                    var108 = this._level.map;
                                }
                                var110 = this.cx;
                                var111 = this.cy;
                                var126 = var110 >= 0 && var110 < var108.wid && var111 >= 0 && var111 < var108.hei && var108.collisions[var110 + var111 * var108.wid] & 512 != 0;
                            } else {
                                var126 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var108 = null;
                            } else {
                                var108 = this._level.map;
                            }
                            var110 = this.cx;
                            var111 = this.cy;
                            var126 = var110 >= 0 && var110 < var108.wid && var111 >= 0 && var111 < var108.hei && var108.collisions[var110 + var111 * var108.wid] & 512 != 0;
                        } else {
                            var126 = false;
                        }
                    }
                } else {
                    var126 = false;
                }
            } else {
                var126 = false;
            }
            var128 = var126 || this.inArmory;
        } else {
            var128 = false;
        }
        if (var128) {
            var cd3: tool.Cooldown = this.cd;
            var var134: Float = 0.09 * this.cd.baseFps;
            if (cd3.fastCheck.exists(608174080)) {
                var138 = true;
            } else {
                var141 = Math.ffloor(var134 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(608174080);
                if (get3 == null || var141 >= get3.frames || !false) {
                    if (var141 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var141;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(608174080, var141);
                            cd3.fastCheck.set(608174080, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var138 = false;
            }
            var161 = !var138;
        } else {
            var161 = false;
        }
        if (var161) {
            this._level.fx.itemTierAura(this.icon.x, this.icon.y - this.hei * 0.5 + 3.0, this.item);
        }
        if (this.item.getUpgradeLevel() > 0) {
            var cd4: tool.Cooldown = this.cd;
            var var182: Float = 0.03 * this.cd.baseFps;
            if (cd4.fastCheck.exists(627048448)) {
                var186 = true;
            } else {
                var191 = Math.ffloor(var182 * 1000.0) / 1000.0;
                get4 = cd4.fastCheck.get(627048448);
                if (get4 == null || var191 >= get4.frames || !false) {
                    if (var191 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var191;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(627048448, var191);
                            cd4.fastCheck.set(627048448, cdInst3);
                            cd4.cdList.push(cdInst3);
                        }
                    }
                }
                var186 = false;
            }
            var211 = !var186;
        } else {
            var211 = false;
        }
        if (var211) {
            this._level.fx.itemUpgradeAura(this, this.icon.x, this.icon.y, this.item, this.midFx);
        }
    }

    public function replaceItem(newItem: tool.InventItem): Void {
        var var7: h2d.Tile = cast null;
        this.item = newItem;
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam69):
                var7 = Assets.getItem(enumParam69);
            case Active(enumParam70):
                var7 = Assets.getItem(enumParam70);
            case Talisman(enumParam71):
                var7 = Assets.getItem(enumParam71);
            case BagItem(enumParam72):
                var7 = Assets.getItem(enumParam72);
            case __D_Passive:
                var7 = null;
            case Consumable(enumParam73):
                var7 = Assets.getItem(enumParam73);
            case PreciousLoot(enumParam74):
                var7 = Assets.getItem(enumParam74);
            case Meta(enumParam75):
                var7 = Assets.getItem(enumParam75);
            case Perk(enumParam76):
                var7 = Assets.getItem(enumParam76);
            case Skin(enumParam77):
                var7 = Assets.getItem(enumParam77);
            case Head(enumParam78):
                var7 = Assets.getItem(enumParam78);
            case Aspect(enumParam79):
                var7 = Assets.getItem(enumParam79);
            case BossRushStatueUnlock(enumParam80):
                var7 = Assets.getItem(enumParam80);
        }
        this.icon.tile = var7;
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
        var var7: String = "";
        var var11: Bool;
        var var12: Bool;
        var var13: Bool;
        var var14: Bool;
        var item2: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var250: Null<Float>;
        var var252: Null<Float>;
        super.onDropAsLoot();
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam291):
                var7 = enumParam291;
            case Active(enumParam292):
                var7 = enumParam292;
            case Talisman(enumParam293):
                var7 = enumParam293;
            case BagItem(enumParam294):
                var7 = enumParam294;
            case __D_Passive:
                var7 = null;
            case Consumable(enumParam295):
                var7 = enumParam295;
            case PreciousLoot(enumParam296):
                var7 = enumParam296;
            case Meta(enumParam297):
                var7 = enumParam297;
            case Perk(enumParam298):
                var7 = enumParam298;
            case Skin(enumParam299):
                var7 = enumParam299;
            case Head(enumParam300):
                var7 = enumParam300;
            case Aspect(enumParam301):
                var7 = enumParam301;
            case BossRushStatueUnlock(enumParam302):
                var7 = enumParam302;
        }
        var var8: String = "AnyUp";
        if (var7 != "AnyUp") {
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam303):
                    var8 = enumParam303;
                case Active(enumParam304):
                    var8 = enumParam304;
                case Talisman(enumParam305):
                    var8 = enumParam305;
                case BagItem(enumParam306):
                    var8 = enumParam306;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam307):
                    var8 = enumParam307;
                case PreciousLoot(enumParam308):
                    var8 = enumParam308;
                case Meta(enumParam309):
                    var8 = enumParam309;
                case Perk(enumParam310):
                    var8 = enumParam310;
                case Skin(enumParam311):
                    var8 = enumParam311;
                case Head(enumParam312):
                    var8 = enumParam312;
                case Aspect(enumParam313):
                    var8 = enumParam313;
                case BossRushStatueUnlock(enumParam314):
                    var8 = enumParam314;
            }
            var11 = var8 == "BTUp";
        } else {
            var11 = true;
        }
        if (!var11) {
            var itemKind3: tool.InventItemKind = this.item.kind;
            switch (itemKind3) {
                case Weapon(enumParam315):
                    var8 = enumParam315;
                case Active(enumParam316):
                    var8 = enumParam316;
                case Talisman(enumParam317):
                    var8 = enumParam317;
                case BagItem(enumParam318):
                    var8 = enumParam318;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam319):
                    var8 = enumParam319;
                case PreciousLoot(enumParam320):
                    var8 = enumParam320;
                case Meta(enumParam321):
                    var8 = enumParam321;
                case Perk(enumParam322):
                    var8 = enumParam322;
                case Skin(enumParam323):
                    var8 = enumParam323;
                case Head(enumParam324):
                    var8 = enumParam324;
                case Aspect(enumParam325):
                    var8 = enumParam325;
                case BossRushStatueUnlock(enumParam326):
                    var8 = enumParam326;
            }
            var12 = var8 == "BSUp";
        } else {
            var12 = true;
        }
        if (!var12) {
            var itemKind4: tool.InventItemKind = this.item.kind;
            switch (itemKind4) {
                case Weapon(enumParam327):
                    var8 = enumParam327;
                case Active(enumParam328):
                    var8 = enumParam328;
                case Talisman(enumParam329):
                    var8 = enumParam329;
                case BagItem(enumParam330):
                    var8 = enumParam330;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam331):
                    var8 = enumParam331;
                case PreciousLoot(enumParam332):
                    var8 = enumParam332;
                case Meta(enumParam333):
                    var8 = enumParam333;
                case Perk(enumParam334):
                    var8 = enumParam334;
                case Skin(enumParam335):
                    var8 = enumParam335;
                case Head(enumParam336):
                    var8 = enumParam336;
                case Aspect(enumParam337):
                    var8 = enumParam337;
                case BossRushStatueUnlock(enumParam338):
                    var8 = enumParam338;
            }
            var13 = var8 == "TSUp";
        } else {
            var13 = true;
        }
        if (!var13) {
            var itemKind5: tool.InventItemKind = this.item.kind;
            switch (itemKind5) {
                case Weapon(enumParam339):
                    var8 = enumParam339;
                case Active(enumParam340):
                    var8 = enumParam340;
                case Talisman(enumParam341):
                    var8 = enumParam341;
                case BagItem(enumParam342):
                    var8 = enumParam342;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam343):
                    var8 = enumParam343;
                case PreciousLoot(enumParam344):
                    var8 = enumParam344;
                case Meta(enumParam345):
                    var8 = enumParam345;
                case Perk(enumParam346):
                    var8 = enumParam346;
                case Skin(enumParam347):
                    var8 = enumParam347;
                case Head(enumParam348):
                    var8 = enumParam348;
                case Aspect(enumParam349):
                    var8 = enumParam349;
                case BossRushStatueUnlock(enumParam350):
                    var8 = enumParam350;
            }
            var14 = var8 == "QuarterUp";
        } else {
            var14 = true;
        }
        if (var14) {
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/drop_scroll.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        } else {
            var itemKind6: tool.InventItemKind = this.item.kind;
            switch (itemKind6) {
                case Weapon(enumParam351):
                    var8 = enumParam351;
                case Active(enumParam352):
                    var8 = enumParam352;
                case Talisman(enumParam353):
                    var8 = enumParam353;
                case BagItem(enumParam354):
                    var8 = enumParam354;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam355):
                    var8 = enumParam355;
                case PreciousLoot(enumParam356):
                    var8 = enumParam356;
                case Meta(enumParam357):
                    var8 = enumParam357;
                case Perk(enumParam358):
                    var8 = enumParam358;
                case Skin(enumParam359):
                    var8 = enumParam359;
                case Head(enumParam360):
                    var8 = enumParam360;
                case Aspect(enumParam361):
                    var8 = enumParam361;
                case BossRushStatueUnlock(enumParam362):
                    var8 = enumParam362;
            }
            var var147: String = "TridentMapQuarter";
            if (var8 == "TridentMapQuarter") {
                this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/drop_blueprint.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            } else {
                item2 = this.item;
                if (item2._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item2.kind;
                    switch (kind2) {
                        case Weapon(enumParam363):
                            var147 = enumParam363;
                        case Active(enumParam364):
                            var147 = enumParam364;
                        case Talisman(enumParam365):
                            var147 = enumParam365;
                        case BagItem(enumParam366):
                            var147 = enumParam366;
                        case __D_Passive:
                            var147 = null;
                        case Consumable(enumParam367):
                            var147 = enumParam367;
                        case PreciousLoot(enumParam368):
                            var147 = enumParam368;
                        case Meta(enumParam369):
                            var147 = enumParam369;
                        case Perk(enumParam370):
                            var147 = enumParam370;
                        case Skin(enumParam371):
                            var147 = enumParam371;
                        case Head(enumParam372):
                            var147 = enumParam372;
                        case Aspect(enumParam373):
                            var147 = enumParam373;
                        case BossRushStatueUnlock(enumParam374):
                            var147 = enumParam374;
                    }
                    item2._itemData = dataItem.byId.get(var147);
                }
                if (item2._itemData.group == 11) {
                    this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/drop_goldbig.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                } else {
                    if (this.item.hasTag("Key")) {
                        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/drop_key.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                    } else {
                        if (this.item.isHealing()) {
                            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/drop_food.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                        } else {
                            if (this.item.hasAffix("Legendary")) {
                                var250 = 0.3;
                                var252 = 0.7;
                                if (var252 == null) {
                                    var252 = 0.1;
                                }
                                if (var250 == null) {
                                    var250 = 0.35;
                                }
                                this._level.fx.customMask(16754176, cast(var250, Float), 0.04, cast(var252, Float), cast(var252, Float) * 1.5, null);
                                this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/drop_legend.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        var var11: Int = (this.dir * -1 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var11) {
            this.onDirChange(var11);
        }
        this.dir = var11;
        this.dx *= -1.0;
        this.dx += this.dir * 0.2;
    }

    public override function fixedUpdate(): Void {
        var var103: Bool;
        var var11: User;
        var var117: Bool;
        var var21: Bool;
        var var23: Float;
        var cdInst: tool.Cooldown.CdInst;
        var var137: LevelMap;
        var var31: LevelMap;
        var var35: Bool;
        var var174: Bool;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var16: String = "";
        var var199: Int;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var tier12: { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; };
        var var44: Options;
        var var226: Options;
        var var230: Int;
        var var234: LevelMap;
        var var237: LevelMap;
        var cx3: Int;
        var var242: Int;
        var yr2: Float;
        var var262: LevelMap;
        var var290: Bool;
        var var272: LevelMap;
        var var274: Int;
        var var275: Int;
        var var53: Bool;
        var var298: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var316: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var343: Bool;
        var var359: LevelMap;
        var var362: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var367: Int;
        var wid3: Int;
        var var384: Bool;
        var eYr: Float;
        var var387: LevelMap;
        var var49: Float;
        var eYr2: Float;
        var var60: Bool;
        var var399: LevelMap;
        var var401: Int;
        var var402: Int;
        var var418: Bool;
        var eAffects: Array<Dynamic>;
        var dir2: Int;
        var eCd: tool.Cooldown;
        var eCd2: tool.Cooldown;
        var var55: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var get4: Dynamic;
        var var443: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst3: tool.Cooldown.CdInst;
        var fastCheck3: haxe.ds.IntMap<Dynamic>;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var fastCheck4: haxe.ds.IntMap<Dynamic>;
        var get5: Dynamic;
        var var467: tool.Cooldown.CdInst;
        var cdList3: Array<tool.Cooldown.CdInst>;
        var cdInst4: tool.Cooldown.CdInst;
        var fastCheck5: haxe.ds.IntMap<Dynamic>;
        var var484: LevelMap;
        var var487: LevelMap;
        var cx4: Int;
        var var492: Int;
        var yr3: Float;
        var var512: LevelMap;
        var var546: Bool;
        var var526: LevelMap;
        var var528: Int;
        var var529: Int;
        var var556: LevelMap;
        var var577: Bool;
        var var589: Bool;
        var var594: Float;
        var var599: Float;
        var var607: Float;
        var var613: Float;
        var var621: Float;
        var var73: Bool;
        var var639: LevelMap;
        var var661: LevelMap;
        var var76: Bool;
        var var682: Bool;
        var var685: LevelMap;
        var var705: Bool;
        var var78: Bool;
        var var718: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var var738: Bool;
        var dh: tool.DecisionHelper;
        var dhElementsCount: Int;
        var dhAll: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
        var var769: tool.DecisionHelper.DecisionElement;
        var item5: Dynamic;
        var item2: h2d.col.IPoint;
        var var774: LevelMap;
        var x2: Int;
        var y2: Int;
        var wid4: Int;
        var var85: Bool;
        var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
        var dhElementsCount2: Int;
        var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
        var var811: tool.DecisionHelper.DecisionElement;
        var item6: Dynamic;
        var item7: h2d.col.IPoint;
        var cx8: Int;
        var cx9: Float;
        var xr2: Float;
        var var819: Float;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var823: Float;
        var hei2: Float;
        var var827: Float;
        var x3: Int;
        var var831: Float;
        var y3: Int;
        var var835: Float;
        var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
        var var838: tool.DecisionHelper.DecisionElement;
        var dhElementsCount3: Int;
        var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
        var var863: tool.DecisionHelper.DecisionElement;
        var item8: Dynamic;
        var item9: h2d.col.IPoint;
        var var869: LevelMap;
        var x4: Int;
        var y4: Int;
        var var874: Int;
        var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
        var var877: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var wid5: Int;
        var var897: Bool;
        var pt: h2d.col.IPoint;
        var var904: LevelMap;
        var var916: Bool;
        var var922: Int;
        var dh1All: Array<tool.DecisionHelper.DecisionElement>;
        var dh1All2: Array<tool.DecisionHelper.DecisionElement>;
        var var944: tool.DecisionHelper.DecisionElement;
        var item10: Dynamic;
        var item11: h2d.col.IPoint;
        var var950: LevelMap;
        var x5: Int;
        var y5: Int;
        var wid2: Int;
        var var968: Bool;
        var var970: Bool;
        var dh1All3: Array<tool.DecisionHelper.DecisionElement>;
        var dh1All4: Array<tool.DecisionHelper.DecisionElement>;
        var dh1All5: Array<tool.DecisionHelper.DecisionElement>;
        var var988: tool.DecisionHelper.DecisionElement;
        var item12: Dynamic;
        var item13: h2d.col.IPoint;
        var cx10: Int;
        var cx11: Float;
        var xr3: Float;
        var var996: Float;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var1000: Float;
        var hei3: Float;
        var var1004: Float;
        var x6: Int;
        var var1008: Float;
        var y6: Int;
        var var1012: Float;
        var dh1All6: Array<tool.DecisionHelper.DecisionElement>;
        var var1015: tool.DecisionHelper.DecisionElement;
        var dh1All7: Array<tool.DecisionHelper.DecisionElement>;
        var dh1All8: Array<tool.DecisionHelper.DecisionElement>;
        var var1040: tool.DecisionHelper.DecisionElement;
        var item14: Dynamic;
        var item15: h2d.col.IPoint;
        var var1046: LevelMap;
        var x7: Int;
        var y7: Int;
        var var1051: Int;
        var dh1All9: Array<tool.DecisionHelper.DecisionElement>;
        var var1054: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var wid6: Int;
        var var1074: Bool;
        var dh1All10: Array<tool.DecisionHelper.DecisionElement>;
        var dh1All11: Array<tool.DecisionHelper.DecisionElement>;
        var var1088: tool.DecisionHelper.DecisionElement;
        var item16: Dynamic;
        var dh1All12: Array<tool.DecisionHelper.DecisionElement>;
        var var1095: tool.DecisionHelper.DecisionElement;
        var var1108: Int;
        super.fixedUpdate();
        if (!this.longPressPickup) {
            if (this._level.game.data.cgData != null && this._level.game.data.cgData.numRecycling >= 0) {
                var103 = this._level.game.data.cgData.numRecycling > 0;
            } else {
                if (this._level == null) {
                    var11 = null;
                } else {
                    var11 = this._level.game.user;
                }
                var103 = var11.itemMeta.canRecycle();
            }
            var117 = var103 && !this.longPressPickup && this.allowSale && this.item.canBeSold(null) && !this._level.game.isScoring() && !this._level.game.isTraining() && this._level.map.id != "RichterCastle";
        } else {
            var117 = true;
        }
        this.needsLongPress = var117;
        var cd2: tool.Cooldown = this.cd;
        var cdBaseFps: Float = this.cd.baseFps;
        if (cd2.fastCheck.exists(452984832)) {
            var21 = true;
        } else {
            var23 = Math.ffloor(cdBaseFps * 1000.0);
            var23 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(452984832);
            if (get2 == null || var23 >= get2.frames || !false) {
                if (var23 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var23;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(452984832, var23);
                        cd2.fastCheck.set(452984832, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var21 = false;
        }
        if (!var21) {
            this.patchUsingOptions();
        }
        if (this.wasHidden) {
            if (this._level == null) {
                var137 = null;
            } else {
                var137 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if (cx2 < 0 || cx2 >= var137.wid || cy2 < 0 || cy2 >= var137.hei || var137.collisions[cx2 + cy2 * var137.wid] & 1 != 0) {
                if (this._level == null) {
                    var31 = null;
                } else {
                    var31 = this._level.map;
                }
                var35 = var31.collisions[this.cx + this.cy * var31.wid] & 128 != 0;
            } else {
                var35 = false;
            }
            var var172: Bool = var35 && !this.cd.fastCheck.exists(234881024);
            var174 = !var172;
        } else {
            var174 = false;
        }
        if (var174) {
            this.wasHidden = false;
            this.visible = true;
            var fx2: Fx = this._level.fx;
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam1119):
                        var16 = enumParam1119;
                    case Active(enumParam1120):
                        var16 = enumParam1120;
                    case Talisman(enumParam1121):
                        var16 = enumParam1121;
                    case BagItem(enumParam1122):
                        var16 = enumParam1122;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam1123):
                        var16 = enumParam1123;
                    case PreciousLoot(enumParam1124):
                        var16 = enumParam1124;
                    case Meta(enumParam1125):
                        var16 = enumParam1125;
                    case Perk(enumParam1126):
                        var16 = enumParam1126;
                    case Skin(enumParam1127):
                        var16 = enumParam1127;
                    case Head(enumParam1128):
                        var16 = enumParam1128;
                    case Aspect(enumParam1129):
                        var16 = enumParam1129;
                    case BossRushStatueUnlock(enumParam1130):
                        var16 = enumParam1130;
                }
                item3._itemData = dataItem.byId.get(var16);
            }
            if (item3._itemData.tier1 == null) {
                var199 = 11648214;
            } else {
                if (item3._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item3.kind;
                    switch (kind3) {
                        case Weapon(enumParam1131):
                            var16 = enumParam1131;
                        case Active(enumParam1132):
                            var16 = enumParam1132;
                        case Talisman(enumParam1133):
                            var16 = enumParam1133;
                        case BagItem(enumParam1134):
                            var16 = enumParam1134;
                        case __D_Passive:
                            var16 = null;
                        case Consumable(enumParam1135):
                            var16 = enumParam1135;
                        case PreciousLoot(enumParam1136):
                            var16 = enumParam1136;
                        case Meta(enumParam1137):
                            var16 = enumParam1137;
                        case Perk(enumParam1138):
                            var16 = enumParam1138;
                        case Skin(enumParam1139):
                            var16 = enumParam1139;
                        case Head(enumParam1140):
                            var16 = enumParam1140;
                        case Aspect(enumParam1141):
                            var16 = enumParam1141;
                        case BossRushStatueUnlock(enumParam1142):
                            var16 = enumParam1142;
                    }
                    item3._itemData = dataItem2.byId.get(var16);
                }
                tier12 = (item3._itemData : Data.Item).tier1;
                if (Main.ME == null) {
                    var44 = null;
                } else {
                    var44 = Main.ME.options;
                }
                if (var44 != null) {
                    if (Main.ME == null) {
                        var226 = null;
                    } else {
                        var226 = Main.ME.options;
                    }
                    var230 = var226.getTierColor(tier12.id);
                } else {
                    var230 = tier12.color;
                }
                var199 = var230;
            }
            fx2.lootSpawn(this, 1.5, 3, var199);
        }
        if (this._level != null) {
            if (this._level == null) {
                var234 = null;
            } else {
                var234 = this._level.map;
            }
            if (var234 != null) {
                if (this._level == null) {
                    var237 = null;
                } else {
                    var237 = this._level.map;
                }
                cx3 = this.cx;
                var242 = this.cy + 1;
                if (cx3 < 0 || cx3 >= var237.wid || var242 < 0 || var242 >= var237.hei || var237.collisions[cx3 + var242 * var237.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var262 = null;
                    } else {
                        var262 = this._level.map;
                    }
                    var23 = var262.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= var23 && this.dy == 0.0) {
                        var290 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var272 = null;
                            } else {
                                var272 = this._level.map;
                            }
                            var274 = this.cx;
                            var275 = this.cy;
                            var290 = var274 >= 0 && var274 < var272.wid && var275 >= 0 && var275 < var272.hei && var272.collisions[var274 + var275 * var272.wid] & 512 != 0;
                        } else {
                            var290 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var272 = null;
                        } else {
                            var272 = this._level.map;
                        }
                        var274 = this.cx;
                        var275 = this.cy;
                        var290 = var274 >= 0 && var274 < var272.wid && var275 >= 0 && var275 < var272.hei && var272.collisions[var274 + var275 * var272.wid] & 512 != 0;
                    } else {
                        var290 = false;
                    }
                }
            } else {
                var290 = false;
            }
        } else {
            var290 = false;
        }
        if (var290) {
            var cd3: tool.Cooldown = this.cd;
            var var293: Float = 0.35 * this.cd.baseFps;
            if (cd3.fastCheck.exists(467664896)) {
                var53 = true;
            } else {
                var298 = Math.ffloor(var293 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(467664896);
                if (get3 == null || var298 >= get3.frames || !false) {
                    if (var298 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var298;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(467664896, var298);
                            cd3.fastCheck.set(467664896, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var53 = false;
            }
            var316 = !var53;
        } else {
            var316 = false;
        }
        if (var316) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item4.kind;
                switch (kind4) {
                    case Weapon(enumParam1143):
                        var16 = enumParam1143;
                    case Active(enumParam1144):
                        var16 = enumParam1144;
                    case Talisman(enumParam1145):
                        var16 = enumParam1145;
                    case BagItem(enumParam1146):
                        var16 = enumParam1146;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam1147):
                        var16 = enumParam1147;
                    case PreciousLoot(enumParam1148):
                        var16 = enumParam1148;
                    case Meta(enumParam1149):
                        var16 = enumParam1149;
                    case Perk(enumParam1150):
                        var16 = enumParam1150;
                    case Skin(enumParam1151):
                        var16 = enumParam1151;
                    case Head(enumParam1152):
                        var16 = enumParam1152;
                    case Aspect(enumParam1153):
                        var16 = enumParam1153;
                    case BossRushStatueUnlock(enumParam1154):
                        var16 = enumParam1154;
                }
                item4._itemData = dataItem3.byId.get(var16);
            }
            var343 = item4._itemData.group != 11;
        } else {
            var343 = false;
        }
        if (var343) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
                if (e != this && this.cx == e.cx && this.cy == e.cy) {
                    if (e._level != null) {
                        if (e._level == null) {
                            var359 = null;
                        } else {
                            var359 = e._level.map;
                        }
                        if (var359 != null) {
                            if (e._level == null) {
                                var362 = null;
                            } else {
                                var362 = e._level.map;
                            }
                            eCx = e.cx;
                            eCy = e.cy;
                            var367 = e.cy + 1;
                            if (eCx >= 0 && eCx < var362.wid && var367 >= 0 && var367 < var362.hei) {
                                wid3 = var362.wid;
                                var384 = var362.collisions[eCx + var367 * var362.wid] & 1 != 0;
                            } else {
                                var384 = true;
                            }
                            if (var384) {
                                eYr = e.yr;
                                if (e._level == null) {
                                    var387 = null;
                                } else {
                                    var387 = e._level.map;
                                }
                                var49 = e.xr;
                                eYr2 = e.yr;
                                var49 = var387.getGroundYr(e.cx, e.cy, var49, e.yr);
                                if (eYr >= var49 && e.dy == 0.0) {
                                    var60 = true;
                                } else {
                                    if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                        if (e._level == null) {
                                            var399 = null;
                                        } else {
                                            var399 = e._level.map;
                                        }
                                        var401 = e.cx;
                                        var402 = e.cy;
                                        var60 = var401 >= 0 && var401 < var399.wid && var402 >= 0 && var402 < var399.hei && var399.collisions[var401 + var402 * var399.wid] & 512 != 0;
                                    } else {
                                        var60 = false;
                                    }
                                }
                            } else {
                                if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                    if (e._level == null) {
                                        var399 = null;
                                    } else {
                                        var399 = e._level.map;
                                    }
                                    var401 = e.cx;
                                    var402 = e.cy;
                                    var60 = var401 >= 0 && var401 < var399.wid && var402 >= 0 && var402 < var399.hei && var399.collisions[var401 + var402 * var399.wid] & 512 != 0;
                                } else {
                                    var60 = false;
                                }
                            }
                        } else {
                            var60 = false;
                        }
                    } else {
                        var60 = false;
                    }
                    var418 = !var60;
                } else {
                    var418 = true;
                }
                if (!var418) {
                    eAffects = e.affects;
                    if (e.affects[31].length <= 0) {
                        continue;
                    }
                    dir2 = this.dir;
                    super.bump(this.dir * this.deinterlaceBumpStrength * (0.9 + Math.random() * 0.20000000000000007), -0.15, null);
                    this.landed = false;
                    eCd = e.cd;
                    eCd2 = e.cd;
                    var55 = e.cd.baseFps;
                    var55 = Math.ffloor(0.4 * e.cd.baseFps * 1000.0);
                    var55 /= 1000.0;
                    fastCheck2 = eCd.fastCheck;
                    get4 = eCd.fastCheck.get(467664896);
                    var443 = get4;
                    if (var443 == null || var55 >= var443.frames || !false) {
                        if (var55 <= 0.0 && var443 != null) {
                            if (var443 != null) {
                                cdList2 = cast eCd.cdList;
                                eCd.cdList.remove(var443);
                                var443.frames = 0.0;
                                eCd.fastCheck.remove(var443.k);
                            }
                        } else {
                            if (var443 != null) {
                                var443.frames = var55;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(467664896, var55);
                                fastCheck3 = eCd.fastCheck;
                                eCd.fastCheck.set(467664896, cdInst3);
                                eCd.cdList.push(cdInst3);
                            }
                        }
                    }
                    cd4 = this.cd;
                    cd5 = this.cd;
                    var55 = this.cd.baseFps;
                    var55 = Math.ffloor(0.1 * this.cd.baseFps * 1000.0);
                    var55 /= 1000.0;
                    fastCheck4 = cd4.fastCheck;
                    get5 = cd4.fastCheck.get(467664896);
                    var467 = get5;
                    if (var467 != null && var55 < var467.frames && false) {
                        continue;
                    }
                    if (var55 <= 0.0 && var467 != null) {
                        if (var467 != null) {
                            cdList3 = cast cd4.cdList;
                            cd4.cdList.remove(var467);
                            var467.frames = 0.0;
                            cd4.fastCheck.remove(var467.k);
                        }
                    } else {
                        if (var467 != null) {
                            var467.frames = var55;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(467664896, var55);
                            fastCheck5 = cd4.fastCheck;
                            cd4.fastCheck.set(467664896, cdInst4);
                            cd4.cdList.push(cdInst4);
                        }
                    }
                }
            }
        }
        if (this._level != null) {
            if (this._level == null) {
                var484 = null;
            } else {
                var484 = this._level.map;
            }
            if (var484 != null) {
                if (this._level == null) {
                    var487 = null;
                } else {
                    var487 = this._level.map;
                }
                cx4 = this.cx;
                var492 = this.cy + 1;
                if (cx4 < 0 || cx4 >= var487.wid || var492 < 0 || var492 >= var487.hei || var487.collisions[cx4 + var492 * var487.wid] & 1 != 0) {
                    yr3 = this.yr;
                    if (this._level == null) {
                        var512 = null;
                    } else {
                        var512 = this._level.map;
                    }
                    var55 = var512.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr3 >= var55 && this.dy == 0.0) {
                        var546 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var526 = null;
                            } else {
                                var526 = this._level.map;
                            }
                            var528 = this.cx;
                            var529 = this.cy;
                            var546 = var528 >= 0 && var528 < var526.wid && var529 >= 0 && var529 < var526.hei && var526.collisions[var528 + var529 * var526.wid] & 512 != 0;
                        } else {
                            var546 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var526 = null;
                        } else {
                            var526 = this._level.map;
                        }
                        var528 = this.cx;
                        var529 = this.cy;
                        var546 = var528 >= 0 && var528 < var526.wid && var529 >= 0 && var529 < var526.hei && var526.collisions[var528 + var529 * var526.wid] & 512 != 0;
                    } else {
                        var546 = false;
                    }
                }
            } else {
                var546 = false;
            }
        } else {
            var546 = false;
        }
        if (var546) {
            this.dx *= 0.8;
            this.bdx *= 0.8;
        }
        if (!this.pickLocked && this.pickOnTouch) {
            if (this._level == null) {
                var556 = null;
            } else {
                var556 = this._level.map;
            }
            var cx5: Int = this.cx;
            var cy3: Int = this.cy;
            var577 = !(cx5 < 0 || cx5 >= var556.wid || cy3 < 0 || cy3 >= var556.hei || var556.collisions[cx5 + cy3 * var556.wid] & 1 != 0);
        } else {
            var577 = false;
        }
        if (var577 && !this.cd.fastCheck.exists(232783872) && this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            var589 = gameHero.life > 0 && !gameHero.destroyed;
        } else {
            var589 = false;
        }
        if (var589) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                var594 = 99999.0;
            } else {
                var599 = (this.cx + this.xr) * 24.0;
                var607 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var613 = (gameHero2.cx + gameHero2.xr) * 24.0;
                var621 = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
                var594 = Math.sqrt((var599 - var613) * (var599 - var613) + (var607 - var621) * (var607 - var621));
            }
            var73 = var594 <= 24.0 * 0.8;
        } else {
            var73 = false;
        }
        if (var73) {
            this.onActivate(this._level.game.hero, false);
        }
        if (this.collisionMode != CollisionMode.None && this.collisionMode != CollisionMode.IgnoreWalls) {
            if (this._level == null) {
                var639 = null;
            } else {
                var639 = this._level.map;
            }
            var cx6: Int = this.cx;
            var cy4: Int = this.cy;
            if (cx6 < 0 || cx6 >= var639.wid || cy4 < 0 || cy4 >= var639.hei || var639.collisions[cx6 + cy4 * var639.wid] & 1 != 0) {
                if (this._level == null) {
                    var661 = null;
                } else {
                    var661 = this._level.map;
                }
                var76 = var661.collisions[this.cx + this.cy * var661.wid] & 128 != 0;
            } else {
                var76 = false;
            }
            var var680: Bool = var76 && !this.cd.fastCheck.exists(234881024);
            var682 = !var680;
        } else {
            var682 = false;
        }
        if (var682) {
            if (this._level == null) {
                var685 = null;
            } else {
                var685 = this._level.map;
            }
            var cx7: Int = this.cx;
            var cy5: Int = this.cy;
            var705 = cx7 < 0 || cx7 >= var685.wid || cy5 < 0 || cy5 >= var685.hei || var685.collisions[cx7 + cy5 * var685.wid] & 1 != 0;
        } else {
            var705 = false;
        }
        if (var705) {
            var cd6: tool.Cooldown = this.cd;
            var var710: Float = 99999.0 * this.cd.baseFps;
            if (cd6.fastCheck.exists(-1784676352)) {
                var78 = true;
            } else {
                var718 = Math.ffloor(var710 * 1000.0) / 1000.0;
                get6 = cd6.fastCheck.get(-1784676352);
                if (get6 == null || var718 >= get6.frames || !false) {
                    if (var718 <= 0.0 && get6 != null) {
                        if (get6 != null) {
                            cd6.cdList.remove(get6);
                            get6.frames = 0.0;
                            cd6.fastCheck.remove(get6.k);
                        }
                    } else {
                        if (get6 != null) {
                            get6.frames = var718;
                        } else {
                            cdInst5 = new tool.Cooldown.CdInst(-1784676352, var718);
                            cd6.fastCheck.set(-1784676352, cdInst5);
                            cd6.cdList.push(cdInst5);
                        }
                    }
                }
                var78 = false;
            }
            var738 = !var78;
        } else {
            var738 = false;
        }
        if (var738) {
            var inBlock: Bool = false;
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 9440) : Array<en.inter.HiddenBlock>)) {
                if (e1.cx == this.cx && e1.cy == this.cy) {
                    inBlock = true;
                    break;
                }
            }
            if (!inBlock) {
                dh = new tool.DecisionHelper((cast Bresenham.getDisc(this.cx, this.cy, 8) : Array<Dynamic>));
                dhElementsCount = dh.elementsCount;
                for (var761 in 0...dhElementsCount) {
                    dhAll = cast dh.all;
                    if (!dh.all[var761].out) {
                        dhAll2 = cast dh.all;
                        var769 = dh.all[var761];
                        item5 = var769.item;
                        item2 = var769.item;
                        if (this._level == null) {
                            var774 = null;
                        } else {
                            var774 = this._level.map;
                        }
                        x2 = item2.x;
                        y2 = item2.y;
                        if (x2 >= 0 && x2 < var774.wid && y2 >= 0 && y2 < var774.hei) {
                            wid4 = var774.wid;
                            var85 = var774.collisions[x2 + y2 * var774.wid] & 1 != 0;
                        } else {
                            var85 = true;
                        }
                    } else {
                        var85 = false;
                    }
                    if (var85) {
                        dhAll3 = cast dh.all;
                        dh.all[var761].out = true;
                    }
                }
                dhElementsCount2 = dh.elementsCount;
                for (var802 in 0...dhElementsCount2) {
                    dhAll4 = cast dh.all;
                    if (!dh.all[var802].out) {
                        dhAll5 = cast dh.all;
                        var811 = dh.all[var802];
                        item6 = var811.item;
                        item7 = var811.item;
                        cx8 = this.cx;
                        cx9 = this.cx;
                        xr2 = this.xr;
                        var819 = cx9 + this.xr;
                        cy6 = this.cy;
                        cy7 = this.cy;
                        yr4 = this.yr;
                        var823 = cy7 + this.yr;
                        hei2 = this.hei;
                        var827 = var823 - 0.020833333333333332 * this.hei;
                        x3 = item7.x;
                        var831 = item7.x + 0.5;
                        y3 = item7.y;
                        var835 = item7.y + 0.5;
                        dhAll6 = cast dh.all;
                        var838 = dh.all[var802];
                        var838.score += -Math.sqrt((var819 - var831) * (var819 - var831) + (var827 - var835) * (var827 - var835));
                    }
                }
                dhElementsCount3 = dh.elementsCount;
                for (var854 in 0...dhElementsCount3) {
                    dhAll7 = cast dh.all;
                    if (!dh.all[var854].out) {
                        dhAll8 = cast dh.all;
                        var863 = dh.all[var854];
                        item8 = var863.item;
                        item9 = var863.item;
                        if (this._level == null) {
                            var869 = null;
                        } else {
                            var869 = this._level.map;
                        }
                        x4 = item9.x;
                        y4 = item9.y;
                        var874 = item9.y + 1;
                        dhAll9 = cast dh.all;
                        var877 = dh.all[var854];
                        score2 = var877.score;
                        if (x4 >= 0 && x4 < var869.wid && var874 >= 0 && var874 < var869.hei) {
                            wid5 = var869.wid;
                            var897 = var869.collisions[x4 + var874 * var869.wid] & 1 != 0;
                        } else {
                            var897 = true;
                        }
                        var877.score = score2 + (var897 ? 5.0 : 0.0);
                    }
                }
                pt = dh.getBest();
                if (pt != null) {
                    super.setPosCase(pt.x, pt.y, null, null);
                }
            }
        }
        if (this._level == null) {
            var904 = null;
        } else {
            var904 = this._level.map;
        }
        var var913: Int = this.cx + (this.cy - 8) * var904.wid;
        if (var913 >= var904.fastSpots.length) {
            var916 = false;
        } else {
            var var88: SpotFlags = var904.fastSpots[var913];
            if (var88 != null) {
                if (31 < 12) {
                    var922 = var88.high;
                } else {
                    var922 = var88.low;
                }
                var916 = var922 & 1 << 12 != 0;
            } else {
                var916 = false;
            }
        }
        if (var916) {
            var dh1: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(this.lastStablePt.cx, this.lastStablePt.cy, 8) : Array<Dynamic>));
            var dh1ElementsCount: Int = dh1.elementsCount;
            for (var935 in 0...dh1ElementsCount) {
                dh1All = cast dh1.all;
                if (!dh1.all[var935].out) {
                    dh1All2 = cast dh1.all;
                    var944 = dh1.all[var935];
                    item10 = var944.item;
                    item11 = var944.item;
                    if (this._level == null) {
                        var950 = null;
                    } else {
                        var950 = this._level.map;
                    }
                    x5 = item11.x;
                    y5 = item11.y;
                    if (x5 >= 0 && x5 < var950.wid && y5 >= 0 && y5 < var950.hei) {
                        wid2 = var950.wid;
                        var968 = var950.collisions[x5 + y5 * var950.wid] & 1 != 0;
                    } else {
                        var968 = true;
                    }
                    var970 = !!var968;
                } else {
                    var970 = false;
                }
                if (var970) {
                    dh1All3 = cast dh1.all;
                    dh1.all[var935].out = true;
                }
            }
            var dh1ElementsCount2: Int = dh1.elementsCount;
            for (var979 in 0...dh1ElementsCount2) {
                dh1All4 = cast dh1.all;
                if (!dh1.all[var979].out) {
                    dh1All5 = cast dh1.all;
                    var988 = dh1.all[var979];
                    item12 = var988.item;
                    item13 = var988.item;
                    cx10 = this.cx;
                    cx11 = this.cx;
                    xr3 = this.xr;
                    var996 = cx11 + this.xr;
                    cy8 = this.cy;
                    cy9 = this.cy;
                    yr5 = this.yr;
                    var1000 = cy9 + this.yr;
                    hei3 = this.hei;
                    var1004 = var1000 - 0.020833333333333332 * this.hei;
                    x6 = item13.x;
                    var1008 = item13.x + 0.5;
                    y6 = item13.y;
                    var1012 = item13.y + 0.5;
                    dh1All6 = cast dh1.all;
                    var1015 = dh1.all[var979];
                    var1015.score += -Math.sqrt((var996 - var1008) * (var996 - var1008) + (var1004 - var1012) * (var1004 - var1012));
                }
            }
            var dh1ElementsCount3: Int = dh1.elementsCount;
            for (var1031 in 0...dh1ElementsCount3) {
                dh1All7 = cast dh1.all;
                if (!dh1.all[var1031].out) {
                    dh1All8 = cast dh1.all;
                    var1040 = dh1.all[var1031];
                    item14 = var1040.item;
                    item15 = var1040.item;
                    if (this._level == null) {
                        var1046 = null;
                    } else {
                        var1046 = this._level.map;
                    }
                    x7 = item15.x;
                    y7 = item15.y;
                    var1051 = item15.y + 1;
                    dh1All9 = cast dh1.all;
                    var1054 = dh1.all[var1031];
                    score3 = var1054.score;
                    if (x7 >= 0 && x7 < var1046.wid && var1051 >= 0 && var1051 < var1046.hei) {
                        wid6 = var1046.wid;
                        var1074 = var1046.collisions[x7 + var1051 * var1046.wid] & 1 != 0;
                    } else {
                        var1074 = true;
                    }
                    var1054.score = score3 + (var1074 ? 10.0 : 0.0);
                }
            }
            var dh1ElementsCount4: Int = dh1.elementsCount;
            for (var1079 in 0...dh1ElementsCount4) {
                dh1All10 = cast dh1.all;
                if (!dh1.all[var1079].out) {
                    dh1All11 = cast dh1.all;
                    var1088 = dh1.all[var1079];
                    item16 = var1088.item;
                    var1088.item;
                    dh1All12 = cast dh1.all;
                    var1095 = dh1.all[var1079];
                    var1095.score += Math.random() * 2.0;
                }
            }
            pt = dh1.getBest();
            if (pt != null) {
                var1108 = (this.dir * -1 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var1108) {
                    this.onDirChange(var1108);
                }
                this.dir = var1108;
                super.setPosCase(pt.x, pt.y, null, null);
            } else {
                super.destroy();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ItemDrop.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ItemDrop.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var bytesAlignBuffer5: hl.Bytes;
        var bytesAlignBuffer6: hl.Bytes;
        super.serialize(__ctx);
        var deinterlaceBumpStrength2: Float = this.deinterlaceBumpStrength;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), deinterlaceBumpStrength2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, deinterlaceBumpStrength2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        __ctx.addKnownRef(this.item);
        var var34: Int = (this.isNew ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out3.b);
        var pos2: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos2 + 1;
        b2[pos2] = var34;
        var var44: Int = (this.inArmory ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out4.b);
        var pos3: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos3 + 1;
        b3[pos3] = var44;
        var var54: Int = (this.floating ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var54;
        var floatCpt2: Float = this.floatCpt;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), floatCpt2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, floatCpt2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var var91: Int = (this.landed ? 1 : 0);
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
            (@:privateAccess out7.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out7.b);
        var pos5: Int = (@:privateAccess out7.pos);
        @:privateAccess out7.pos = pos5 + 1;
        b5[pos5] = var91;
        var dr2: Float = this.dr;
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
            (@:privateAccess out8.__expand(0));
        }
        if ((@:privateAccess out8.pos) & 3 == 0) {
            (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), dr2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, dr2);
            ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out8.pos += 4;
        var rspd2: Float = this.rspd;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), rspd2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, rspd2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
        if (this.dxAfterFloat == null) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out10.b);
            var pos6: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos6 + 1;
            b6[pos6] = 0;
        } else {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out11.b);
            var pos7: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos7 + 1;
            b7[pos7] = 1;
            var dxAfterFloat2: Float = cast(this.dxAfterFloat, Float);
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            if ((@:privateAccess out12.pos) & 3 == 0) {
                (@:privateAccess out12.b).setF32((@:privateAccess out12.pos), dxAfterFloat2);
            } else {
                bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer5.setF32(0, dxAfterFloat2);
                ((@:privateAccess out12.b)).blit((@:privateAccess out12.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out12.pos += 4;
        }
        if (this.dyAfterFloat == null) {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out13.b);
            var pos8: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos8 + 1;
            b8[pos8] = 0;
        } else {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out14.b);
            var pos9: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos9 + 1;
            b9[pos9] = 1;
            var dyAfterFloat2: Float = cast(this.dyAfterFloat, Float);
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                (@:privateAccess out15.__expand(0));
            }
            if ((@:privateAccess out15.pos) & 3 == 0) {
                (@:privateAccess out15.b).setF32((@:privateAccess out15.pos), dyAfterFloat2);
            } else {
                bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer6.setF32(0, dyAfterFloat2);
                ((@:privateAccess out15.b)).blit((@:privateAccess out15.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out15.pos += 4;
        }
        var var248: Int = (this.allowSale ? 1 : 0);
        var out16: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
            (@:privateAccess out16.__expand(0));
        }
        var b10: hl.Bytes = (@:privateAccess out16.b);
        var pos10: Int = (@:privateAccess out16.pos);
        @:privateAccess out16.pos = pos10 + 1;
        b10[pos10] = var248;
        var var258: Int = (this.wasHidden ? 1 : 0);
        var out17: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
            (@:privateAccess out17.__expand(0));
        }
        var b11: hl.Bytes = (@:privateAccess out17.b);
        var pos11: Int = (@:privateAccess out17.pos);
        @:privateAccess out17.pos = pos11 + 1;
        b11[pos11] = var258;
        var var268: Int = (this.pickLocked ? 1 : 0);
        var out18: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
            (@:privateAccess out18.__expand(0));
        }
        var b12: hl.Bytes = (@:privateAccess out18.b);
        var pos12: Int = (@:privateAccess out18.pos);
        @:privateAccess out18.pos = pos12 + 1;
        b12[pos12] = var268;
        var var278: Int = (this.pickOnTouch ? 1 : 0);
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
            (@:privateAccess out19.__expand(0));
        }
        var b13: hl.Bytes = (@:privateAccess out19.b);
        var pos13: Int = (@:privateAccess out19.pos);
        @:privateAccess out19.pos = pos13 + 1;
        b13[pos13] = var278;
        var var288: Int = (this.midFx ? 1 : 0);
        var out20: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
            (@:privateAccess out20.__expand(0));
        }
        var b14: hl.Bytes = (@:privateAccess out20.b);
        var pos14: Int = (@:privateAccess out20.pos);
        @:privateAccess out20.pos = pos14 + 1;
        b14[pos14] = var288;
        var var298: Int = (this.longPressPickup ? 1 : 0);
        var out21: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
            (@:privateAccess out21.__expand(0));
        }
        var b15: hl.Bytes = (@:privateAccess out21.b);
        var pos15: Int = (@:privateAccess out21.pos);
        @:privateAccess out21.pos = pos15 + 1;
        b15[pos15] = var298;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("deinterlaceBumpStrength");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("isNew");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("inArmory");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("floating");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("floatCpt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("landed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("dr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("rspd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dxAfterFloat");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("dyAfterFloat");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("allowSale");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("wasHidden");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("pickLocked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("pickOnTouch");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("midFx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("longPressPickup");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ItemDrop.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.deinterlaceBumpStrength = 0.25;
        this.landed = false;
        this.dr = 0.0;
        this.pickOnTouch = false;
        this.longPressPickup = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.deinterlaceBumpStrength = float;
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isNew = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.inArmory = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.floating = input4.get(inPos4) != 0;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.floatCpt = float2;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.landed = input5.get(inPos5) != 0;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dr = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.rspd = float4;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var64: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        if (input6.get(inPos6) == 0) {
            this.dxAfterFloat = null;
        } else {
            var float5: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.dxAfterFloat = float5;
        }
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var76: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        if (input7.get(inPos7) == 0) {
            this.dyAfterFloat = null;
        } else {
            var float6: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.dyAfterFloat = float6;
        }
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        __ctx.inPos = inPos8 + 1;
        this.allowSale = input8.get(inPos8) != 0;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        __ctx.inPos = inPos9 + 1;
        this.wasHidden = input9.get(inPos9) != 0;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        __ctx.inPos = inPos10 + 1;
        this.pickLocked = input10.get(inPos10) != 0;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        __ctx.inPos = inPos11 + 1;
        this.pickOnTouch = input11.get(inPos11) != 0;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        __ctx.inPos = inPos12 + 1;
        this.midFx = input12.get(inPos12) != 0;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        __ctx.inPos = inPos13 + 1;
        this.longPressPickup = input13.get(inPos13) != 0;
    }
}
