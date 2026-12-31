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
    @:generated public static var __eclids: Array<Int> = [8566, 23585, 56110, 38538];

    public var flask: HSprite;
    public var liquid: HSprite;
    public var glow: HSprite;
    public var item: h2d.Bitmap;
    @:s public var nameFlask: String;
    @:s public var invItem: tool.InventItem;
    @:s public var zone: Int;
    @:s public var isFree: Bool;

    public function new(lvl: pr.Level, posX: Float, posY: Float, idRand: Int, item: tool.InventItem) {
        super(lvl, "maillon", posX, posY);
        this.nameFlask = "fiole" + ["A", "B", "C"][idRand % 3];
        this.permanentAffects = true;
        this.isFree = true;
        this.invItem = item;
    }

    public override function initGfx(): Void {
        var enumParam: String;
        var itemIsLocked: Bool;
        var currentGroup: LibGroup;
        var roll: Float;
        this.sbChain = this._level.sbPendulum_ChainFront;
        super.initGfx();
        if (this.invItem != null && pr.Game.ME.data.cgData != null) {
            var invItemKind: tool.InventItemKind = this.invItem.kind;
            switch (invItemKind) {
                case Weapon(enumParam120):
                    enumParam = enumParam120;
                case Active(enumParam121):
                    enumParam = enumParam121;
                case Talisman(enumParam122):
                    enumParam = enumParam122;
                case BagItem(enumParam123):
                    enumParam = enumParam123;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam124):
                    enumParam = enumParam124;
                case PreciousLoot(enumParam125):
                    enumParam = enumParam125;
                case Meta(enumParam126):
                    enumParam = enumParam126;
                case Perk(enumParam127):
                    enumParam = enumParam127;
                case Skin(enumParam128):
                    enumParam = enumParam128;
                case Head(enumParam129):
                    enumParam = enumParam129;
                case Aspect(enumParam130):
                    enumParam = enumParam130;
                case BossRushStatueUnlock(enumParam131):
                    enumParam = enumParam131;
            }
            itemIsLocked = pr.Game.ME.data.cgData.itemIsLocked(enumParam);
        } else {
            itemIsLocked = false;
        }
        if (itemIsLocked) {
            var slib2: SpriteLib = this._level.slib;
            var str: String = this.nameFlask + "Broken";
            var slib3: SpriteLib = this._level.slib;
            var str2: String = this.nameFlask + "Broken";
            var rnd: (Void -> Float) = null;
            var lo: Float = -0.4999;
            var zero: Int = 0;
            if (str2 == null || zero < 0 || !slib3.groups.exists(str2) || (slib3.groups.get(str2) : LibGroup).frames.length <= zero) {
                throw "Unknown group " + str2;
            }
            if (str2 == null) {
                currentGroup = slib3.currentGroup;
            } else {
                currentGroup = slib3.groups.get(str2);
            }
            var value: Float = currentGroup.frames.length - 1 + 0.4999 - lo;
            roll = (rnd == null ? Math.random() : rnd());
            var n: Null<Int> = libs.MLib.round(lo + value * roll);
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            var rtSpriteSmooth72: Null<Bool> = null;
            var rtSpriteParent72: h2d.Object = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var hSprite: HSprite = new HSprite(slib2, str, n);
            if (rtSpriteParent72 != null) {
                rtSpriteParent72.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(centerFactorX, Float);
            pivot2.centerFactorY = cast(centerFactorY, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (rtSpriteSmooth72 != null) {
                hSprite.smooth = rtSpriteSmooth72;
            }
            this.flask = hSprite;
            this.invItem = null;
        } else {
            var centerFactorX2: Null<Float> = 0.5;
            var centerFactorY2: Null<Float> = 0.5;
            var rtSpriteSmooth95: Null<Bool> = null;
            var rtSpriteParent95: h2d.Object = null;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            var hSprite2: HSprite = new HSprite(this._level.slib, this.nameFlask, 0);
            if (rtSpriteParent95 != null) {
                rtSpriteParent95.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(centerFactorX2, Float);
            pivot3.centerFactorY = cast(centerFactorY2, Float);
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
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;

        var fn: ((Float) -> Void);

        var fn2: ((Float) -> Void);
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
                flag = ii._itemData.tier2 != null;
            } else {
                flag = false;
            }
            if (flag) {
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
                var str: String;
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
            var str2: String;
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
                    flag2 = ii._itemData.tier2 != null;
                } else {
                    flag2 = false;
                }
                if (flag2) {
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
                    var str3: String;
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
                var str4: String;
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
                        flag3 = ii._itemData.tier2 != null;
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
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
                        var str5: String;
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
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var smooth1: Null<Bool> = null;
        var parent1: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, this.nameFlask + "liquid" + colorLiquid, 0);
        if (parent1 != null) {
            parent1.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth1 != null) {
            hSprite.smooth = smooth1;
        }
        this.liquid = hSprite;
        if (flip) {
            var liquid: HSprite = this.liquid;
            liquid.scaleX = -1.0;
        }
        this.cont.addChildAt(this.liquid, en.deco.CellFlask.DP_LIQU);
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        var smooth2: Null<Bool> = null;
        var parent2: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.fx, "fioleGlow" + colorLiquid, 0);
        if (parent2 != null) {
            parent2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (smooth2 != null) {
            hSprite2.smooth = smooth2;
        }
        this.glow = hSprite2;
        this.glow.blendMode = h2d.BlendMode.Add;
        var alpha: Float = 0.5 + Math.random() * 0.5;
        this.glow.alpha = alpha;
        var glow: HSprite = this.glow;
        var rotation: Float = Math.random() * 3.14 * (Std.random(2) * 2 - 1);
        glow.rotation = rotation;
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
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            r = levelMap.getRoomAt(cx2, this.cy);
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
        var nameFlask: String = this.nameFlask;
        offset = switch (nameFlask) {
            case "fioleA": 16;
            case "fioleB": 24;
            case "fioleC": 24;
            default: 16;
        }
        super.initChain(offset);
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
            var item: h2d.Bitmap = this.item;
            var y: Float = Math.sin(Std.int(pr.Game.ME.ftime) / this.dVItem) * this.dItem;
            item.y = y;
            var value: Float = Math.cos(Std.int(pr.Game.ME.ftime) / this.dGlow);
            this.glow.alpha = value * 0.1 + 0.25;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.CellFlask.__eclids;
    }
}
