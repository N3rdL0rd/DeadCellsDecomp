// This file has been completely decompiled.
package en.deco;

import level.LevelAudio;
import level.LevelMap;
import level.Room;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class CellFlask extends en.deco.Pendulum {
    public static var num: Int = 0;
    public static var DP_ITEM: Int = en.deco.CellFlask.num++;
    public static var DP_LIQU: Int = en.deco.CellFlask.num++;
    public static var DP_FLASK: Int = en.deco.CellFlask.num++;
    public static var DP_GLOW: Int = en.deco.CellFlask.num++;
    public static var tingleSounds: Array<hxd.res.Sound>;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.CellFlask);
    public static var __eclids: Array<Int> = [8566, 23585, 56110, 38538];

    public var flask: HSprite;
    public var liquid: HSprite;
    public var glow: HSprite;
    public var item: h2d.Bitmap;
    public var nameFlask: String;
    public var invItem: tool.InventItem;
    public var zone: Int;
    public var isFree: Bool;

    public function new(lvl: pr.Level, posX: Float, posY: Float, idRand: Int, item: tool.InventItem) {
        super(lvl, "maillon", posX, posY);
        this.nameFlask = "fiole" + ["A", "B", "C"][idRand % 3];
        this.permanentAffects = true;
        this.isFree = true;
        this.invItem = item;
    }

    public override function initGfx(): Void {
        var var12: String = "";
        var var14: Bool;
        var var71: LibGroup;
        var var28: Float;
        this.sbChain = this._level.sbPendulum_ChainFront;
        super.initGfx();
        if (this.invItem != null && pr.Game.ME.data.cgData != null) {
            var invItemKind: tool.InventItemKind = this.invItem.kind;
            switch (invItemKind) {
                case Weapon(enumParam120):
                    var12 = enumParam120;
                case Active(enumParam121):
                    var12 = enumParam121;
                case Talisman(enumParam122):
                    var12 = enumParam122;
                case BagItem(enumParam123):
                    var12 = enumParam123;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam124):
                    var12 = enumParam124;
                case PreciousLoot(enumParam125):
                    var12 = enumParam125;
                case Meta(enumParam126):
                    var12 = enumParam126;
                case Perk(enumParam127):
                    var12 = enumParam127;
                case Skin(enumParam128):
                    var12 = enumParam128;
                case Head(enumParam129):
                    var12 = enumParam129;
                case Aspect(enumParam130):
                    var12 = enumParam130;
                case BossRushStatueUnlock(enumParam131):
                    var12 = enumParam131;
            }
            var14 = pr.Game.ME.data.cgData.itemIsLocked(var12);
        } else {
            var14 = false;
        }
        if (var14) {
            var slib2: SpriteLib = this._level.slib;
            var var63: String = this.nameFlask + "Broken";
            var slib3: SpriteLib = this._level.slib;
            var var66: String = this.nameFlask + "Broken";
            if (var66 == null || 0 < 0 || !slib3.groups.exists(var66) || (slib3.groups.get(var66) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + var66;
            }
            if (var66 == null) {
                var71 = slib3.currentGroup;
            } else {
                var71 = slib3.groups.get(var66);
            }
            var var27: Float = var71.frames.length - 1 + 0.4999 - -0.4999;
            if (null == null) {
                var28 = Math.random();
            } else {
                var28 = (null : () -> Dynamic)();
            }
            var var78: Float = -0.4999 + var27 * var28;
            var var29: Null<Int> = Std.int((-0.4999 + var27 * var28 > 0.0 ? var78 + 0.5 : (var78 < 0.0 ? var78 - 0.5 : 0.0)));
            var var30: Null<Float> = 0.5;
            var var31: Null<Float> = 0.5;
            if (var31 == null) {
                var31 = 0.0;
            }
            if (var30 == null) {
                var30 = 0.0;
            }
            if (var29 == null) {
                var29 = 0;
            }
            var hSprite: HSprite = new HSprite(slib2, var63, var29, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var30, Float);
            pivot2.centerFactorY = cast(var31, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.flask = hSprite;
            this.invItem = null;
        } else {
            var var95: Null<Float> = 0.5;
            var var97: Null<Float> = 0.5;
            if (var97 == null) {
                var97 = 0.0;
            }
            if (var95 == null) {
                var95 = 0.0;
            }
            var hSprite2: HSprite = new HSprite(this._level.slib, this.nameFlask, 0, null);
            if (null != null) {
                null.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(var95, Float);
            pivot3.centerFactorY = cast(var97, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (null != null) {
                hSprite2.smooth = null;
            }
            this.flask = hSprite2;
        }
        this.cont.addChildAt(this.flask, en.deco.CellFlask.DP_FLASK);
        if (this.invItem != null) {
            this.setItem(this.invItem);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.flask != null) {
            this.flask.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.liquid != null) {
            this.liquid.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.glow != null) {
            this.glow.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.item != null) {
            this.item.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public function setItem(ii: tool.InventItem, immediate: Bool = true): Void {
        var t: h2d.Tile = cast null;
        var var24: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind3: tool.InventItemKind;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind4: tool.InventItemKind;
        var var28: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind5: tool.InventItemKind;
        var tier22: String;
        var var172: String;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind6: tool.InventItemKind;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind7: tool.InventItemKind;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind8: tool.InventItemKind;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind9: tool.InventItemKind;
        var var266: Bool;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind10: tool.InventItemKind;
        var tier23: String;
        var var289: String;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind11: tool.InventItemKind;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind12: tool.InventItemKind;
        var tier14: String;
        var var340: String;
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind13: tool.InventItemKind;
        var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind14: tool.InventItemKind;
        var var385: Bool;
        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind15: tool.InventItemKind;
        var tier24: String;
        var var408: String;
        var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind16: tool.InventItemKind;
        var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind17: tool.InventItemKind;
        var var55: (Void -> Float);
        var var57: ((Float) -> Void);
        var var539: (Void -> Float);
        var var541: ((Float) -> Void);
        this.invItem = ii.clone(false, null);
        var iiKind: tool.InventItemKind = ii.kind;
        switch (iiKind) {
            case Weapon(enumParam557):
                t = Assets.getItem(enumParam557);
            case Active(enumParam558):
                t = Assets.getItem(enumParam558);
            case Talisman(enumParam559):
                t = Assets.getItem(enumParam559);
            case BagItem(enumParam560):
                t = Assets.getItem(enumParam560);
            case __D_Passive:
                t = null;
            case Consumable(enumParam561):
                t = Assets.getItem(enumParam561);
            case PreciousLoot(enumParam562):
                t = Assets.getItem(enumParam562);
            case Meta(enumParam563):
                t = Assets.getItem(enumParam563);
            case Perk(enumParam564):
                t = Assets.getItem(enumParam564);
            case Skin(enumParam565):
                t = Assets.getItem(enumParam565);
            case Head(enumParam566):
                t = Assets.getItem(enumParam566);
            case Aspect(enumParam567):
                t = Assets.getItem(enumParam567);
            case BossRushStatueUnlock(enumParam568):
                t = Assets.getItem(enumParam568);
        }
        t.dx = -Std.int(0.5 * t.width);
        t.dy = -Std.int(0.5 * t.height);
        this.item = new h2d.Bitmap(t, null);
        this.cont.addChildAt(this.item, en.deco.CellFlask.DP_ITEM);
        var colorLiquid: String = "";
        var flip: Bool = false;
        if (ii._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iiKind2: tool.InventItemKind = ii.kind;
            switch (iiKind2) {
                case Weapon(enumParam569):
                    var24 = enumParam569;
                case Active(enumParam570):
                    var24 = enumParam570;
                case Talisman(enumParam571):
                    var24 = enumParam571;
                case BagItem(enumParam572):
                    var24 = enumParam572;
                case __D_Passive:
                    var24 = null;
                case Consumable(enumParam573):
                    var24 = enumParam573;
                case PreciousLoot(enumParam574):
                    var24 = enumParam574;
                case Meta(enumParam575):
                    var24 = enumParam575;
                case Perk(enumParam576):
                    var24 = enumParam576;
                case Skin(enumParam577):
                    var24 = enumParam577;
                case Head(enumParam578):
                    var24 = enumParam578;
                case Aspect(enumParam579):
                    var24 = enumParam579;
                case BossRushStatueUnlock(enumParam580):
                    var24 = enumParam580;
            }
            ii._itemData = dataItem.byId.get(var24);
        }
        var tier12: String = ii._itemData.tier1;
        var var105: String = "Brutality";
        if (tier12 == "Brutality") {
            if (ii._itemData == null) {
                dataItem2 = Data.item;
                iiKind3 = ii.kind;
                switch (iiKind3) {
                    case Weapon(enumParam581):
                        var105 = enumParam581;
                    case Active(enumParam582):
                        var105 = enumParam582;
                    case Talisman(enumParam583):
                        var105 = enumParam583;
                    case BagItem(enumParam584):
                        var105 = enumParam584;
                    case __D_Passive:
                        var105 = null;
                    case Consumable(enumParam585):
                        var105 = enumParam585;
                    case PreciousLoot(enumParam586):
                        var105 = enumParam586;
                    case Meta(enumParam587):
                        var105 = enumParam587;
                    case Perk(enumParam588):
                        var105 = enumParam588;
                    case Skin(enumParam589):
                        var105 = enumParam589;
                    case Head(enumParam590):
                        var105 = enumParam590;
                    case Aspect(enumParam591):
                        var105 = enumParam591;
                    case BossRushStatueUnlock(enumParam592):
                        var105 = enumParam592;
                }
                ii._itemData = dataItem2.byId.get(var105);
            }
            if (ii._itemData.tier1 != null) {
                if (ii._itemData == null) {
                    dataItem3 = Data.item;
                    iiKind4 = ii.kind;
                    switch (iiKind4) {
                        case Weapon(enumParam593):
                            var105 = enumParam593;
                        case Active(enumParam594):
                            var105 = enumParam594;
                        case Talisman(enumParam595):
                            var105 = enumParam595;
                        case BagItem(enumParam596):
                            var105 = enumParam596;
                        case __D_Passive:
                            var105 = null;
                        case Consumable(enumParam597):
                            var105 = enumParam597;
                        case PreciousLoot(enumParam598):
                            var105 = enumParam598;
                        case Meta(enumParam599):
                            var105 = enumParam599;
                        case Perk(enumParam600):
                            var105 = enumParam600;
                        case Skin(enumParam601):
                            var105 = enumParam601;
                        case Head(enumParam602):
                            var105 = enumParam602;
                        case Aspect(enumParam603):
                            var105 = enumParam603;
                        case BossRushStatueUnlock(enumParam604):
                            var105 = enumParam604;
                    }
                    ii._itemData = dataItem3.byId.get(var105);
                }
                var28 = ii._itemData.tier2 != null;
            } else {
                var28 = false;
            }
            if (var28) {
                if (ii._itemData == null) {
                    dataItem4 = Data.item;
                    iiKind5 = ii.kind;
                    switch (iiKind5) {
                        case Weapon(enumParam605):
                            var105 = enumParam605;
                        case Active(enumParam606):
                            var105 = enumParam606;
                        case Talisman(enumParam607):
                            var105 = enumParam607;
                        case BagItem(enumParam608):
                            var105 = enumParam608;
                        case __D_Passive:
                            var105 = null;
                        case Consumable(enumParam609):
                            var105 = enumParam609;
                        case PreciousLoot(enumParam610):
                            var105 = enumParam610;
                        case Meta(enumParam611):
                            var105 = enumParam611;
                        case Perk(enumParam612):
                            var105 = enumParam612;
                        case Skin(enumParam613):
                            var105 = enumParam613;
                        case Head(enumParam614):
                            var105 = enumParam614;
                        case Aspect(enumParam615):
                            var105 = enumParam615;
                        case BossRushStatueUnlock(enumParam616):
                            var105 = enumParam616;
                    }
                    ii._itemData = dataItem4.byId.get(var105);
                }
                tier22 = ii._itemData.tier2;
                var172 = "Tactic";
                if (tier22 == "Tactic") {
                    colorLiquid = "RedPurple";
                } else {
                    if (ii._itemData == null) {
                        dataItem5 = Data.item;
                        iiKind6 = ii.kind;
                        switch (iiKind6) {
                            case Weapon(enumParam617):
                                var172 = enumParam617;
                            case Active(enumParam618):
                                var172 = enumParam618;
                            case Talisman(enumParam619):
                                var172 = enumParam619;
                            case BagItem(enumParam620):
                                var172 = enumParam620;
                            case __D_Passive:
                                var172 = null;
                            case Consumable(enumParam621):
                                var172 = enumParam621;
                            case PreciousLoot(enumParam622):
                                var172 = enumParam622;
                            case Meta(enumParam623):
                                var172 = enumParam623;
                            case Perk(enumParam624):
                                var172 = enumParam624;
                            case Skin(enumParam625):
                                var172 = enumParam625;
                            case Head(enumParam626):
                                var172 = enumParam626;
                            case Aspect(enumParam627):
                                var172 = enumParam627;
                            case BossRushStatueUnlock(enumParam628):
                                var172 = enumParam628;
                        }
                        ii._itemData = dataItem5.byId.get(var172);
                    }
                    if (ii._itemData.tier2 == "Survival") {
                        colorLiquid = "RedGreen";
                    }
                }
            } else {
                colorLiquid = "Red";
            }
        } else {
            if (ii._itemData == null) {
                dataItem6 = Data.item;
                iiKind7 = ii.kind;
                switch (iiKind7) {
                    case Weapon(enumParam629):
                        var105 = enumParam629;
                    case Active(enumParam630):
                        var105 = enumParam630;
                    case Talisman(enumParam631):
                        var105 = enumParam631;
                    case BagItem(enumParam632):
                        var105 = enumParam632;
                    case __D_Passive:
                        var105 = null;
                    case Consumable(enumParam633):
                        var105 = enumParam633;
                    case PreciousLoot(enumParam634):
                        var105 = enumParam634;
                    case Meta(enumParam635):
                        var105 = enumParam635;
                    case Perk(enumParam636):
                        var105 = enumParam636;
                    case Skin(enumParam637):
                        var105 = enumParam637;
                    case Head(enumParam638):
                        var105 = enumParam638;
                    case Aspect(enumParam639):
                        var105 = enumParam639;
                    case BossRushStatueUnlock(enumParam640):
                        var105 = enumParam640;
                }
                ii._itemData = dataItem6.byId.get(var105);
            }
            var tier13: String = ii._itemData.tier1;
            var var221: String = "Tactic";
            if (tier13 == "Tactic") {
                if (ii._itemData == null) {
                    dataItem7 = Data.item;
                    iiKind8 = ii.kind;
                    switch (iiKind8) {
                        case Weapon(enumParam641):
                            var221 = enumParam641;
                        case Active(enumParam642):
                            var221 = enumParam642;
                        case Talisman(enumParam643):
                            var221 = enumParam643;
                        case BagItem(enumParam644):
                            var221 = enumParam644;
                        case __D_Passive:
                            var221 = null;
                        case Consumable(enumParam645):
                            var221 = enumParam645;
                        case PreciousLoot(enumParam646):
                            var221 = enumParam646;
                        case Meta(enumParam647):
                            var221 = enumParam647;
                        case Perk(enumParam648):
                            var221 = enumParam648;
                        case Skin(enumParam649):
                            var221 = enumParam649;
                        case Head(enumParam650):
                            var221 = enumParam650;
                        case Aspect(enumParam651):
                            var221 = enumParam651;
                        case BossRushStatueUnlock(enumParam652):
                            var221 = enumParam652;
                    }
                    ii._itemData = dataItem7.byId.get(var221);
                }
                if (ii._itemData.tier1 != null) {
                    if (ii._itemData == null) {
                        dataItem8 = Data.item;
                        iiKind9 = ii.kind;
                        switch (iiKind9) {
                            case Weapon(enumParam653):
                                var221 = enumParam653;
                            case Active(enumParam654):
                                var221 = enumParam654;
                            case Talisman(enumParam655):
                                var221 = enumParam655;
                            case BagItem(enumParam656):
                                var221 = enumParam656;
                            case __D_Passive:
                                var221 = null;
                            case Consumable(enumParam657):
                                var221 = enumParam657;
                            case PreciousLoot(enumParam658):
                                var221 = enumParam658;
                            case Meta(enumParam659):
                                var221 = enumParam659;
                            case Perk(enumParam660):
                                var221 = enumParam660;
                            case Skin(enumParam661):
                                var221 = enumParam661;
                            case Head(enumParam662):
                                var221 = enumParam662;
                            case Aspect(enumParam663):
                                var221 = enumParam663;
                            case BossRushStatueUnlock(enumParam664):
                                var221 = enumParam664;
                        }
                        ii._itemData = dataItem8.byId.get(var221);
                    }
                    var266 = ii._itemData.tier2 != null;
                } else {
                    var266 = false;
                }
                if (var266) {
                    if (ii._itemData == null) {
                        dataItem9 = Data.item;
                        iiKind10 = ii.kind;
                        switch (iiKind10) {
                            case Weapon(enumParam665):
                                var221 = enumParam665;
                            case Active(enumParam666):
                                var221 = enumParam666;
                            case Talisman(enumParam667):
                                var221 = enumParam667;
                            case BagItem(enumParam668):
                                var221 = enumParam668;
                            case __D_Passive:
                                var221 = null;
                            case Consumable(enumParam669):
                                var221 = enumParam669;
                            case PreciousLoot(enumParam670):
                                var221 = enumParam670;
                            case Meta(enumParam671):
                                var221 = enumParam671;
                            case Perk(enumParam672):
                                var221 = enumParam672;
                            case Skin(enumParam673):
                                var221 = enumParam673;
                            case Head(enumParam674):
                                var221 = enumParam674;
                            case Aspect(enumParam675):
                                var221 = enumParam675;
                            case BossRushStatueUnlock(enumParam676):
                                var221 = enumParam676;
                        }
                        ii._itemData = dataItem9.byId.get(var221);
                    }
                    tier23 = ii._itemData.tier2;
                    var289 = "Brutality";
                    if (tier23 == "Brutality") {
                        flip = true;
                        colorLiquid = "RedPurple";
                    } else {
                        if (ii._itemData == null) {
                            dataItem10 = Data.item;
                            iiKind11 = ii.kind;
                            switch (iiKind11) {
                                case Weapon(enumParam677):
                                    var289 = enumParam677;
                                case Active(enumParam678):
                                    var289 = enumParam678;
                                case Talisman(enumParam679):
                                    var289 = enumParam679;
                                case BagItem(enumParam680):
                                    var289 = enumParam680;
                                case __D_Passive:
                                    var289 = null;
                                case Consumable(enumParam681):
                                    var289 = enumParam681;
                                case PreciousLoot(enumParam682):
                                    var289 = enumParam682;
                                case Meta(enumParam683):
                                    var289 = enumParam683;
                                case Perk(enumParam684):
                                    var289 = enumParam684;
                                case Skin(enumParam685):
                                    var289 = enumParam685;
                                case Head(enumParam686):
                                    var289 = enumParam686;
                                case Aspect(enumParam687):
                                    var289 = enumParam687;
                                case BossRushStatueUnlock(enumParam688):
                                    var289 = enumParam688;
                            }
                            ii._itemData = dataItem10.byId.get(var289);
                        }
                        if (ii._itemData.tier2 == "Survival") {
                            flip = true;
                            colorLiquid = "GreenPurple";
                        }
                    }
                } else {
                    colorLiquid = "Purple";
                }
            } else {
                if (ii._itemData == null) {
                    dataItem11 = Data.item;
                    iiKind12 = ii.kind;
                    switch (iiKind12) {
                        case Weapon(enumParam689):
                            var221 = enumParam689;
                        case Active(enumParam690):
                            var221 = enumParam690;
                        case Talisman(enumParam691):
                            var221 = enumParam691;
                        case BagItem(enumParam692):
                            var221 = enumParam692;
                        case __D_Passive:
                            var221 = null;
                        case Consumable(enumParam693):
                            var221 = enumParam693;
                        case PreciousLoot(enumParam694):
                            var221 = enumParam694;
                        case Meta(enumParam695):
                            var221 = enumParam695;
                        case Perk(enumParam696):
                            var221 = enumParam696;
                        case Skin(enumParam697):
                            var221 = enumParam697;
                        case Head(enumParam698):
                            var221 = enumParam698;
                        case Aspect(enumParam699):
                            var221 = enumParam699;
                        case BossRushStatueUnlock(enumParam700):
                            var221 = enumParam700;
                    }
                    ii._itemData = dataItem11.byId.get(var221);
                }
                tier14 = ii._itemData.tier1;
                var340 = "Survival";
                if (tier14 == "Survival") {
                    if (ii._itemData == null) {
                        dataItem12 = Data.item;
                        iiKind13 = ii.kind;
                        switch (iiKind13) {
                            case Weapon(enumParam701):
                                var340 = enumParam701;
                            case Active(enumParam702):
                                var340 = enumParam702;
                            case Talisman(enumParam703):
                                var340 = enumParam703;
                            case BagItem(enumParam704):
                                var340 = enumParam704;
                            case __D_Passive:
                                var340 = null;
                            case Consumable(enumParam705):
                                var340 = enumParam705;
                            case PreciousLoot(enumParam706):
                                var340 = enumParam706;
                            case Meta(enumParam707):
                                var340 = enumParam707;
                            case Perk(enumParam708):
                                var340 = enumParam708;
                            case Skin(enumParam709):
                                var340 = enumParam709;
                            case Head(enumParam710):
                                var340 = enumParam710;
                            case Aspect(enumParam711):
                                var340 = enumParam711;
                            case BossRushStatueUnlock(enumParam712):
                                var340 = enumParam712;
                        }
                        ii._itemData = dataItem12.byId.get(var340);
                    }
                    if (ii._itemData.tier1 != null) {
                        if (ii._itemData == null) {
                            dataItem13 = Data.item;
                            iiKind14 = ii.kind;
                            switch (iiKind14) {
                                case Weapon(enumParam713):
                                    var340 = enumParam713;
                                case Active(enumParam714):
                                    var340 = enumParam714;
                                case Talisman(enumParam715):
                                    var340 = enumParam715;
                                case BagItem(enumParam716):
                                    var340 = enumParam716;
                                case __D_Passive:
                                    var340 = null;
                                case Consumable(enumParam717):
                                    var340 = enumParam717;
                                case PreciousLoot(enumParam718):
                                    var340 = enumParam718;
                                case Meta(enumParam719):
                                    var340 = enumParam719;
                                case Perk(enumParam720):
                                    var340 = enumParam720;
                                case Skin(enumParam721):
                                    var340 = enumParam721;
                                case Head(enumParam722):
                                    var340 = enumParam722;
                                case Aspect(enumParam723):
                                    var340 = enumParam723;
                                case BossRushStatueUnlock(enumParam724):
                                    var340 = enumParam724;
                            }
                            ii._itemData = dataItem13.byId.get(var340);
                        }
                        var385 = ii._itemData.tier2 != null;
                    } else {
                        var385 = false;
                    }
                    if (var385) {
                        if (ii._itemData == null) {
                            dataItem14 = Data.item;
                            iiKind15 = ii.kind;
                            switch (iiKind15) {
                                case Weapon(enumParam725):
                                    var340 = enumParam725;
                                case Active(enumParam726):
                                    var340 = enumParam726;
                                case Talisman(enumParam727):
                                    var340 = enumParam727;
                                case BagItem(enumParam728):
                                    var340 = enumParam728;
                                case __D_Passive:
                                    var340 = null;
                                case Consumable(enumParam729):
                                    var340 = enumParam729;
                                case PreciousLoot(enumParam730):
                                    var340 = enumParam730;
                                case Meta(enumParam731):
                                    var340 = enumParam731;
                                case Perk(enumParam732):
                                    var340 = enumParam732;
                                case Skin(enumParam733):
                                    var340 = enumParam733;
                                case Head(enumParam734):
                                    var340 = enumParam734;
                                case Aspect(enumParam735):
                                    var340 = enumParam735;
                                case BossRushStatueUnlock(enumParam736):
                                    var340 = enumParam736;
                            }
                            ii._itemData = dataItem14.byId.get(var340);
                        }
                        tier24 = ii._itemData.tier2;
                        var408 = "Brutality";
                        if (tier24 == "Brutality") {
                            flip = true;
                            colorLiquid = "RedGreen";
                        } else {
                            if (ii._itemData == null) {
                                dataItem15 = Data.item;
                                iiKind16 = ii.kind;
                                switch (iiKind16) {
                                    case Weapon(enumParam737):
                                        var408 = enumParam737;
                                    case Active(enumParam738):
                                        var408 = enumParam738;
                                    case Talisman(enumParam739):
                                        var408 = enumParam739;
                                    case BagItem(enumParam740):
                                        var408 = enumParam740;
                                    case __D_Passive:
                                        var408 = null;
                                    case Consumable(enumParam741):
                                        var408 = enumParam741;
                                    case PreciousLoot(enumParam742):
                                        var408 = enumParam742;
                                    case Meta(enumParam743):
                                        var408 = enumParam743;
                                    case Perk(enumParam744):
                                        var408 = enumParam744;
                                    case Skin(enumParam745):
                                        var408 = enumParam745;
                                    case Head(enumParam746):
                                        var408 = enumParam746;
                                    case Aspect(enumParam747):
                                        var408 = enumParam747;
                                    case BossRushStatueUnlock(enumParam748):
                                        var408 = enumParam748;
                                }
                                ii._itemData = dataItem15.byId.get(var408);
                            }
                            if (ii._itemData.tier2 == "Tactic") {
                                colorLiquid = "GreenPurple";
                            }
                        }
                    } else {
                        colorLiquid = "Green";
                    }
                } else {
                    if (ii._itemData == null) {
                        dataItem16 = Data.item;
                        iiKind17 = ii.kind;
                        switch (iiKind17) {
                            case Weapon(enumParam749):
                                var340 = enumParam749;
                            case Active(enumParam750):
                                var340 = enumParam750;
                            case Talisman(enumParam751):
                                var340 = enumParam751;
                            case BagItem(enumParam752):
                                var340 = enumParam752;
                            case __D_Passive:
                                var340 = null;
                            case Consumable(enumParam753):
                                var340 = enumParam753;
                            case PreciousLoot(enumParam754):
                                var340 = enumParam754;
                            case Meta(enumParam755):
                                var340 = enumParam755;
                            case Perk(enumParam756):
                                var340 = enumParam756;
                            case Skin(enumParam757):
                                var340 = enumParam757;
                            case Head(enumParam758):
                                var340 = enumParam758;
                            case Aspect(enumParam759):
                                var340 = enumParam759;
                            case BossRushStatueUnlock(enumParam760):
                                var340 = enumParam760;
                        }
                        ii._itemData = dataItem16.byId.get(var340);
                    }
                    if (ii._itemData.group == 9) {
                        colorLiquid = "Meta";
                    } else {
                        colorLiquid = "NoColor";
                    }
                }
            }
        }
        var var30: Null<Float> = 0.5;
        var var31: Null<Float> = 0.5;
        if (var31 == null) {
            var31 = 0.0;
        }
        if (var30 == null) {
            var30 = 0.0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, this.nameFlask + "liquid" + colorLiquid, 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var30, Float);
        pivot2.centerFactorY = cast(var31, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.liquid = hSprite;
        if (flip) {
            var liquid2: HSprite = this.liquid;
            liquid2.posChanged = true;
            liquid2.scaleX = -1.0;
        }
        this.cont.addChildAt(this.liquid, en.deco.CellFlask.DP_LIQU);
        var var478: Null<Float> = 0.5;
        var var43: Null<Float> = 0.5;
        if (var43 == null) {
            var43 = 0.0;
        }
        if (var478 == null) {
            var478 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.fx, "fioleGlow" + colorLiquid, 0, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var478, Float);
        pivot3.centerFactorY = cast(var43, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.glow = hSprite2;
        this.glow.blendMode = h2d.BlendMode.Add;
        var var498: Float = 0.5 + Math.random() * 0.5;
        this.glow.alpha = var498;
        var glow2: HSprite = this.glow;
        var var509: Float = Math.random() * 3.14 * (Std.random(2) * 2 - 1);
        glow2.posChanged = true;
        glow2.rotation = var509;
        this.cont.addChildAt(this.glow, en.deco.CellFlask.DP_GLOW);
        this.isFree = false;
        this.dVItem = 15.0 + Math.random() * 15.0;
        this.dItem = 1.0 + Math.random();
        this.dGlow = 80.0 + Math.random() * 20.0;
        if (!immediate) {
            this.liquid.alpha = this.glow.alpha = 0.0;
            var tw2: Tweenie = this.tw;
            var var54: (Void -> Dynamic) = () -> this.glow.alpha;
            if (var54 == null) {
                var55 = null;
            } else {
                var55 = () -> cast(var54(), Float);
            }
            var var56: ((Dynamic) -> Void) = (_setV) -> this.glow.alpha = cast(_setV, Float);
            var57 = var56;
            var _tween: Tween = Tweenie.inlineL357(tw2, var55, var57, null, 0.5 + Math.random() * 0.5, 300.0);
            var tw3: Tweenie = this.tw;
            var var538: (Void -> Dynamic) = () -> this.liquid.alpha;
            if (var538 == null) {
                var539 = null;
            } else {
                var539 = () -> cast(var538(), Float);
            }
            var var540: ((Dynamic) -> Void) = (_setV) -> this.liquid.alpha = cast(_setV, Float);
            var541 = var540;
            _tween = Tweenie.inlineL357(tw3, var539, var541, null, 1.0, 300.0);
            this._level.fx.flaskUnlocked(this, (StringTools.startsWith(colorLiquid, "Red") ? 16711680 : (StringTools.startsWith(colorLiquid, "Green") ? 244227 : (StringTools.startsWith(colorLiquid, "Purple") ? 15218410 : 16777215))));
        }
    }

    public override function initChain(offset: Int = 0): Void {
        var r: Room;
        var var5: LevelMap;
        var fcx: Int;
        var fcy: Int;
        if (this._level == null) {
            r = null;
        } else {
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.map;
            }
            var cx2: Int = this.cx;
            r = var5.getRoomAt(cx2, this.cy);
        }
        if (r != null) {
            for (fz in r.getMarkersOfType("CustomDeco")) {
                fcx = fz.cx + r.x;
                fcy = fz.cy + r.y;
                if (fz.customId.indexOf("flaskZone", null) != -1 && this.cx >= fcx && this.cx < fcx + fz.width && this.cy >= fcy && this.cy < fcy + fz.height) {
                    this.zone = cast(Std.parseInt(fz.customId.substr(-1, null)), Int);
                }
            }
        }
        var nameFlask2: String = this.nameFlask;
        var offset1: Int = switch (nameFlask2) {
            case "fioleA": 16;
            case "fioleB": 24;
            case "fioleC": 24;
            default: 16;
        }
        super.initChain(offset1);
    }

    public override function initTingle(dir: Int, fromHero: Bool): Void {
        var var26: Float;
        var var61: Float;
        super.initTingle(dir, fromHero);
        if (en.deco.CellFlask.tingleSounds == null) {
            en.deco.CellFlask.tingleSounds = [(cast hxd.Res.get_loader().loadCache("sfx/env/chain_bottle1.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_bottle2.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_bottle3.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_bottle4.wav", hxd.res.Sound) : hxd.res.Sound)];
        }
        if (fromHero) {
            var lAudio2: LevelAudio = this._level.lAudio;
            var var52: hxd.res.Sound = en.deco.CellFlask.tingleSounds[Std.random(en.deco.CellFlask.tingleSounds.length)];
            if (this.spr != null) {
                var26 = this.spr.x;
            } else {
                var26 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var61 = this.spr.y;
            } else {
                var61 = (this.cy + this.yr) * 24.0;
            }
            lAudio2.playEventAt(var52, var26, var61, null, null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.isFree && this.item != null && this.glow != null) {
            var item2: h2d.Bitmap = this.item;
            var var16: Float = Math.sin(Std.int(pr.Game.ME.ftime) / this.dVItem) * this.dItem;
            item2.posChanged = true;
            item2.y = var16;
            var var25: Float = Math.cos(Std.int(pr.Game.ME.ftime) / this.dGlow);
            this.glow.alpha = var25 * 0.1 + 0.25;
        }
    }

    public override function getCLID(): Int {
        return en.deco.CellFlask.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var nameFlask2: String = this.nameFlask;
        if (nameFlask2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(nameFlask2, null);
            var var21: Int = ofString2.length + 1;
            if (var21 >= 0 && var21 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var21;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var21);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        __ctx.addKnownRef(this.invItem);
        var zone2: Int = this.zone;
        if (zone2 >= 0 && zone2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = zone2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), zone2);
            @:privateAccess out8.pos += 4;
        }
        var var86: Int = (this.isFree ? 1 : 0);
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
            (@:privateAccess out9.__expand(0));
        }
        var b7: hl.Bytes = (@:privateAccess out9.b);
        var pos7: Int = (@:privateAccess out9.pos);
        @:privateAccess out9.pos = pos7 + 1;
        b7[pos7] = var86;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("nameFlask");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("invItem");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("zone");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isFree");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.CellFlask.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var17: Int = input2.get(inPos2);
        if (var17 == 128) {
            var17 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var17 == 0) {
            var8 = null;
        } else {
            var8 = __ctx.input.getString(__ctx.inPos, var17 - 1, null);
            __ctx.inPos += var17 - 1;
        }
        this.nameFlask = var8;
        this.invItem = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var33: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var35: Int = input3.get(inPos3);
        if (var35 == 128) {
            var35 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.zone = var35;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.isFree = input4.get(inPos4) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.CellFlask.__eclids;
    }
}
