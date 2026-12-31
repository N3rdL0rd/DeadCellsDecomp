// This file has been completely decompiled.
package en.pet;

import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.Weapon;
import en.Active;

class SpeedRunner extends en.Pet {
    public static var __eclids: Array<Int> = [63942, 48197, 38538];

    @:s public var color: Int = 2415519;
    @:s public var tx: Float;
    @:s public var ty: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, p: Entity, i: tool.InventItem) {
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        super(lvl, x, y, p, i);
        super.disableAllPhysics();
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        if (this._baseInfCache == null) {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind: tool.InventItemKind;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam79):
                        enumParam = enumParam79;
                    case Active(enumParam80):
                        enumParam = enumParam80;
                    case Talisman(enumParam81):
                        enumParam = enumParam81;
                    case BagItem(enumParam82):
                        enumParam = enumParam82;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam83):
                        enumParam = enumParam83;
                    case PreciousLoot(enumParam84):
                        enumParam = enumParam84;
                    case Meta(enumParam85):
                        enumParam = enumParam85;
                    case Perk(enumParam86):
                        enumParam = enumParam86;
                    case Skin(enumParam87):
                        enumParam = enumParam87;
                    case Head(enumParam88):
                        enumParam = enumParam88;
                    case Aspect(enumParam89):
                        enumParam = enumParam89;
                    case BossRushStatueUnlock(enumParam90):
                        enumParam = enumParam90;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsFrict: Null<Float> = itemData.props.frict;
        this.frict = cast(propsFrict, Float);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(689963008, 0.5 * this.cd.baseFps, false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpForeground: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "shard", 0.5, 0.5, dpForeground, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        super.set_easeSpritePos(true);
    }

    public override function init(): Void {
        super.init();
    }

    public override function depop(): Void {
        super.depop();
        var parent = this.parent;
        this._level.fx.frostExplosion(
            (this.cx + this.xr) * 24.0,
            (this.cy + this.yr) * 24.0 - this.hei * 0.5,
            -(parent == null ? this.dir : ((this.cx + this.xr) * 24.0 > (parent.cx + parent.xr) * 24.0 ? -1 : 1)),
            24.0, this.color);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.y -= this.hei * 0.5;
        var spr3: HSprite = this.spr;
        var x: Float = spr3.x + Math.cos(pr.Game.ME.ftime * 0.031) * 2.0;
        spr3.x = x;
        var spr4: HSprite = this.spr;
        var y: Float = spr4.y + Math.sin(pr.Game.ME.ftime * 0.041) * 2.0;
        spr4.y = y;
        var c: Int = (this.cd != null && this.cd.fastCheck.exists(230686720) ? 16728064 : this.color);
        this._level.fx.tailLine(this, c, 0.2, 1.0, 1.0, cast 0, this.hei * 0.5);
        if (this.isBuffingHero() && !this.cd._hasSetF(692060160, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.powerLink((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (cast this.parent : en.Hero).get_headX(), (cast this.parent : en.Hero).get_headY(), 0.0, 6895050, 0.35);
        }
    }

    public function goto(x: Float, y: Float): Void {
        this.tx = x;
        this.ty = y;
    }

    public override function onHeroTeleport(): Void {
        super.onHeroTeleport();
        this.goto((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
    }

    public function onMobDeath(): Void {
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item4: Rows.ItemRow2;
        var item5: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var itemData3: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item7: Rows.ItemRow2;
        var item8: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var itemData4: Rows.ItemRow2;
        this._level.fx.smallIceExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 6895050);
        this._level.fx.powerLink((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (cast this.parent : en.Hero).get_headX(), (cast this.parent : en.Hero).get_headY(), 0.0, 6895050, 0.8);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var buffedInfCache: Rows.ItemRow2;
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            if (this._buffedInfCache != null) {
                buffedInfCache = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    var item3: tool.InventItem;
                    item3 = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind2: tool.InventItemKind;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam196):
                                enumParam = enumParam196;
                            case Active(enumParam197):
                                enumParam = enumParam197;
                            case Talisman(enumParam198):
                                enumParam = enumParam198;
                            case BagItem(enumParam199):
                                enumParam = enumParam199;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam200):
                                enumParam = enumParam200;
                            case PreciousLoot(enumParam201):
                                enumParam = enumParam201;
                            case Meta(enumParam202):
                                enumParam = enumParam202;
                            case Perk(enumParam203):
                                enumParam = enumParam203;
                            case Skin(enumParam204):
                                enumParam = enumParam204;
                            case Head(enumParam205):
                                enumParam = enumParam205;
                            case Aspect(enumParam206):
                                enumParam = enumParam206;
                            case BossRushStatueUnlock(enumParam207):
                                enumParam = enumParam207;
                        }
                        item3._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = (cast item3._itemData);
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                commonProps2 = itemData.commonProps;
                item4 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                if (item4 == null) {
                    if (this._baseInfCache == null) {
                        item5 = this.item;
                        if (item5._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = item5.kind;
                            switch (kind3) {
                                case Weapon(enumParam208):
                                    enumParam = enumParam208;
                                case Active(enumParam209):
                                    enumParam = enumParam209;
                                case Talisman(enumParam210):
                                    enumParam = enumParam210;
                                case BagItem(enumParam211):
                                    enumParam = enumParam211;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam212):
                                    enumParam = enumParam212;
                                case PreciousLoot(enumParam213):
                                    enumParam = enumParam213;
                                case Meta(enumParam214):
                                    enumParam = enumParam214;
                                case Perk(enumParam215):
                                    enumParam = enumParam215;
                                case Skin(enumParam216):
                                    enumParam = enumParam216;
                                case Head(enumParam217):
                                    enumParam = enumParam217;
                                case Aspect(enumParam218):
                                    enumParam = enumParam218;
                                case BossRushStatueUnlock(enumParam219):
                                    enumParam = enumParam219;
                            }
                            item5._itemData = dataItem2.byId.get(enumParam);
                        }
                        itemData2 = (cast item5._itemData);
                        this._baseInfCache = itemData2;
                        buffedInfCache = itemData2;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item6 = this.item;
                        if (item6._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = item6.kind;
                            switch (kind4) {
                                case Weapon(enumParam220):
                                    enumParam = enumParam220;
                                case Active(enumParam221):
                                    enumParam = enumParam221;
                                case Talisman(enumParam222):
                                    enumParam = enumParam222;
                                case BagItem(enumParam223):
                                    enumParam = enumParam223;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam224):
                                    enumParam = enumParam224;
                                case PreciousLoot(enumParam225):
                                    enumParam = enumParam225;
                                case Meta(enumParam226):
                                    enumParam = enumParam226;
                                case Perk(enumParam227):
                                    enumParam = enumParam227;
                                case Skin(enumParam228):
                                    enumParam = enumParam228;
                                case Head(enumParam229):
                                    enumParam = enumParam229;
                                case Aspect(enumParam230):
                                    enumParam = enumParam230;
                                case BossRushStatueUnlock(enumParam231):
                                    enumParam = enumParam231;
                            }
                            item6._itemData = dataItem3.byId.get(enumParam);
                        }
                        itemData3 = (cast item6._itemData);
                        this._baseInfCache = itemData3;
                    } else {
                        itemData3 = this._baseInfCache;
                    }
                    commonProps3 = itemData3.commonProps;
                    item7 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
                    this._buffedInfCache = item7;
                    buffedInfCache = item7;
                }
            }
        } else {
            if (this._baseInfCache == null) {
                item8 = this.item;
                if (item8._itemData == null) {
                    dataItem4 = Data.item;
                    kind5 = item8.kind;
                    switch (kind5) {
                        case Weapon(enumParam232):
                            enumParam = enumParam232;
                        case Active(enumParam233):
                            enumParam = enumParam233;
                        case Talisman(enumParam234):
                            enumParam = enumParam234;
                        case BagItem(enumParam235):
                            enumParam = enumParam235;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam236):
                            enumParam = enumParam236;
                        case PreciousLoot(enumParam237):
                            enumParam = enumParam237;
                        case Meta(enumParam238):
                            enumParam = enumParam238;
                        case Perk(enumParam239):
                            enumParam = enumParam239;
                        case Skin(enumParam240):
                            enumParam = enumParam240;
                        case Head(enumParam241):
                            enumParam = enumParam241;
                        case Aspect(enumParam242):
                            enumParam = enumParam242;
                        case BossRushStatueUnlock(enumParam243):
                            enumParam = enumParam243;
                    }
                    item8._itemData = dataItem4.byId.get(enumParam);
                }
                itemData4 = (cast item8._itemData);
                this._baseInfCache = itemData4;
                buffedInfCache = itemData4;
            } else {
                buffedInfCache = this._baseInfCache;
            }
        }
        cd2._setF(666894336, Const.scaleHeroValueToTier(buffedInfCache.props.duration, (cast this.parent : en.Hero).getRelevantTierFor(this.item)) * cd3.baseFps, false);
    }

    public function isBuffingHero(): Bool {
        return this.cd.fastCheck.exists(666894336);
    }

    public override function fixedUpdate(): Void {
        var parent2: Entity;
        var value: Float;
        var parent3: Entity;
        var value2: Float;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var a: Float;
        var dx2: Float;
        var value3: Float;
        var buffedInfCache: Rows.ItemRow2;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item5: Rows.ItemRow2;
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var itemData3: Rows.ItemRow2;
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var itemData4: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item8: Rows.ItemRow2;
        var item9: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var itemData5: Rows.ItemRow2;
        var dy2: Float;
        var value4: Float;
        var buffedInfCache2: Rows.ItemRow2;
        var item10: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var itemData6: Rows.ItemRow2;
        var commonProps4: Rows.ItemRowCommonProps;
        var item11: Rows.ItemRow2;
        var item12: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var itemData7: Rows.ItemRow2;
        var item13: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var itemData8: Rows.ItemRow2;
        var commonProps5: Rows.ItemRowCommonProps;
        var item14: Rows.ItemRow2;
        var item15: tool.InventItem;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var itemData9: Rows.ItemRow2;
        var flag: Bool;
        var buffedInfCache3: Rows.ItemRow2;
        var item16: tool.InventItem;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var itemData10: Rows.ItemRow2;
        var commonProps6: Rows.ItemRowCommonProps;
        var item17: Rows.ItemRow2;
        var item18: tool.InventItem;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var itemData11: Rows.ItemRow2;
        var item19: tool.InventItem;
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var itemData12: Rows.ItemRow2;
        var commonProps7: Rows.ItemRowCommonProps;
        var item20: Rows.ItemRow2;
        var item21: tool.InventItem;
        var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind14: tool.InventItemKind;
        var itemData13: Rows.ItemRow2;
        var buffedInfCache4: Rows.ItemRow2;
        var item22: tool.InventItem;
        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind15: tool.InventItemKind;
        var itemData14: Rows.ItemRow2;
        var commonProps8: Rows.ItemRowCommonProps;
        var item23: Rows.ItemRow2;
        var item24: tool.InventItem;
        var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind16: tool.InventItemKind;
        var itemData15: Rows.ItemRow2;
        var item25: tool.InventItem;
        var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind17: tool.InventItemKind;
        var itemData16: Rows.ItemRow2;
        var commonProps9: Rows.ItemRowCommonProps;
        var item26: Rows.ItemRow2;
        var item27: tool.InventItem;
        var dataItem17: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind18: tool.InventItemKind;
        var itemData17: Rows.ItemRow2;
        super.fixedUpdate();
        if (!super.aiLocked()) {
            if (!this.cd._hasSetF(694157312, 0.2 * this.cd.baseFps, false)) {
                parent2 = this.parent;
                value = (parent2.cx + parent2.xr) * 24.0 - this.parent.dir * 25;
                parent3 = this.parent;
                value2 = parent3.cy + parent3.yr;
                if (this._baseInfCache == null) {
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam606):
                                enumParam = enumParam606;
                            case Active(enumParam607):
                                enumParam = enumParam607;
                            case Talisman(enumParam608):
                                enumParam = enumParam608;
                            case BagItem(enumParam609):
                                enumParam = enumParam609;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam610):
                                enumParam = enumParam610;
                            case PreciousLoot(enumParam611):
                                enumParam = enumParam611;
                            case Meta(enumParam612):
                                enumParam = enumParam612;
                            case Perk(enumParam613):
                                enumParam = enumParam613;
                            case Skin(enumParam614):
                                enumParam = enumParam614;
                            case Head(enumParam615):
                                enumParam = enumParam615;
                            case Aspect(enumParam616):
                                enumParam = enumParam616;
                            case BossRushStatueUnlock(enumParam617):
                                enumParam = enumParam617;
                        }
                        item3._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = (cast item3._itemData);
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                this.goto(value, value2 * 24.0 - cast(itemData.props.distance, Float) * 24.0);
            }
            var value5: Float = (this.cx + this.xr) * 24.0;
            var value6: Float = (this.cy + this.yr) * 24.0;
            var tx2: Float = this.tx;
            var ty2: Float = this.ty;
            var d: Float = Math.sqrt((value5 - tx2) * (value5 - tx2) + (value6 - ty2) * (value6 - ty2));
            if (d > 5.0) {
                a = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                var rtBody = this;
                dx2 = rtBody.dx;
                value3 = Math.cos(a);
                if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                    if (this._buffedInfCache != null) {
                        buffedInfCache = this._buffedInfCache;
                    } else {
                        if (this._baseInfCache == null) {
                            item4 = this.item;
                            if (item4._itemData == null) {
                                dataItem2 = Data.item;
                                kind3 = item4.kind;
                                switch (kind3) {
                                    case Weapon(enumParam618):
                                        enumParam = enumParam618;
                                    case Active(enumParam619):
                                        enumParam = enumParam619;
                                    case Talisman(enumParam620):
                                        enumParam = enumParam620;
                                    case BagItem(enumParam621):
                                        enumParam = enumParam621;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam622):
                                        enumParam = enumParam622;
                                    case PreciousLoot(enumParam623):
                                        enumParam = enumParam623;
                                    case Meta(enumParam624):
                                        enumParam = enumParam624;
                                    case Perk(enumParam625):
                                        enumParam = enumParam625;
                                    case Skin(enumParam626):
                                        enumParam = enumParam626;
                                    case Head(enumParam627):
                                        enumParam = enumParam627;
                                    case Aspect(enumParam628):
                                        enumParam = enumParam628;
                                    case BossRushStatueUnlock(enumParam629):
                                        enumParam = enumParam629;
                                }
                                item4._itemData = dataItem2.byId.get(enumParam);
                            }
                            itemData2 = (cast item4._itemData);
                            this._baseInfCache = itemData2;
                        } else {
                            itemData2 = this._baseInfCache;
                        }
                        commonProps2 = itemData2.commonProps;
                        item5 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                        if (item5 == null) {
                            if (this._baseInfCache == null) {
                                item6 = this.item;
                                if (item6._itemData == null) {
                                    dataItem3 = Data.item;
                                    kind4 = item6.kind;
                                    switch (kind4) {
                                        case Weapon(enumParam630):
                                            enumParam = enumParam630;
                                        case Active(enumParam631):
                                            enumParam = enumParam631;
                                        case Talisman(enumParam632):
                                            enumParam = enumParam632;
                                        case BagItem(enumParam633):
                                            enumParam = enumParam633;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam634):
                                            enumParam = enumParam634;
                                        case PreciousLoot(enumParam635):
                                            enumParam = enumParam635;
                                        case Meta(enumParam636):
                                            enumParam = enumParam636;
                                        case Perk(enumParam637):
                                            enumParam = enumParam637;
                                        case Skin(enumParam638):
                                            enumParam = enumParam638;
                                        case Head(enumParam639):
                                            enumParam = enumParam639;
                                        case Aspect(enumParam640):
                                            enumParam = enumParam640;
                                        case BossRushStatueUnlock(enumParam641):
                                            enumParam = enumParam641;
                                    }
                                    item6._itemData = dataItem3.byId.get(enumParam);
                                }
                                itemData3 = (cast item6._itemData);
                                this._baseInfCache = itemData3;
                                buffedInfCache = itemData3;
                            } else {
                                buffedInfCache = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                item7 = this.item;
                                if (item7._itemData == null) {
                                    dataItem4 = Data.item;
                                    kind5 = item7.kind;
                                    switch (kind5) {
                                        case Weapon(enumParam642):
                                            enumParam = enumParam642;
                                        case Active(enumParam643):
                                            enumParam = enumParam643;
                                        case Talisman(enumParam644):
                                            enumParam = enumParam644;
                                        case BagItem(enumParam645):
                                            enumParam = enumParam645;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam646):
                                            enumParam = enumParam646;
                                        case PreciousLoot(enumParam647):
                                            enumParam = enumParam647;
                                        case Meta(enumParam648):
                                            enumParam = enumParam648;
                                        case Perk(enumParam649):
                                            enumParam = enumParam649;
                                        case Skin(enumParam650):
                                            enumParam = enumParam650;
                                        case Head(enumParam651):
                                            enumParam = enumParam651;
                                        case Aspect(enumParam652):
                                            enumParam = enumParam652;
                                        case BossRushStatueUnlock(enumParam653):
                                            enumParam = enumParam653;
                                    }
                                    item7._itemData = dataItem4.byId.get(enumParam);
                                }
                                itemData4 = (cast item7._itemData);
                                this._baseInfCache = itemData4;
                            } else {
                                itemData4 = this._baseInfCache;
                            }
                            commonProps3 = itemData4.commonProps;
                            item8 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
                            this._buffedInfCache = item8;
                            buffedInfCache = item8;
                        }
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item9 = this.item;
                        if (item9._itemData == null) {
                            dataItem5 = Data.item;
                            kind6 = item9.kind;
                            switch (kind6) {
                                case Weapon(enumParam654):
                                    enumParam = enumParam654;
                                case Active(enumParam655):
                                    enumParam = enumParam655;
                                case Talisman(enumParam656):
                                    enumParam = enumParam656;
                                case BagItem(enumParam657):
                                    enumParam = enumParam657;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam658):
                                    enumParam = enumParam658;
                                case PreciousLoot(enumParam659):
                                    enumParam = enumParam659;
                                case Meta(enumParam660):
                                    enumParam = enumParam660;
                                case Perk(enumParam661):
                                    enumParam = enumParam661;
                                case Skin(enumParam662):
                                    enumParam = enumParam662;
                                case Head(enumParam663):
                                    enumParam = enumParam663;
                                case Aspect(enumParam664):
                                    enumParam = enumParam664;
                                case BossRushStatueUnlock(enumParam665):
                                    enumParam = enumParam665;
                            }
                            item9._itemData = dataItem5.byId.get(enumParam);
                        }
                        itemData5 = (cast item9._itemData);
                        this._baseInfCache = itemData5;
                        buffedInfCache = itemData5;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                }
                rtBody.dx = dx2 + value3 * cast(buffedInfCache.props.speed, Float);
                dy2 = rtBody.dy;
                value4 = Math.sin(a);
                if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                    if (this._buffedInfCache != null) {
                        buffedInfCache2 = this._buffedInfCache;
                    } else {
                        if (this._baseInfCache == null) {
                            item10 = this.item;
                            if (item10._itemData == null) {
                                dataItem6 = Data.item;
                                kind7 = item10.kind;
                                switch (kind7) {
                                    case Weapon(enumParam666):
                                        enumParam = enumParam666;
                                    case Active(enumParam667):
                                        enumParam = enumParam667;
                                    case Talisman(enumParam668):
                                        enumParam = enumParam668;
                                    case BagItem(enumParam669):
                                        enumParam = enumParam669;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam670):
                                        enumParam = enumParam670;
                                    case PreciousLoot(enumParam671):
                                        enumParam = enumParam671;
                                    case Meta(enumParam672):
                                        enumParam = enumParam672;
                                    case Perk(enumParam673):
                                        enumParam = enumParam673;
                                    case Skin(enumParam674):
                                        enumParam = enumParam674;
                                    case Head(enumParam675):
                                        enumParam = enumParam675;
                                    case Aspect(enumParam676):
                                        enumParam = enumParam676;
                                    case BossRushStatueUnlock(enumParam677):
                                        enumParam = enumParam677;
                                }
                                item10._itemData = dataItem6.byId.get(enumParam);
                            }
                            itemData6 = (cast item10._itemData);
                            this._baseInfCache = itemData6;
                        } else {
                            itemData6 = this._baseInfCache;
                        }
                        commonProps4 = itemData6.commonProps;
                        item11 = (cast ((cast commonProps4 : Data.Item_commonProps).item));
                        if (item11 == null) {
                            if (this._baseInfCache == null) {
                                item12 = this.item;
                                if (item12._itemData == null) {
                                    dataItem7 = Data.item;
                                    kind8 = item12.kind;
                                    switch (kind8) {
                                        case Weapon(enumParam678):
                                            enumParam = enumParam678;
                                        case Active(enumParam679):
                                            enumParam = enumParam679;
                                        case Talisman(enumParam680):
                                            enumParam = enumParam680;
                                        case BagItem(enumParam681):
                                            enumParam = enumParam681;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam682):
                                            enumParam = enumParam682;
                                        case PreciousLoot(enumParam683):
                                            enumParam = enumParam683;
                                        case Meta(enumParam684):
                                            enumParam = enumParam684;
                                        case Perk(enumParam685):
                                            enumParam = enumParam685;
                                        case Skin(enumParam686):
                                            enumParam = enumParam686;
                                        case Head(enumParam687):
                                            enumParam = enumParam687;
                                        case Aspect(enumParam688):
                                            enumParam = enumParam688;
                                        case BossRushStatueUnlock(enumParam689):
                                            enumParam = enumParam689;
                                    }
                                    item12._itemData = dataItem7.byId.get(enumParam);
                                }
                                itemData7 = (cast item12._itemData);
                                this._baseInfCache = itemData7;
                                buffedInfCache2 = itemData7;
                            } else {
                                buffedInfCache2 = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                item13 = this.item;
                                if (item13._itemData == null) {
                                    dataItem8 = Data.item;
                                    kind9 = item13.kind;
                                    switch (kind9) {
                                        case Weapon(enumParam690):
                                            enumParam = enumParam690;
                                        case Active(enumParam691):
                                            enumParam = enumParam691;
                                        case Talisman(enumParam692):
                                            enumParam = enumParam692;
                                        case BagItem(enumParam693):
                                            enumParam = enumParam693;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam694):
                                            enumParam = enumParam694;
                                        case PreciousLoot(enumParam695):
                                            enumParam = enumParam695;
                                        case Meta(enumParam696):
                                            enumParam = enumParam696;
                                        case Perk(enumParam697):
                                            enumParam = enumParam697;
                                        case Skin(enumParam698):
                                            enumParam = enumParam698;
                                        case Head(enumParam699):
                                            enumParam = enumParam699;
                                        case Aspect(enumParam700):
                                            enumParam = enumParam700;
                                        case BossRushStatueUnlock(enumParam701):
                                            enumParam = enumParam701;
                                    }
                                    item13._itemData = dataItem8.byId.get(enumParam);
                                }
                                itemData8 = (cast item13._itemData);
                                this._baseInfCache = itemData8;
                            } else {
                                itemData8 = this._baseInfCache;
                            }
                            commonProps5 = itemData8.commonProps;
                            item14 = (cast ((cast commonProps5 : Data.Item_commonProps).item));
                            this._buffedInfCache = item14;
                            buffedInfCache2 = item14;
                        }
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item15 = this.item;
                        if (item15._itemData == null) {
                            dataItem9 = Data.item;
                            kind10 = item15.kind;
                            switch (kind10) {
                                case Weapon(enumParam702):
                                    enumParam = enumParam702;
                                case Active(enumParam703):
                                    enumParam = enumParam703;
                                case Talisman(enumParam704):
                                    enumParam = enumParam704;
                                case BagItem(enumParam705):
                                    enumParam = enumParam705;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam706):
                                    enumParam = enumParam706;
                                case PreciousLoot(enumParam707):
                                    enumParam = enumParam707;
                                case Meta(enumParam708):
                                    enumParam = enumParam708;
                                case Perk(enumParam709):
                                    enumParam = enumParam709;
                                case Skin(enumParam710):
                                    enumParam = enumParam710;
                                case Head(enumParam711):
                                    enumParam = enumParam711;
                                case Aspect(enumParam712):
                                    enumParam = enumParam712;
                                case BossRushStatueUnlock(enumParam713):
                                    enumParam = enumParam713;
                            }
                            item15._itemData = dataItem9.byId.get(enumParam);
                        }
                        itemData9 = (cast item15._itemData);
                        this._baseInfCache = itemData9;
                        buffedInfCache2 = itemData9;
                    } else {
                        buffedInfCache2 = this._baseInfCache;
                    }
                }
                rtBody.dy = dy2 + value4 * cast(buffedInfCache2.props.speed, Float);
            }
            if (d <= 30.0) {
                this.dx *= 0.92;
                this.dy *= 0.92;
            }
        }
        if (this.isBuffingHero() && (cast this.parent : en.Hero) != null) {
            var parent4: en.Hero = (cast this.parent : en.Hero);
            flag = parent4.life > 0 && !parent4.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            var parent5: en.Hero = (cast this.parent : en.Hero);
            if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                if (this._buffedInfCache != null) {
                    buffedInfCache3 = this._buffedInfCache;
                } else {
                    if (this._baseInfCache == null) {
                        item16 = this.item;
                        if (item16._itemData == null) {
                            dataItem10 = Data.item;
                            kind11 = item16.kind;
                            switch (kind11) {
                                case Weapon(enumParam714):
                                    enumParam = enumParam714;
                                case Active(enumParam715):
                                    enumParam = enumParam715;
                                case Talisman(enumParam716):
                                    enumParam = enumParam716;
                                case BagItem(enumParam717):
                                    enumParam = enumParam717;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam718):
                                    enumParam = enumParam718;
                                case PreciousLoot(enumParam719):
                                    enumParam = enumParam719;
                                case Meta(enumParam720):
                                    enumParam = enumParam720;
                                case Perk(enumParam721):
                                    enumParam = enumParam721;
                                case Skin(enumParam722):
                                    enumParam = enumParam722;
                                case Head(enumParam723):
                                    enumParam = enumParam723;
                                case Aspect(enumParam724):
                                    enumParam = enumParam724;
                                case BossRushStatueUnlock(enumParam725):
                                    enumParam = enumParam725;
                            }
                            item16._itemData = dataItem10.byId.get(enumParam);
                        }
                        itemData10 = (cast item16._itemData);
                        this._baseInfCache = itemData10;
                    } else {
                        itemData10 = this._baseInfCache;
                    }
                    commonProps6 = itemData10.commonProps;
                    item17 = (cast ((cast commonProps6 : Data.Item_commonProps).item));
                    if (item17 == null) {
                        if (this._baseInfCache == null) {
                            item18 = this.item;
                            if (item18._itemData == null) {
                                dataItem11 = Data.item;
                                kind12 = item18.kind;
                                switch (kind12) {
                                    case Weapon(enumParam726):
                                        enumParam = enumParam726;
                                    case Active(enumParam727):
                                        enumParam = enumParam727;
                                    case Talisman(enumParam728):
                                        enumParam = enumParam728;
                                    case BagItem(enumParam729):
                                        enumParam = enumParam729;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam730):
                                        enumParam = enumParam730;
                                    case PreciousLoot(enumParam731):
                                        enumParam = enumParam731;
                                    case Meta(enumParam732):
                                        enumParam = enumParam732;
                                    case Perk(enumParam733):
                                        enumParam = enumParam733;
                                    case Skin(enumParam734):
                                        enumParam = enumParam734;
                                    case Head(enumParam735):
                                        enumParam = enumParam735;
                                    case Aspect(enumParam736):
                                        enumParam = enumParam736;
                                    case BossRushStatueUnlock(enumParam737):
                                        enumParam = enumParam737;
                                }
                                item18._itemData = dataItem11.byId.get(enumParam);
                            }
                            itemData11 = (cast item18._itemData);
                            this._baseInfCache = itemData11;
                            buffedInfCache3 = itemData11;
                        } else {
                            buffedInfCache3 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item19 = this.item;
                            if (item19._itemData == null) {
                                dataItem12 = Data.item;
                                kind13 = item19.kind;
                                switch (kind13) {
                                    case Weapon(enumParam738):
                                        enumParam = enumParam738;
                                    case Active(enumParam739):
                                        enumParam = enumParam739;
                                    case Talisman(enumParam740):
                                        enumParam = enumParam740;
                                    case BagItem(enumParam741):
                                        enumParam = enumParam741;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam742):
                                        enumParam = enumParam742;
                                    case PreciousLoot(enumParam743):
                                        enumParam = enumParam743;
                                    case Meta(enumParam744):
                                        enumParam = enumParam744;
                                    case Perk(enumParam745):
                                        enumParam = enumParam745;
                                    case Skin(enumParam746):
                                        enumParam = enumParam746;
                                    case Head(enumParam747):
                                        enumParam = enumParam747;
                                    case Aspect(enumParam748):
                                        enumParam = enumParam748;
                                    case BossRushStatueUnlock(enumParam749):
                                        enumParam = enumParam749;
                                }
                                item19._itemData = dataItem12.byId.get(enumParam);
                            }
                            itemData12 = (cast item19._itemData);
                            this._baseInfCache = itemData12;
                        } else {
                            itemData12 = this._baseInfCache;
                        }
                        commonProps7 = itemData12.commonProps;
                        item20 = (cast ((cast commonProps7 : Data.Item_commonProps).item));
                        this._buffedInfCache = item20;
                        buffedInfCache3 = item20;
                    }
                }
            } else {
                if (this._baseInfCache == null) {
                    item21 = this.item;
                    if (item21._itemData == null) {
                        dataItem13 = Data.item;
                        kind14 = item21.kind;
                        switch (kind14) {
                            case Weapon(enumParam750):
                                enumParam = enumParam750;
                            case Active(enumParam751):
                                enumParam = enumParam751;
                            case Talisman(enumParam752):
                                enumParam = enumParam752;
                            case BagItem(enumParam753):
                                enumParam = enumParam753;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam754):
                                enumParam = enumParam754;
                            case PreciousLoot(enumParam755):
                                enumParam = enumParam755;
                            case Meta(enumParam756):
                                enumParam = enumParam756;
                            case Perk(enumParam757):
                                enumParam = enumParam757;
                            case Skin(enumParam758):
                                enumParam = enumParam758;
                            case Head(enumParam759):
                                enumParam = enumParam759;
                            case Aspect(enumParam760):
                                enumParam = enumParam760;
                            case BossRushStatueUnlock(enumParam761):
                                enumParam = enumParam761;
                        }
                        item21._itemData = dataItem13.byId.get(enumParam);
                    }
                    itemData13 = (cast item21._itemData);
                    this._baseInfCache = itemData13;
                    buffedInfCache3 = itemData13;
                } else {
                    buffedInfCache3 = this._baseInfCache;
                }
            }
            var propsPrct: Float = cast(buffedInfCache3.props.prct2, Float);
            if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                if (this._buffedInfCache != null) {
                    buffedInfCache4 = this._buffedInfCache;
                } else {
                    if (this._baseInfCache == null) {
                        item22 = this.item;
                        if (item22._itemData == null) {
                            dataItem14 = Data.item;
                            kind15 = item22.kind;
                            switch (kind15) {
                                case Weapon(enumParam762):
                                    enumParam = enumParam762;
                                case Active(enumParam763):
                                    enumParam = enumParam763;
                                case Talisman(enumParam764):
                                    enumParam = enumParam764;
                                case BagItem(enumParam765):
                                    enumParam = enumParam765;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam766):
                                    enumParam = enumParam766;
                                case PreciousLoot(enumParam767):
                                    enumParam = enumParam767;
                                case Meta(enumParam768):
                                    enumParam = enumParam768;
                                case Perk(enumParam769):
                                    enumParam = enumParam769;
                                case Skin(enumParam770):
                                    enumParam = enumParam770;
                                case Head(enumParam771):
                                    enumParam = enumParam771;
                                case Aspect(enumParam772):
                                    enumParam = enumParam772;
                                case BossRushStatueUnlock(enumParam773):
                                    enumParam = enumParam773;
                            }
                            item22._itemData = dataItem14.byId.get(enumParam);
                        }
                        itemData14 = (cast item22._itemData);
                        this._baseInfCache = itemData14;
                    } else {
                        itemData14 = this._baseInfCache;
                    }
                    commonProps8 = itemData14.commonProps;
                    item23 = (cast ((cast commonProps8 : Data.Item_commonProps).item));
                    if (item23 == null) {
                        if (this._baseInfCache == null) {
                            item24 = this.item;
                            if (item24._itemData == null) {
                                dataItem15 = Data.item;
                                kind16 = item24.kind;
                                switch (kind16) {
                                    case Weapon(enumParam774):
                                        enumParam = enumParam774;
                                    case Active(enumParam775):
                                        enumParam = enumParam775;
                                    case Talisman(enumParam776):
                                        enumParam = enumParam776;
                                    case BagItem(enumParam777):
                                        enumParam = enumParam777;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam778):
                                        enumParam = enumParam778;
                                    case PreciousLoot(enumParam779):
                                        enumParam = enumParam779;
                                    case Meta(enumParam780):
                                        enumParam = enumParam780;
                                    case Perk(enumParam781):
                                        enumParam = enumParam781;
                                    case Skin(enumParam782):
                                        enumParam = enumParam782;
                                    case Head(enumParam783):
                                        enumParam = enumParam783;
                                    case Aspect(enumParam784):
                                        enumParam = enumParam784;
                                    case BossRushStatueUnlock(enumParam785):
                                        enumParam = enumParam785;
                                }
                                item24._itemData = dataItem15.byId.get(enumParam);
                            }
                            itemData15 = (cast item24._itemData);
                            this._baseInfCache = itemData15;
                            buffedInfCache4 = itemData15;
                        } else {
                            buffedInfCache4 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item25 = this.item;
                            if (item25._itemData == null) {
                                dataItem16 = Data.item;
                                kind17 = item25.kind;
                                switch (kind17) {
                                    case Weapon(enumParam786):
                                        enumParam = enumParam786;
                                    case Active(enumParam787):
                                        enumParam = enumParam787;
                                    case Talisman(enumParam788):
                                        enumParam = enumParam788;
                                    case BagItem(enumParam789):
                                        enumParam = enumParam789;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam790):
                                        enumParam = enumParam790;
                                    case PreciousLoot(enumParam791):
                                        enumParam = enumParam791;
                                    case Meta(enumParam792):
                                        enumParam = enumParam792;
                                    case Perk(enumParam793):
                                        enumParam = enumParam793;
                                    case Skin(enumParam794):
                                        enumParam = enumParam794;
                                    case Head(enumParam795):
                                        enumParam = enumParam795;
                                    case Aspect(enumParam796):
                                        enumParam = enumParam796;
                                    case BossRushStatueUnlock(enumParam797):
                                        enumParam = enumParam797;
                                }
                                item25._itemData = dataItem16.byId.get(enumParam);
                            }
                            itemData16 = (cast item25._itemData);
                            this._baseInfCache = itemData16;
                        } else {
                            itemData16 = this._baseInfCache;
                        }
                        commonProps9 = itemData16.commonProps;
                        item26 = (cast ((cast commonProps9 : Data.Item_commonProps).item));
                        this._buffedInfCache = item26;
                        buffedInfCache4 = item26;
                    }
                }
            } else {
                if (this._baseInfCache == null) {
                    item27 = this.item;
                    if (item27._itemData == null) {
                        dataItem17 = Data.item;
                        kind18 = item27.kind;
                        switch (kind18) {
                            case Weapon(enumParam798):
                                enumParam = enumParam798;
                            case Active(enumParam799):
                                enumParam = enumParam799;
                            case Talisman(enumParam800):
                                enumParam = enumParam800;
                            case BagItem(enumParam801):
                                enumParam = enumParam801;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam802):
                                enumParam = enumParam802;
                            case PreciousLoot(enumParam803):
                                enumParam = enumParam803;
                            case Meta(enumParam804):
                                enumParam = enumParam804;
                            case Perk(enumParam805):
                                enumParam = enumParam805;
                            case Skin(enumParam806):
                                enumParam = enumParam806;
                            case Head(enumParam807):
                                enumParam = enumParam807;
                            case Aspect(enumParam808):
                                enumParam = enumParam808;
                            case BossRushStatueUnlock(enumParam809):
                                enumParam = enumParam809;
                        }
                        item27._itemData = dataItem17.byId.get(enumParam);
                    }
                    itemData17 = (cast item27._itemData);
                    this._baseInfCache = itemData17;
                    buffedInfCache4 = itemData17;
                } else {
                    buffedInfCache4 = this._baseInfCache;
                }
            }
            var scaleHeroValueToTier: Float = Const.scaleHeroValueToTier(buffedInfCache4.props.prct, (cast this.parent : en.Hero).getRelevantTierFor(this.item));
            parent5.setAffectS(116, propsPrct < scaleHeroValueToTier ? propsPrct : scaleHeroValueToTier, 0.1, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.SpeedRunner.__eclids;
    }
}
