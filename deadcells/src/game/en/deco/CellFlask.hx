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
        var var12: String;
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
            var rnd: (Void -> Float) = null;
            var lo: Float = -0.4999;
            var zero: Int = 0;
            if (var66 == null || zero < 0 || !slib3.groups.exists(var66) || (slib3.groups.get(var66) : LibGroup).frames.length <= zero) {
                throw "Unknown group " + var66;
            }
            if (var66 == null) {
                var71 = slib3.currentGroup;
            } else {
                var71 = slib3.groups.get(var66);
            }
            var var27: Float = var71.frames.length - 1 + 0.4999 - lo;
            var28 = (rnd == null ? Math.random() : rnd());
            var var29: Null<Int> = libs.MLib.round(lo + var27 * var28);
            var var30: Null<Float> = 0.5;
            var var31: Null<Float> = 0.5;
            var rtSpriteSmooth72: Null<Bool> = null;
            var rtSpriteParent72: h2d.Object<Dynamic> = null;
            if (var31 == null) {
                var31 = 0.0;
            }
            if (var30 == null) {
                var30 = 0.0;
            }
            if (var29 == null) {
                var29 = 0;
            }
            var hSprite: HSprite = new HSprite(slib2, var63, var29);
            if (rtSpriteParent72 != null) {
                rtSpriteParent72.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var30, Float);
            pivot2.centerFactorY = cast(var31, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (rtSpriteSmooth72 != null) {
                hSprite.smooth = rtSpriteSmooth72;
            }
            this.flask = hSprite;
            this.invItem = null;
        } else {
            var var95: Null<Float> = 0.5;
            var var97: Null<Float> = 0.5;
            var rtSpriteSmooth95: Null<Bool> = null;
            var rtSpriteParent95: h2d.Object<Dynamic> = null;
            if (var97 == null) {
                var97 = 0.0;
            }
            if (var95 == null) {
                var95 = 0.0;
            }
            var hSprite2: HSprite = new HSprite(this._level.slib, this.nameFlask, 0);
            if (rtSpriteParent95 != null) {
                rtSpriteParent95.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(var95, Float);
            pivot3.centerFactorY = cast(var97, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (rtSpriteSmooth95 != null) {
                hSprite2.smooth = rtSpriteSmooth95;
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
        var t: h2d.Tile;
        var var28: Bool;
        var var266: Bool;
        var var385: Bool;
        
        var var57: ((Float) -> Void);
        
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
            var id0: String;
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iiKind2: tool.InventItemKind = ii.kind;
            switch (iiKind2) {
                case Weapon(enumParam569):
                    id0 = enumParam569;
                case Active(enumParam570):
                    id0 = enumParam570;
                case Talisman(enumParam571):
                    id0 = enumParam571;
                case BagItem(enumParam572):
                    id0 = enumParam572;
                case __D_Passive:
                    id0 = null;
                case Consumable(enumParam573):
                    id0 = enumParam573;
                case PreciousLoot(enumParam574):
                    id0 = enumParam574;
                case Meta(enumParam575):
                    id0 = enumParam575;
                case Perk(enumParam576):
                    id0 = enumParam576;
                case Skin(enumParam577):
                    id0 = enumParam577;
                case Head(enumParam578):
                    id0 = enumParam578;
                case Aspect(enumParam579):
                    id0 = enumParam579;
                case BossRushStatueUnlock(enumParam580):
                    id0 = enumParam580;
            }
            ii._itemData = dataItem.byId.get(id0);
        }
        var tier12: String = ii._itemData.tier1;
        if (tier12 == "Brutality") {
            if (ii._itemData == null) {
                var id1: String;
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iiKind3: tool.InventItemKind = ii.kind;
                switch (iiKind3) {
                    case Weapon(enumParam581):
                        id1 = enumParam581;
                    case Active(enumParam582):
                        id1 = enumParam582;
                    case Talisman(enumParam583):
                        id1 = enumParam583;
                    case BagItem(enumParam584):
                        id1 = enumParam584;
                    case __D_Passive:
                        id1 = null;
                    case Consumable(enumParam585):
                        id1 = enumParam585;
                    case PreciousLoot(enumParam586):
                        id1 = enumParam586;
                    case Meta(enumParam587):
                        id1 = enumParam587;
                    case Perk(enumParam588):
                        id1 = enumParam588;
                    case Skin(enumParam589):
                        id1 = enumParam589;
                    case Head(enumParam590):
                        id1 = enumParam590;
                    case Aspect(enumParam591):
                        id1 = enumParam591;
                    case BossRushStatueUnlock(enumParam592):
                        id1 = enumParam592;
                }
                ii._itemData = dataItem2.byId.get(id1);
            }
            if (ii._itemData.tier1 != null) {
                if (ii._itemData == null) {
                    var id2: String;
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iiKind4: tool.InventItemKind = ii.kind;
                    switch (iiKind4) {
                        case Weapon(enumParam593):
                            id2 = enumParam593;
                        case Active(enumParam594):
                            id2 = enumParam594;
                        case Talisman(enumParam595):
                            id2 = enumParam595;
                        case BagItem(enumParam596):
                            id2 = enumParam596;
                        case __D_Passive:
                            id2 = null;
                        case Consumable(enumParam597):
                            id2 = enumParam597;
                        case PreciousLoot(enumParam598):
                            id2 = enumParam598;
                        case Meta(enumParam599):
                            id2 = enumParam599;
                        case Perk(enumParam600):
                            id2 = enumParam600;
                        case Skin(enumParam601):
                            id2 = enumParam601;
                        case Head(enumParam602):
                            id2 = enumParam602;
                        case Aspect(enumParam603):
                            id2 = enumParam603;
                        case BossRushStatueUnlock(enumParam604):
                            id2 = enumParam604;
                    }
                    ii._itemData = dataItem3.byId.get(id2);
                }
                var28 = ii._itemData.tier2 != null;
            } else {
                var28 = false;
            }
            if (var28) {
                if (ii._itemData == null) {
                    var id3: String;
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iiKind5: tool.InventItemKind = ii.kind;
                    switch (iiKind5) {
                        case Weapon(enumParam605):
                            id3 = enumParam605;
                        case Active(enumParam606):
                            id3 = enumParam606;
                        case Talisman(enumParam607):
                            id3 = enumParam607;
                        case BagItem(enumParam608):
                            id3 = enumParam608;
                        case __D_Passive:
                            id3 = null;
                        case Consumable(enumParam609):
                            id3 = enumParam609;
                        case PreciousLoot(enumParam610):
                            id3 = enumParam610;
                        case Meta(enumParam611):
                            id3 = enumParam611;
                        case Perk(enumParam612):
                            id3 = enumParam612;
                        case Skin(enumParam613):
                            id3 = enumParam613;
                        case Head(enumParam614):
                            id3 = enumParam614;
                        case Aspect(enumParam615):
                            id3 = enumParam615;
                        case BossRushStatueUnlock(enumParam616):
                            id3 = enumParam616;
                    }
                    ii._itemData = dataItem4.byId.get(id3);
                }
                var tier22: String = ii._itemData.tier2;
                var var172: String;
                if (tier22 == "Tactic") {
                    colorLiquid = "RedPurple";
                } else {
                    if (ii._itemData == null) {
                        var id4: String;
                        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iiKind6: tool.InventItemKind = ii.kind;
                        switch (iiKind6) {
                            case Weapon(enumParam617):
                                id4 = enumParam617;
                            case Active(enumParam618):
                                id4 = enumParam618;
                            case Talisman(enumParam619):
                                id4 = enumParam619;
                            case BagItem(enumParam620):
                                id4 = enumParam620;
                            case __D_Passive:
                                id4 = null;
                            case Consumable(enumParam621):
                                id4 = enumParam621;
                            case PreciousLoot(enumParam622):
                                id4 = enumParam622;
                            case Meta(enumParam623):
                                id4 = enumParam623;
                            case Perk(enumParam624):
                                id4 = enumParam624;
                            case Skin(enumParam625):
                                id4 = enumParam625;
                            case Head(enumParam626):
                                id4 = enumParam626;
                            case Aspect(enumParam627):
                                id4 = enumParam627;
                            case BossRushStatueUnlock(enumParam628):
                                id4 = enumParam628;
                        }
                        ii._itemData = dataItem5.byId.get(id4);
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
                var id5: String;
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iiKind7: tool.InventItemKind = ii.kind;
                switch (iiKind7) {
                    case Weapon(enumParam629):
                        id5 = enumParam629;
                    case Active(enumParam630):
                        id5 = enumParam630;
                    case Talisman(enumParam631):
                        id5 = enumParam631;
                    case BagItem(enumParam632):
                        id5 = enumParam632;
                    case __D_Passive:
                        id5 = null;
                    case Consumable(enumParam633):
                        id5 = enumParam633;
                    case PreciousLoot(enumParam634):
                        id5 = enumParam634;
                    case Meta(enumParam635):
                        id5 = enumParam635;
                    case Perk(enumParam636):
                        id5 = enumParam636;
                    case Skin(enumParam637):
                        id5 = enumParam637;
                    case Head(enumParam638):
                        id5 = enumParam638;
                    case Aspect(enumParam639):
                        id5 = enumParam639;
                    case BossRushStatueUnlock(enumParam640):
                        id5 = enumParam640;
                }
                ii._itemData = dataItem6.byId.get(id5);
            }
            var tier13: String = ii._itemData.tier1;
            var var221: String;
            if (tier13 == "Tactic") {
                if (ii._itemData == null) {
                    var id6: String;
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iiKind8: tool.InventItemKind = ii.kind;
                    switch (iiKind8) {
                        case Weapon(enumParam641):
                            id6 = enumParam641;
                        case Active(enumParam642):
                            id6 = enumParam642;
                        case Talisman(enumParam643):
                            id6 = enumParam643;
                        case BagItem(enumParam644):
                            id6 = enumParam644;
                        case __D_Passive:
                            id6 = null;
                        case Consumable(enumParam645):
                            id6 = enumParam645;
                        case PreciousLoot(enumParam646):
                            id6 = enumParam646;
                        case Meta(enumParam647):
                            id6 = enumParam647;
                        case Perk(enumParam648):
                            id6 = enumParam648;
                        case Skin(enumParam649):
                            id6 = enumParam649;
                        case Head(enumParam650):
                            id6 = enumParam650;
                        case Aspect(enumParam651):
                            id6 = enumParam651;
                        case BossRushStatueUnlock(enumParam652):
                            id6 = enumParam652;
                    }
                    ii._itemData = dataItem7.byId.get(id6);
                }
                if (ii._itemData.tier1 != null) {
                    if (ii._itemData == null) {
                        var id7: String;
                        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iiKind9: tool.InventItemKind = ii.kind;
                        switch (iiKind9) {
                            case Weapon(enumParam653):
                                id7 = enumParam653;
                            case Active(enumParam654):
                                id7 = enumParam654;
                            case Talisman(enumParam655):
                                id7 = enumParam655;
                            case BagItem(enumParam656):
                                id7 = enumParam656;
                            case __D_Passive:
                                id7 = null;
                            case Consumable(enumParam657):
                                id7 = enumParam657;
                            case PreciousLoot(enumParam658):
                                id7 = enumParam658;
                            case Meta(enumParam659):
                                id7 = enumParam659;
                            case Perk(enumParam660):
                                id7 = enumParam660;
                            case Skin(enumParam661):
                                id7 = enumParam661;
                            case Head(enumParam662):
                                id7 = enumParam662;
                            case Aspect(enumParam663):
                                id7 = enumParam663;
                            case BossRushStatueUnlock(enumParam664):
                                id7 = enumParam664;
                        }
                        ii._itemData = dataItem8.byId.get(id7);
                    }
                    var266 = ii._itemData.tier2 != null;
                } else {
                    var266 = false;
                }
                if (var266) {
                    if (ii._itemData == null) {
                        var id8: String;
                        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iiKind10: tool.InventItemKind = ii.kind;
                        switch (iiKind10) {
                            case Weapon(enumParam665):
                                id8 = enumParam665;
                            case Active(enumParam666):
                                id8 = enumParam666;
                            case Talisman(enumParam667):
                                id8 = enumParam667;
                            case BagItem(enumParam668):
                                id8 = enumParam668;
                            case __D_Passive:
                                id8 = null;
                            case Consumable(enumParam669):
                                id8 = enumParam669;
                            case PreciousLoot(enumParam670):
                                id8 = enumParam670;
                            case Meta(enumParam671):
                                id8 = enumParam671;
                            case Perk(enumParam672):
                                id8 = enumParam672;
                            case Skin(enumParam673):
                                id8 = enumParam673;
                            case Head(enumParam674):
                                id8 = enumParam674;
                            case Aspect(enumParam675):
                                id8 = enumParam675;
                            case BossRushStatueUnlock(enumParam676):
                                id8 = enumParam676;
                        }
                        ii._itemData = dataItem9.byId.get(id8);
                    }
                    var tier23: String = ii._itemData.tier2;
                    var var289: String;
                    if (tier23 == "Brutality") {
                        flip = true;
                        colorLiquid = "RedPurple";
                    } else {
                        if (ii._itemData == null) {
                            var id9: String;
                            var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iiKind11: tool.InventItemKind = ii.kind;
                            switch (iiKind11) {
                                case Weapon(enumParam677):
                                    id9 = enumParam677;
                                case Active(enumParam678):
                                    id9 = enumParam678;
                                case Talisman(enumParam679):
                                    id9 = enumParam679;
                                case BagItem(enumParam680):
                                    id9 = enumParam680;
                                case __D_Passive:
                                    id9 = null;
                                case Consumable(enumParam681):
                                    id9 = enumParam681;
                                case PreciousLoot(enumParam682):
                                    id9 = enumParam682;
                                case Meta(enumParam683):
                                    id9 = enumParam683;
                                case Perk(enumParam684):
                                    id9 = enumParam684;
                                case Skin(enumParam685):
                                    id9 = enumParam685;
                                case Head(enumParam686):
                                    id9 = enumParam686;
                                case Aspect(enumParam687):
                                    id9 = enumParam687;
                                case BossRushStatueUnlock(enumParam688):
                                    id9 = enumParam688;
                            }
                            ii._itemData = dataItem10.byId.get(id9);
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
                    var id10: String;
                    var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iiKind12: tool.InventItemKind = ii.kind;
                    switch (iiKind12) {
                        case Weapon(enumParam689):
                            id10 = enumParam689;
                        case Active(enumParam690):
                            id10 = enumParam690;
                        case Talisman(enumParam691):
                            id10 = enumParam691;
                        case BagItem(enumParam692):
                            id10 = enumParam692;
                        case __D_Passive:
                            id10 = null;
                        case Consumable(enumParam693):
                            id10 = enumParam693;
                        case PreciousLoot(enumParam694):
                            id10 = enumParam694;
                        case Meta(enumParam695):
                            id10 = enumParam695;
                        case Perk(enumParam696):
                            id10 = enumParam696;
                        case Skin(enumParam697):
                            id10 = enumParam697;
                        case Head(enumParam698):
                            id10 = enumParam698;
                        case Aspect(enumParam699):
                            id10 = enumParam699;
                        case BossRushStatueUnlock(enumParam700):
                            id10 = enumParam700;
                    }
                    ii._itemData = dataItem11.byId.get(id10);
                }
                var tier14: String = ii._itemData.tier1;
                var var340: String;
                if (tier14 == "Survival") {
                    if (ii._itemData == null) {
                        var id11: String;
                        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iiKind13: tool.InventItemKind = ii.kind;
                        switch (iiKind13) {
                            case Weapon(enumParam701):
                                id11 = enumParam701;
                            case Active(enumParam702):
                                id11 = enumParam702;
                            case Talisman(enumParam703):
                                id11 = enumParam703;
                            case BagItem(enumParam704):
                                id11 = enumParam704;
                            case __D_Passive:
                                id11 = null;
                            case Consumable(enumParam705):
                                id11 = enumParam705;
                            case PreciousLoot(enumParam706):
                                id11 = enumParam706;
                            case Meta(enumParam707):
                                id11 = enumParam707;
                            case Perk(enumParam708):
                                id11 = enumParam708;
                            case Skin(enumParam709):
                                id11 = enumParam709;
                            case Head(enumParam710):
                                id11 = enumParam710;
                            case Aspect(enumParam711):
                                id11 = enumParam711;
                            case BossRushStatueUnlock(enumParam712):
                                id11 = enumParam712;
                        }
                        ii._itemData = dataItem12.byId.get(id11);
                    }
                    if (ii._itemData.tier1 != null) {
                        if (ii._itemData == null) {
                            var id12: String;
                            var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iiKind14: tool.InventItemKind = ii.kind;
                            switch (iiKind14) {
                                case Weapon(enumParam713):
                                    id12 = enumParam713;
                                case Active(enumParam714):
                                    id12 = enumParam714;
                                case Talisman(enumParam715):
                                    id12 = enumParam715;
                                case BagItem(enumParam716):
                                    id12 = enumParam716;
                                case __D_Passive:
                                    id12 = null;
                                case Consumable(enumParam717):
                                    id12 = enumParam717;
                                case PreciousLoot(enumParam718):
                                    id12 = enumParam718;
                                case Meta(enumParam719):
                                    id12 = enumParam719;
                                case Perk(enumParam720):
                                    id12 = enumParam720;
                                case Skin(enumParam721):
                                    id12 = enumParam721;
                                case Head(enumParam722):
                                    id12 = enumParam722;
                                case Aspect(enumParam723):
                                    id12 = enumParam723;
                                case BossRushStatueUnlock(enumParam724):
                                    id12 = enumParam724;
                            }
                            ii._itemData = dataItem13.byId.get(id12);
                        }
                        var385 = ii._itemData.tier2 != null;
                    } else {
                        var385 = false;
                    }
                    if (var385) {
                        if (ii._itemData == null) {
                            var id13: String;
                            var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iiKind15: tool.InventItemKind = ii.kind;
                            switch (iiKind15) {
                                case Weapon(enumParam725):
                                    id13 = enumParam725;
                                case Active(enumParam726):
                                    id13 = enumParam726;
                                case Talisman(enumParam727):
                                    id13 = enumParam727;
                                case BagItem(enumParam728):
                                    id13 = enumParam728;
                                case __D_Passive:
                                    id13 = null;
                                case Consumable(enumParam729):
                                    id13 = enumParam729;
                                case PreciousLoot(enumParam730):
                                    id13 = enumParam730;
                                case Meta(enumParam731):
                                    id13 = enumParam731;
                                case Perk(enumParam732):
                                    id13 = enumParam732;
                                case Skin(enumParam733):
                                    id13 = enumParam733;
                                case Head(enumParam734):
                                    id13 = enumParam734;
                                case Aspect(enumParam735):
                                    id13 = enumParam735;
                                case BossRushStatueUnlock(enumParam736):
                                    id13 = enumParam736;
                            }
                            ii._itemData = dataItem14.byId.get(id13);
                        }
                        var tier24: String = ii._itemData.tier2;
                        var var408: String;
                        if (tier24 == "Brutality") {
                            flip = true;
                            colorLiquid = "RedGreen";
                        } else {
                            if (ii._itemData == null) {
                                var id14: String;
                                var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iiKind16: tool.InventItemKind = ii.kind;
                                switch (iiKind16) {
                                    case Weapon(enumParam737):
                                        id14 = enumParam737;
                                    case Active(enumParam738):
                                        id14 = enumParam738;
                                    case Talisman(enumParam739):
                                        id14 = enumParam739;
                                    case BagItem(enumParam740):
                                        id14 = enumParam740;
                                    case __D_Passive:
                                        id14 = null;
                                    case Consumable(enumParam741):
                                        id14 = enumParam741;
                                    case PreciousLoot(enumParam742):
                                        id14 = enumParam742;
                                    case Meta(enumParam743):
                                        id14 = enumParam743;
                                    case Perk(enumParam744):
                                        id14 = enumParam744;
                                    case Skin(enumParam745):
                                        id14 = enumParam745;
                                    case Head(enumParam746):
                                        id14 = enumParam746;
                                    case Aspect(enumParam747):
                                        id14 = enumParam747;
                                    case BossRushStatueUnlock(enumParam748):
                                        id14 = enumParam748;
                                }
                                ii._itemData = dataItem15.byId.get(id14);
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
                        var id15: String;
                        var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iiKind17: tool.InventItemKind = ii.kind;
                        switch (iiKind17) {
                            case Weapon(enumParam749):
                                id15 = enumParam749;
                            case Active(enumParam750):
                                id15 = enumParam750;
                            case Talisman(enumParam751):
                                id15 = enumParam751;
                            case BagItem(enumParam752):
                                id15 = enumParam752;
                            case __D_Passive:
                                id15 = null;
                            case Consumable(enumParam753):
                                id15 = enumParam753;
                            case PreciousLoot(enumParam754):
                                id15 = enumParam754;
                            case Meta(enumParam755):
                                id15 = enumParam755;
                            case Perk(enumParam756):
                                id15 = enumParam756;
                            case Skin(enumParam757):
                                id15 = enumParam757;
                            case Head(enumParam758):
                                id15 = enumParam758;
                            case Aspect(enumParam759):
                                id15 = enumParam759;
                            case BossRushStatueUnlock(enumParam760):
                                id15 = enumParam760;
                        }
                        ii._itemData = dataItem16.byId.get(id15);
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
        var smooth1: Null<Bool> = null;
        var parent1: h2d.Object<Dynamic> = null;
        if (var31 == null) {
            var31 = 0.0;
        }
        if (var30 == null) {
            var30 = 0.0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, this.nameFlask + "liquid" + colorLiquid, 0);
        if (parent1 != null) {
            parent1.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var30, Float);
        pivot2.centerFactorY = cast(var31, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth1 != null) {
            hSprite.smooth = smooth1;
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
        var smooth2: Null<Bool> = null;
        var parent2: h2d.Object<Dynamic> = null;
        if (var43 == null) {
            var43 = 0.0;
        }
        if (var478 == null) {
            var478 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.fx, "fioleGlow" + colorLiquid, 0);
        if (parent2 != null) {
            parent2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var478, Float);
        pivot3.centerFactorY = cast(var43, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (smooth2 != null) {
            hSprite2.smooth = smooth2;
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
            
            
            

            var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.glow.alpha; }, function(_setV: Dynamic): Void { this.glow.alpha = cast(_setV, Float); }, null, 0.5 + Math.random() * 0.5, 300.0);
            var tw3: Tweenie = this.tw;
            
            
            

            _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.liquid.alpha; }, function(_setV: Dynamic): Void { this.liquid.alpha = cast(_setV, Float); }, null, 1.0, 300.0);
            this._level.fx.flaskUnlocked(this, (StringTools.startsWith(colorLiquid, "Red") ? 16711680 : (StringTools.startsWith(colorLiquid, "Green") ? 244227 : (StringTools.startsWith(colorLiquid, "Purple") ? 15218410 : 16777215))));
        }
    }

    public override function initChain(offset: Int = 0): Void {
        var r: Room;
        if (this._level == null) {
            r = null;
        } else {
            var var5: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            r = var5.getRoomAt(cx2, this.cy);
        }
        if (r != null) {
            for (fz in r.getMarkersOfType("CustomDeco")) {
                var fcx: Int;
                fcx = fz.cx + r.x;
                var fcy: Int;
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
        super.initTingle(dir, fromHero);
        if (en.deco.CellFlask.tingleSounds == null) {
            en.deco.CellFlask.tingleSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_bottle1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_bottle2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_bottle3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_bottle4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        }
        if (fromHero) {
            this._level.lAudio.playEventAt(en.deco.CellFlask.tingleSounds[Std.random(en.deco.CellFlask.tingleSounds.length)], (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), null, null, null);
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
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var21;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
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
        super.unserialize(__ctx);
        var var17: Int = __ctx.input.get(__ctx.inPos++);
        if (var17 == 128) {
            var17 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var8: String;
        if (var17 == 0) {
            var8 = null;
        } else {
            var8 = __ctx.input.getString(__ctx.inPos, var17 - 1, null);
            __ctx.inPos += var17 - 1;
        }
        this.nameFlask = var8;
        this.invItem = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var var35: Int = __ctx.input.get(__ctx.inPos++);
        if (var35 == 128) {
            var35 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.zone = var35;
        this.isFree = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.CellFlask.__eclids;
    }
}
