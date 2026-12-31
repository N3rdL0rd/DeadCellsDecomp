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
        var var17: String;
        var var20: Rows.ItemRow2;
        super(lvl, x, y, p, i);
        super.disableAllPhysics();
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam79):
                        var17 = enumParam79;
                    case Active(enumParam80):
                        var17 = enumParam80;
                    case Talisman(enumParam81):
                        var17 = enumParam81;
                    case BagItem(enumParam82):
                        var17 = enumParam82;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(enumParam83):
                        var17 = enumParam83;
                    case PreciousLoot(enumParam84):
                        var17 = enumParam84;
                    case Meta(enumParam85):
                        var17 = enumParam85;
                    case Perk(enumParam86):
                        var17 = enumParam86;
                    case Skin(enumParam87):
                        var17 = enumParam87;
                    case Head(enumParam88):
                        var17 = enumParam88;
                    case Aspect(enumParam89):
                        var17 = enumParam89;
                    case BossRushStatueUnlock(enumParam90):
                        var17 = enumParam90;
                }
                item3._itemData = dataItem.byId.get(var17);
            }
            var20 = (cast item3._itemData);
            this._baseInfCache = var20;
        } else {
            var20 = this._baseInfCache;
        }
        var propsFrict: Null<Float> = var20.props.frict;
        this.frict = cast(propsFrict, Float);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(689963008, 0.5 * this.cd.baseFps, false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "shard", 0.5, 0.5, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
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
        var var41: Float = spr3.x + Math.cos(pr.Game.ME.ftime * 0.031) * 2.0;
        spr3.x = var41;
        var spr4: HSprite = this.spr;
        var var51: Float = spr4.y + Math.sin(pr.Game.ME.ftime * 0.041) * 2.0;
        spr4.y = var51;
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
        var var26: String;
        var var29: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item4: Rows.ItemRow2;
        var item5: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var114: Rows.ItemRow2;
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var31: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item7: Rows.ItemRow2;
        var item8: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var164: Rows.ItemRow2;
        this._level.fx.smallIceExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 6895050);
        this._level.fx.powerLink((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (cast this.parent : en.Hero).get_headX(), (cast this.parent : en.Hero).get_headY(), 0.0, 6895050, 0.8);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var var73: Rows.ItemRow2;
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            if (this._buffedInfCache != null) {
                var73 = this._buffedInfCache;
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
                                var26 = enumParam196;
                            case Active(enumParam197):
                                var26 = enumParam197;
                            case Talisman(enumParam198):
                                var26 = enumParam198;
                            case BagItem(enumParam199):
                                var26 = enumParam199;
                            case __D_Passive:
                                var26 = null;
                            case Consumable(enumParam200):
                                var26 = enumParam200;
                            case PreciousLoot(enumParam201):
                                var26 = enumParam201;
                            case Meta(enumParam202):
                                var26 = enumParam202;
                            case Perk(enumParam203):
                                var26 = enumParam203;
                            case Skin(enumParam204):
                                var26 = enumParam204;
                            case Head(enumParam205):
                                var26 = enumParam205;
                            case Aspect(enumParam206):
                                var26 = enumParam206;
                            case BossRushStatueUnlock(enumParam207):
                                var26 = enumParam207;
                        }
                        item3._itemData = dataItem.byId.get(var26);
                    }
                    var29 = (cast item3._itemData);
                    this._baseInfCache = var29;
                } else {
                    var29 = this._baseInfCache;
                }
                commonProps2 = var29.commonProps;
                item4 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                if (item4 == null) {
                    if (this._baseInfCache == null) {
                        item5 = this.item;
                        if (item5._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = item5.kind;
                            switch (kind3) {
                                case Weapon(enumParam208):
                                    var26 = enumParam208;
                                case Active(enumParam209):
                                    var26 = enumParam209;
                                case Talisman(enumParam210):
                                    var26 = enumParam210;
                                case BagItem(enumParam211):
                                    var26 = enumParam211;
                                case __D_Passive:
                                    var26 = null;
                                case Consumable(enumParam212):
                                    var26 = enumParam212;
                                case PreciousLoot(enumParam213):
                                    var26 = enumParam213;
                                case Meta(enumParam214):
                                    var26 = enumParam214;
                                case Perk(enumParam215):
                                    var26 = enumParam215;
                                case Skin(enumParam216):
                                    var26 = enumParam216;
                                case Head(enumParam217):
                                    var26 = enumParam217;
                                case Aspect(enumParam218):
                                    var26 = enumParam218;
                                case BossRushStatueUnlock(enumParam219):
                                    var26 = enumParam219;
                            }
                            item5._itemData = dataItem2.byId.get(var26);
                        }
                        var114 = (cast item5._itemData);
                        this._baseInfCache = var114;
                        var73 = var114;
                    } else {
                        var73 = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item6 = this.item;
                        if (item6._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = item6.kind;
                            switch (kind4) {
                                case Weapon(enumParam220):
                                    var26 = enumParam220;
                                case Active(enumParam221):
                                    var26 = enumParam221;
                                case Talisman(enumParam222):
                                    var26 = enumParam222;
                                case BagItem(enumParam223):
                                    var26 = enumParam223;
                                case __D_Passive:
                                    var26 = null;
                                case Consumable(enumParam224):
                                    var26 = enumParam224;
                                case PreciousLoot(enumParam225):
                                    var26 = enumParam225;
                                case Meta(enumParam226):
                                    var26 = enumParam226;
                                case Perk(enumParam227):
                                    var26 = enumParam227;
                                case Skin(enumParam228):
                                    var26 = enumParam228;
                                case Head(enumParam229):
                                    var26 = enumParam229;
                                case Aspect(enumParam230):
                                    var26 = enumParam230;
                                case BossRushStatueUnlock(enumParam231):
                                    var26 = enumParam231;
                            }
                            item6._itemData = dataItem3.byId.get(var26);
                        }
                        var31 = (cast item6._itemData);
                        this._baseInfCache = var31;
                    } else {
                        var31 = this._baseInfCache;
                    }
                    commonProps3 = var31.commonProps;
                    item7 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
                    this._buffedInfCache = item7;
                    var73 = item7;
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
                            var26 = enumParam232;
                        case Active(enumParam233):
                            var26 = enumParam233;
                        case Talisman(enumParam234):
                            var26 = enumParam234;
                        case BagItem(enumParam235):
                            var26 = enumParam235;
                        case __D_Passive:
                            var26 = null;
                        case Consumable(enumParam236):
                            var26 = enumParam236;
                        case PreciousLoot(enumParam237):
                            var26 = enumParam237;
                        case Meta(enumParam238):
                            var26 = enumParam238;
                        case Perk(enumParam239):
                            var26 = enumParam239;
                        case Skin(enumParam240):
                            var26 = enumParam240;
                        case Head(enumParam241):
                            var26 = enumParam241;
                        case Aspect(enumParam242):
                            var26 = enumParam242;
                        case BossRushStatueUnlock(enumParam243):
                            var26 = enumParam243;
                    }
                    item8._itemData = dataItem4.byId.get(var26);
                }
                var164 = (cast item8._itemData);
                this._baseInfCache = var164;
                var73 = var164;
            } else {
                var73 = this._baseInfCache;
            }
        }
        cd2._setF(666894336, Const.scaleHeroValueToTier(var73.props.duration, (cast this.parent : en.Hero).getRelevantTierFor(this.item)) * cd3.baseFps, false);
    }

    public function isBuffingHero(): Bool {
        return this.cd.fastCheck.exists(666894336);
    }

    public override function fixedUpdate(): Void {
        var parent2: Entity;
        var var74: Float;
        var parent3: Entity;
        var var78: Float;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var25: String;
        var var27: Rows.ItemRow2;
        var a: Float;
        var dx2: Float;
        var var130: Float;
        var var138: Rows.ItemRow2;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var36: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item5: Rows.ItemRow2;
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var186: Rows.ItemRow2;
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var38: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item8: Rows.ItemRow2;
        var item9: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var236: Rows.ItemRow2;
        var dy2: Float;
        var var242: Float;
        var var250: Rows.ItemRow2;
        var item10: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var274: Rows.ItemRow2;
        var commonProps4: Rows.ItemRowCommonProps;
        var item11: Rows.ItemRow2;
        var item12: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var300: Rows.ItemRow2;
        var item13: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var41: Rows.ItemRow2;
        var commonProps5: Rows.ItemRowCommonProps;
        var item14: Rows.ItemRow2;
        var item15: tool.InventItem;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var var350: Rows.ItemRow2;
        var var369: Bool;
        var var379: Rows.ItemRow2;
        var item16: tool.InventItem;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var var403: Rows.ItemRow2;
        var commonProps6: Rows.ItemRowCommonProps;
        var item17: Rows.ItemRow2;
        var item18: tool.InventItem;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var var429: Rows.ItemRow2;
        var item19: tool.InventItem;
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var var454: Rows.ItemRow2;
        var commonProps7: Rows.ItemRowCommonProps;
        var item20: Rows.ItemRow2;
        var item21: tool.InventItem;
        var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind14: tool.InventItemKind;
        var var480: Rows.ItemRow2;
        var var492: Rows.ItemRow2;
        var item22: tool.InventItem;
        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind15: tool.InventItemKind;
        var var516: Rows.ItemRow2;
        var commonProps8: Rows.ItemRowCommonProps;
        var item23: Rows.ItemRow2;
        var item24: tool.InventItem;
        var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind16: tool.InventItemKind;
        var var542: Rows.ItemRow2;
        var item25: tool.InventItem;
        var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind17: tool.InventItemKind;
        var var567: Rows.ItemRow2;
        var commonProps9: Rows.ItemRowCommonProps;
        var item26: Rows.ItemRow2;
        var item27: tool.InventItem;
        var dataItem17: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind18: tool.InventItemKind;
        var var593: Rows.ItemRow2;
        super.fixedUpdate();
        if (!super.aiLocked()) {
            if (!this.cd._hasSetF(694157312, 0.2 * this.cd.baseFps, false)) {
                parent2 = this.parent;
                var74 = (parent2.cx + parent2.xr) * 24.0 - this.parent.dir * 25;
                parent3 = this.parent;
                var78 = parent3.cy + parent3.yr;
                if (this._baseInfCache == null) {
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam606):
                                var25 = enumParam606;
                            case Active(enumParam607):
                                var25 = enumParam607;
                            case Talisman(enumParam608):
                                var25 = enumParam608;
                            case BagItem(enumParam609):
                                var25 = enumParam609;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam610):
                                var25 = enumParam610;
                            case PreciousLoot(enumParam611):
                                var25 = enumParam611;
                            case Meta(enumParam612):
                                var25 = enumParam612;
                            case Perk(enumParam613):
                                var25 = enumParam613;
                            case Skin(enumParam614):
                                var25 = enumParam614;
                            case Head(enumParam615):
                                var25 = enumParam615;
                            case Aspect(enumParam616):
                                var25 = enumParam616;
                            case BossRushStatueUnlock(enumParam617):
                                var25 = enumParam617;
                        }
                        item3._itemData = dataItem.byId.get(var25);
                    }
                    var27 = (cast item3._itemData);
                    this._baseInfCache = var27;
                } else {
                    var27 = this._baseInfCache;
                }
                this.goto(var74, var78 * 24.0 - cast(var27.props.distance, Float) * 24.0);
            }
            var var102: Float = (this.cx + this.xr) * 24.0;
            var var106: Float = (this.cy + this.yr) * 24.0;
            var tx2: Float = this.tx;
            var ty2: Float = this.ty;
            var d: Float = Math.sqrt((var102 - tx2) * (var102 - tx2) + (var106 - ty2) * (var106 - ty2));
            if (d > 5.0) {
                a = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                var rtBody = this;
                dx2 = rtBody.dx;
                var130 = Math.cos(a);
                if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                    if (this._buffedInfCache != null) {
                        var138 = this._buffedInfCache;
                    } else {
                        if (this._baseInfCache == null) {
                            item4 = this.item;
                            if (item4._itemData == null) {
                                dataItem2 = Data.item;
                                kind3 = item4.kind;
                                switch (kind3) {
                                    case Weapon(enumParam618):
                                        var25 = enumParam618;
                                    case Active(enumParam619):
                                        var25 = enumParam619;
                                    case Talisman(enumParam620):
                                        var25 = enumParam620;
                                    case BagItem(enumParam621):
                                        var25 = enumParam621;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam622):
                                        var25 = enumParam622;
                                    case PreciousLoot(enumParam623):
                                        var25 = enumParam623;
                                    case Meta(enumParam624):
                                        var25 = enumParam624;
                                    case Perk(enumParam625):
                                        var25 = enumParam625;
                                    case Skin(enumParam626):
                                        var25 = enumParam626;
                                    case Head(enumParam627):
                                        var25 = enumParam627;
                                    case Aspect(enumParam628):
                                        var25 = enumParam628;
                                    case BossRushStatueUnlock(enumParam629):
                                        var25 = enumParam629;
                                }
                                item4._itemData = dataItem2.byId.get(var25);
                            }
                            var36 = (cast item4._itemData);
                            this._baseInfCache = var36;
                        } else {
                            var36 = this._baseInfCache;
                        }
                        commonProps2 = var36.commonProps;
                        item5 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                        if (item5 == null) {
                            if (this._baseInfCache == null) {
                                item6 = this.item;
                                if (item6._itemData == null) {
                                    dataItem3 = Data.item;
                                    kind4 = item6.kind;
                                    switch (kind4) {
                                        case Weapon(enumParam630):
                                            var25 = enumParam630;
                                        case Active(enumParam631):
                                            var25 = enumParam631;
                                        case Talisman(enumParam632):
                                            var25 = enumParam632;
                                        case BagItem(enumParam633):
                                            var25 = enumParam633;
                                        case __D_Passive:
                                            var25 = null;
                                        case Consumable(enumParam634):
                                            var25 = enumParam634;
                                        case PreciousLoot(enumParam635):
                                            var25 = enumParam635;
                                        case Meta(enumParam636):
                                            var25 = enumParam636;
                                        case Perk(enumParam637):
                                            var25 = enumParam637;
                                        case Skin(enumParam638):
                                            var25 = enumParam638;
                                        case Head(enumParam639):
                                            var25 = enumParam639;
                                        case Aspect(enumParam640):
                                            var25 = enumParam640;
                                        case BossRushStatueUnlock(enumParam641):
                                            var25 = enumParam641;
                                    }
                                    item6._itemData = dataItem3.byId.get(var25);
                                }
                                var186 = (cast item6._itemData);
                                this._baseInfCache = var186;
                                var138 = var186;
                            } else {
                                var138 = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                item7 = this.item;
                                if (item7._itemData == null) {
                                    dataItem4 = Data.item;
                                    kind5 = item7.kind;
                                    switch (kind5) {
                                        case Weapon(enumParam642):
                                            var25 = enumParam642;
                                        case Active(enumParam643):
                                            var25 = enumParam643;
                                        case Talisman(enumParam644):
                                            var25 = enumParam644;
                                        case BagItem(enumParam645):
                                            var25 = enumParam645;
                                        case __D_Passive:
                                            var25 = null;
                                        case Consumable(enumParam646):
                                            var25 = enumParam646;
                                        case PreciousLoot(enumParam647):
                                            var25 = enumParam647;
                                        case Meta(enumParam648):
                                            var25 = enumParam648;
                                        case Perk(enumParam649):
                                            var25 = enumParam649;
                                        case Skin(enumParam650):
                                            var25 = enumParam650;
                                        case Head(enumParam651):
                                            var25 = enumParam651;
                                        case Aspect(enumParam652):
                                            var25 = enumParam652;
                                        case BossRushStatueUnlock(enumParam653):
                                            var25 = enumParam653;
                                    }
                                    item7._itemData = dataItem4.byId.get(var25);
                                }
                                var38 = (cast item7._itemData);
                                this._baseInfCache = var38;
                            } else {
                                var38 = this._baseInfCache;
                            }
                            commonProps3 = var38.commonProps;
                            item8 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
                            this._buffedInfCache = item8;
                            var138 = item8;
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
                                    var25 = enumParam654;
                                case Active(enumParam655):
                                    var25 = enumParam655;
                                case Talisman(enumParam656):
                                    var25 = enumParam656;
                                case BagItem(enumParam657):
                                    var25 = enumParam657;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam658):
                                    var25 = enumParam658;
                                case PreciousLoot(enumParam659):
                                    var25 = enumParam659;
                                case Meta(enumParam660):
                                    var25 = enumParam660;
                                case Perk(enumParam661):
                                    var25 = enumParam661;
                                case Skin(enumParam662):
                                    var25 = enumParam662;
                                case Head(enumParam663):
                                    var25 = enumParam663;
                                case Aspect(enumParam664):
                                    var25 = enumParam664;
                                case BossRushStatueUnlock(enumParam665):
                                    var25 = enumParam665;
                            }
                            item9._itemData = dataItem5.byId.get(var25);
                        }
                        var236 = (cast item9._itemData);
                        this._baseInfCache = var236;
                        var138 = var236;
                    } else {
                        var138 = this._baseInfCache;
                    }
                }
                rtBody.dx = dx2 + var130 * cast(var138.props.speed, Float);
                dy2 = rtBody.dy;
                var242 = Math.sin(a);
                if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                    if (this._buffedInfCache != null) {
                        var250 = this._buffedInfCache;
                    } else {
                        if (this._baseInfCache == null) {
                            item10 = this.item;
                            if (item10._itemData == null) {
                                dataItem6 = Data.item;
                                kind7 = item10.kind;
                                switch (kind7) {
                                    case Weapon(enumParam666):
                                        var25 = enumParam666;
                                    case Active(enumParam667):
                                        var25 = enumParam667;
                                    case Talisman(enumParam668):
                                        var25 = enumParam668;
                                    case BagItem(enumParam669):
                                        var25 = enumParam669;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam670):
                                        var25 = enumParam670;
                                    case PreciousLoot(enumParam671):
                                        var25 = enumParam671;
                                    case Meta(enumParam672):
                                        var25 = enumParam672;
                                    case Perk(enumParam673):
                                        var25 = enumParam673;
                                    case Skin(enumParam674):
                                        var25 = enumParam674;
                                    case Head(enumParam675):
                                        var25 = enumParam675;
                                    case Aspect(enumParam676):
                                        var25 = enumParam676;
                                    case BossRushStatueUnlock(enumParam677):
                                        var25 = enumParam677;
                                }
                                item10._itemData = dataItem6.byId.get(var25);
                            }
                            var274 = (cast item10._itemData);
                            this._baseInfCache = var274;
                        } else {
                            var274 = this._baseInfCache;
                        }
                        commonProps4 = var274.commonProps;
                        item11 = (cast ((cast commonProps4 : Data.Item_commonProps).item));
                        if (item11 == null) {
                            if (this._baseInfCache == null) {
                                item12 = this.item;
                                if (item12._itemData == null) {
                                    dataItem7 = Data.item;
                                    kind8 = item12.kind;
                                    switch (kind8) {
                                        case Weapon(enumParam678):
                                            var25 = enumParam678;
                                        case Active(enumParam679):
                                            var25 = enumParam679;
                                        case Talisman(enumParam680):
                                            var25 = enumParam680;
                                        case BagItem(enumParam681):
                                            var25 = enumParam681;
                                        case __D_Passive:
                                            var25 = null;
                                        case Consumable(enumParam682):
                                            var25 = enumParam682;
                                        case PreciousLoot(enumParam683):
                                            var25 = enumParam683;
                                        case Meta(enumParam684):
                                            var25 = enumParam684;
                                        case Perk(enumParam685):
                                            var25 = enumParam685;
                                        case Skin(enumParam686):
                                            var25 = enumParam686;
                                        case Head(enumParam687):
                                            var25 = enumParam687;
                                        case Aspect(enumParam688):
                                            var25 = enumParam688;
                                        case BossRushStatueUnlock(enumParam689):
                                            var25 = enumParam689;
                                    }
                                    item12._itemData = dataItem7.byId.get(var25);
                                }
                                var300 = (cast item12._itemData);
                                this._baseInfCache = var300;
                                var250 = var300;
                            } else {
                                var250 = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                item13 = this.item;
                                if (item13._itemData == null) {
                                    dataItem8 = Data.item;
                                    kind9 = item13.kind;
                                    switch (kind9) {
                                        case Weapon(enumParam690):
                                            var25 = enumParam690;
                                        case Active(enumParam691):
                                            var25 = enumParam691;
                                        case Talisman(enumParam692):
                                            var25 = enumParam692;
                                        case BagItem(enumParam693):
                                            var25 = enumParam693;
                                        case __D_Passive:
                                            var25 = null;
                                        case Consumable(enumParam694):
                                            var25 = enumParam694;
                                        case PreciousLoot(enumParam695):
                                            var25 = enumParam695;
                                        case Meta(enumParam696):
                                            var25 = enumParam696;
                                        case Perk(enumParam697):
                                            var25 = enumParam697;
                                        case Skin(enumParam698):
                                            var25 = enumParam698;
                                        case Head(enumParam699):
                                            var25 = enumParam699;
                                        case Aspect(enumParam700):
                                            var25 = enumParam700;
                                        case BossRushStatueUnlock(enumParam701):
                                            var25 = enumParam701;
                                    }
                                    item13._itemData = dataItem8.byId.get(var25);
                                }
                                var41 = (cast item13._itemData);
                                this._baseInfCache = var41;
                            } else {
                                var41 = this._baseInfCache;
                            }
                            commonProps5 = var41.commonProps;
                            item14 = (cast ((cast commonProps5 : Data.Item_commonProps).item));
                            this._buffedInfCache = item14;
                            var250 = item14;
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
                                    var25 = enumParam702;
                                case Active(enumParam703):
                                    var25 = enumParam703;
                                case Talisman(enumParam704):
                                    var25 = enumParam704;
                                case BagItem(enumParam705):
                                    var25 = enumParam705;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam706):
                                    var25 = enumParam706;
                                case PreciousLoot(enumParam707):
                                    var25 = enumParam707;
                                case Meta(enumParam708):
                                    var25 = enumParam708;
                                case Perk(enumParam709):
                                    var25 = enumParam709;
                                case Skin(enumParam710):
                                    var25 = enumParam710;
                                case Head(enumParam711):
                                    var25 = enumParam711;
                                case Aspect(enumParam712):
                                    var25 = enumParam712;
                                case BossRushStatueUnlock(enumParam713):
                                    var25 = enumParam713;
                            }
                            item15._itemData = dataItem9.byId.get(var25);
                        }
                        var350 = (cast item15._itemData);
                        this._baseInfCache = var350;
                        var250 = var350;
                    } else {
                        var250 = this._baseInfCache;
                    }
                }
                rtBody.dy = dy2 + var242 * cast(var250.props.speed, Float);
            }
            if (d <= 30.0) {
                this.dx *= 0.92;
                this.dy *= 0.92;
            }
        }
        if (this.isBuffingHero() && (cast this.parent : en.Hero) != null) {
            var parent4: en.Hero = (cast this.parent : en.Hero);
            var369 = parent4.life > 0 && !parent4.destroyed;
        } else {
            var369 = false;
        }
        if (var369) {
            var parent5: en.Hero = (cast this.parent : en.Hero);
            if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                if (this._buffedInfCache != null) {
                    var379 = this._buffedInfCache;
                } else {
                    if (this._baseInfCache == null) {
                        item16 = this.item;
                        if (item16._itemData == null) {
                            dataItem10 = Data.item;
                            kind11 = item16.kind;
                            switch (kind11) {
                                case Weapon(enumParam714):
                                    var25 = enumParam714;
                                case Active(enumParam715):
                                    var25 = enumParam715;
                                case Talisman(enumParam716):
                                    var25 = enumParam716;
                                case BagItem(enumParam717):
                                    var25 = enumParam717;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam718):
                                    var25 = enumParam718;
                                case PreciousLoot(enumParam719):
                                    var25 = enumParam719;
                                case Meta(enumParam720):
                                    var25 = enumParam720;
                                case Perk(enumParam721):
                                    var25 = enumParam721;
                                case Skin(enumParam722):
                                    var25 = enumParam722;
                                case Head(enumParam723):
                                    var25 = enumParam723;
                                case Aspect(enumParam724):
                                    var25 = enumParam724;
                                case BossRushStatueUnlock(enumParam725):
                                    var25 = enumParam725;
                            }
                            item16._itemData = dataItem10.byId.get(var25);
                        }
                        var403 = (cast item16._itemData);
                        this._baseInfCache = var403;
                    } else {
                        var403 = this._baseInfCache;
                    }
                    commonProps6 = var403.commonProps;
                    item17 = (cast ((cast commonProps6 : Data.Item_commonProps).item));
                    if (item17 == null) {
                        if (this._baseInfCache == null) {
                            item18 = this.item;
                            if (item18._itemData == null) {
                                dataItem11 = Data.item;
                                kind12 = item18.kind;
                                switch (kind12) {
                                    case Weapon(enumParam726):
                                        var25 = enumParam726;
                                    case Active(enumParam727):
                                        var25 = enumParam727;
                                    case Talisman(enumParam728):
                                        var25 = enumParam728;
                                    case BagItem(enumParam729):
                                        var25 = enumParam729;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam730):
                                        var25 = enumParam730;
                                    case PreciousLoot(enumParam731):
                                        var25 = enumParam731;
                                    case Meta(enumParam732):
                                        var25 = enumParam732;
                                    case Perk(enumParam733):
                                        var25 = enumParam733;
                                    case Skin(enumParam734):
                                        var25 = enumParam734;
                                    case Head(enumParam735):
                                        var25 = enumParam735;
                                    case Aspect(enumParam736):
                                        var25 = enumParam736;
                                    case BossRushStatueUnlock(enumParam737):
                                        var25 = enumParam737;
                                }
                                item18._itemData = dataItem11.byId.get(var25);
                            }
                            var429 = (cast item18._itemData);
                            this._baseInfCache = var429;
                            var379 = var429;
                        } else {
                            var379 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item19 = this.item;
                            if (item19._itemData == null) {
                                dataItem12 = Data.item;
                                kind13 = item19.kind;
                                switch (kind13) {
                                    case Weapon(enumParam738):
                                        var25 = enumParam738;
                                    case Active(enumParam739):
                                        var25 = enumParam739;
                                    case Talisman(enumParam740):
                                        var25 = enumParam740;
                                    case BagItem(enumParam741):
                                        var25 = enumParam741;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam742):
                                        var25 = enumParam742;
                                    case PreciousLoot(enumParam743):
                                        var25 = enumParam743;
                                    case Meta(enumParam744):
                                        var25 = enumParam744;
                                    case Perk(enumParam745):
                                        var25 = enumParam745;
                                    case Skin(enumParam746):
                                        var25 = enumParam746;
                                    case Head(enumParam747):
                                        var25 = enumParam747;
                                    case Aspect(enumParam748):
                                        var25 = enumParam748;
                                    case BossRushStatueUnlock(enumParam749):
                                        var25 = enumParam749;
                                }
                                item19._itemData = dataItem12.byId.get(var25);
                            }
                            var454 = (cast item19._itemData);
                            this._baseInfCache = var454;
                        } else {
                            var454 = this._baseInfCache;
                        }
                        commonProps7 = var454.commonProps;
                        item20 = (cast ((cast commonProps7 : Data.Item_commonProps).item));
                        this._buffedInfCache = item20;
                        var379 = item20;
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
                                var25 = enumParam750;
                            case Active(enumParam751):
                                var25 = enumParam751;
                            case Talisman(enumParam752):
                                var25 = enumParam752;
                            case BagItem(enumParam753):
                                var25 = enumParam753;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam754):
                                var25 = enumParam754;
                            case PreciousLoot(enumParam755):
                                var25 = enumParam755;
                            case Meta(enumParam756):
                                var25 = enumParam756;
                            case Perk(enumParam757):
                                var25 = enumParam757;
                            case Skin(enumParam758):
                                var25 = enumParam758;
                            case Head(enumParam759):
                                var25 = enumParam759;
                            case Aspect(enumParam760):
                                var25 = enumParam760;
                            case BossRushStatueUnlock(enumParam761):
                                var25 = enumParam761;
                        }
                        item21._itemData = dataItem13.byId.get(var25);
                    }
                    var480 = (cast item21._itemData);
                    this._baseInfCache = var480;
                    var379 = var480;
                } else {
                    var379 = this._baseInfCache;
                }
            }
            var propsPrct2: Float = cast(var379.props.prct2, Float);
            if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                if (this._buffedInfCache != null) {
                    var492 = this._buffedInfCache;
                } else {
                    if (this._baseInfCache == null) {
                        item22 = this.item;
                        if (item22._itemData == null) {
                            dataItem14 = Data.item;
                            kind15 = item22.kind;
                            switch (kind15) {
                                case Weapon(enumParam762):
                                    var25 = enumParam762;
                                case Active(enumParam763):
                                    var25 = enumParam763;
                                case Talisman(enumParam764):
                                    var25 = enumParam764;
                                case BagItem(enumParam765):
                                    var25 = enumParam765;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam766):
                                    var25 = enumParam766;
                                case PreciousLoot(enumParam767):
                                    var25 = enumParam767;
                                case Meta(enumParam768):
                                    var25 = enumParam768;
                                case Perk(enumParam769):
                                    var25 = enumParam769;
                                case Skin(enumParam770):
                                    var25 = enumParam770;
                                case Head(enumParam771):
                                    var25 = enumParam771;
                                case Aspect(enumParam772):
                                    var25 = enumParam772;
                                case BossRushStatueUnlock(enumParam773):
                                    var25 = enumParam773;
                            }
                            item22._itemData = dataItem14.byId.get(var25);
                        }
                        var516 = (cast item22._itemData);
                        this._baseInfCache = var516;
                    } else {
                        var516 = this._baseInfCache;
                    }
                    commonProps8 = var516.commonProps;
                    item23 = (cast ((cast commonProps8 : Data.Item_commonProps).item));
                    if (item23 == null) {
                        if (this._baseInfCache == null) {
                            item24 = this.item;
                            if (item24._itemData == null) {
                                dataItem15 = Data.item;
                                kind16 = item24.kind;
                                switch (kind16) {
                                    case Weapon(enumParam774):
                                        var25 = enumParam774;
                                    case Active(enumParam775):
                                        var25 = enumParam775;
                                    case Talisman(enumParam776):
                                        var25 = enumParam776;
                                    case BagItem(enumParam777):
                                        var25 = enumParam777;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam778):
                                        var25 = enumParam778;
                                    case PreciousLoot(enumParam779):
                                        var25 = enumParam779;
                                    case Meta(enumParam780):
                                        var25 = enumParam780;
                                    case Perk(enumParam781):
                                        var25 = enumParam781;
                                    case Skin(enumParam782):
                                        var25 = enumParam782;
                                    case Head(enumParam783):
                                        var25 = enumParam783;
                                    case Aspect(enumParam784):
                                        var25 = enumParam784;
                                    case BossRushStatueUnlock(enumParam785):
                                        var25 = enumParam785;
                                }
                                item24._itemData = dataItem15.byId.get(var25);
                            }
                            var542 = (cast item24._itemData);
                            this._baseInfCache = var542;
                            var492 = var542;
                        } else {
                            var492 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item25 = this.item;
                            if (item25._itemData == null) {
                                dataItem16 = Data.item;
                                kind17 = item25.kind;
                                switch (kind17) {
                                    case Weapon(enumParam786):
                                        var25 = enumParam786;
                                    case Active(enumParam787):
                                        var25 = enumParam787;
                                    case Talisman(enumParam788):
                                        var25 = enumParam788;
                                    case BagItem(enumParam789):
                                        var25 = enumParam789;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam790):
                                        var25 = enumParam790;
                                    case PreciousLoot(enumParam791):
                                        var25 = enumParam791;
                                    case Meta(enumParam792):
                                        var25 = enumParam792;
                                    case Perk(enumParam793):
                                        var25 = enumParam793;
                                    case Skin(enumParam794):
                                        var25 = enumParam794;
                                    case Head(enumParam795):
                                        var25 = enumParam795;
                                    case Aspect(enumParam796):
                                        var25 = enumParam796;
                                    case BossRushStatueUnlock(enumParam797):
                                        var25 = enumParam797;
                                }
                                item25._itemData = dataItem16.byId.get(var25);
                            }
                            var567 = (cast item25._itemData);
                            this._baseInfCache = var567;
                        } else {
                            var567 = this._baseInfCache;
                        }
                        commonProps9 = var567.commonProps;
                        item26 = (cast ((cast commonProps9 : Data.Item_commonProps).item));
                        this._buffedInfCache = item26;
                        var492 = item26;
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
                                var25 = enumParam798;
                            case Active(enumParam799):
                                var25 = enumParam799;
                            case Talisman(enumParam800):
                                var25 = enumParam800;
                            case BagItem(enumParam801):
                                var25 = enumParam801;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam802):
                                var25 = enumParam802;
                            case PreciousLoot(enumParam803):
                                var25 = enumParam803;
                            case Meta(enumParam804):
                                var25 = enumParam804;
                            case Perk(enumParam805):
                                var25 = enumParam805;
                            case Skin(enumParam806):
                                var25 = enumParam806;
                            case Head(enumParam807):
                                var25 = enumParam807;
                            case Aspect(enumParam808):
                                var25 = enumParam808;
                            case BossRushStatueUnlock(enumParam809):
                                var25 = enumParam809;
                        }
                        item27._itemData = dataItem17.byId.get(var25);
                    }
                    var593 = (cast item27._itemData);
                    this._baseInfCache = var593;
                    var492 = var593;
                } else {
                    var492 = this._baseInfCache;
                }
            }
            var scaleHeroValueToTier2: Float = Const.scaleHeroValueToTier(var492.props.prct, (cast this.parent : en.Hero).getRelevantTierFor(this.item));
            parent5.setAffectS(116, propsPrct2 < scaleHeroValueToTier2 ? propsPrct2 : scaleHeroValueToTier2, 0.1, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.SpeedRunner.__eclids;
    }
}
