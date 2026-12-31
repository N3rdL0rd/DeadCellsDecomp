// This file has been completely decompiled.
package en.pet;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.Weapon;
import en.Active;

class Owl extends en.Pet {
    public static var __eclids: Array<Int> = [43822, 48197, 38538];

    @:s public var color: Int = 2415519;
    @:s public var tx: Float;
    @:s public var ty: Float;
    public var shoot: OldSkill;
    public var onFront: Bool;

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

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpRoomMainBack: Int = Const.DP_ROOM_MAIN_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "owl", 0.5, 0.5, dpRoomMainBack, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.onFront = false;
        super.set_easeSpritePos(true);
        this.spr.get_anim().registerStateAnim("owl", 0, null, null);
    }

    public override function playIdleAnim(): Void {
        this.spr.get_anim().play("owl", null, null).setPlayRatio(0.0);
    }

    public override function interruptSkills(): Void {
        if (this.shoot.chargeF > 0.0) {
            this.shoot.interrupt();
        }
    }

    public override function init(): Void {
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        super.init();
        this.shoot = new OldSkill("shoot", this, null);
        var shoot: OldSkill = this.shoot;
        var enumParam: String;
        if (this._baseInfCache == null) {
            var item21: tool.InventItem = this.item;
            if (item21._itemData == null) {
                var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind13: tool.InventItemKind = item21.kind;
                switch (kind13) {
                    case Weapon(enumParam107):
                        enumParam = enumParam107;
                    case Active(enumParam108):
                        enumParam = enumParam108;
                    case Talisman(enumParam109):
                        enumParam = enumParam109;
                    case BagItem(enumParam110):
                        enumParam = enumParam110;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam111):
                        enumParam = enumParam111;
                    case PreciousLoot(enumParam112):
                        enumParam = enumParam112;
                    case Meta(enumParam113):
                        enumParam = enumParam113;
                    case Perk(enumParam114):
                        enumParam = enumParam114;
                    case Skin(enumParam115):
                        enumParam = enumParam115;
                    case Head(enumParam116):
                        enumParam = enumParam116;
                    case Aspect(enumParam117):
                        enumParam = enumParam117;
                    case BossRushStatueUnlock(enumParam118):
                        enumParam = enumParam118;
                }
                item21._itemData = dataItem12.byId.get(enumParam);
            }
            itemData = (cast item21._itemData);
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsEffectCharge2: Null<Float> = itemData.props.effectCharge;
        if (this._baseInfCache == null) {
            var item22: tool.InventItem = this.item;
            if (item22._itemData == null) {
                var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind14: tool.InventItemKind = item22.kind;
                switch (kind14) {
                    case Weapon(enumParam119):
                        enumParam = enumParam119;
                    case Active(enumParam120):
                        enumParam = enumParam120;
                    case Talisman(enumParam121):
                        enumParam = enumParam121;
                    case BagItem(enumParam122):
                        enumParam = enumParam122;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam123):
                        enumParam = enumParam123;
                    case PreciousLoot(enumParam124):
                        enumParam = enumParam124;
                    case Meta(enumParam125):
                        enumParam = enumParam125;
                    case Perk(enumParam126):
                        enumParam = enumParam126;
                    case Skin(enumParam127):
                        enumParam = enumParam127;
                    case Head(enumParam128):
                        enumParam = enumParam128;
                    case Aspect(enumParam129):
                        enumParam = enumParam129;
                    case BossRushStatueUnlock(enumParam130):
                        enumParam = enumParam130;
                }
                item22._itemData = dataItem13.byId.get(enumParam);
            }
            itemData2 = (cast item22._itemData);
            this._baseInfCache = itemData2;
        } else {
            itemData2 = this._baseInfCache;
        }
        shoot.setTimers(cast(propsEffectCharge2, Float), cast(itemData2.props.effectCD, Float), null);
        var shootAng: Float = 0.0;
        this.shoot.dynOnChargeStart = () -> {
        var target: Entity = this.target;
        var value: Float = (target == null ? 0.0 : Math.atan2((target.cy + target.yr) * 24.0 - target.hei * 0.5 - this.get_shootY(), (target.cx + target.xr) * 24.0 - this.get_shootX()));
        shootAng = value;
        return;
    };
        this.shoot.dynOnExecute = (this_) -> {
        var buffedInfCache: Rows.ItemRow2;
        var itemData2: String;
        var baseInfCache: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item4: Rows.ItemRow2;
        var item: Rows.ItemRow2;
        var baseInfCache2: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item7: Rows.ItemRow2;
        var item2: Rows.ItemRow2;
        var buffedInfCache2: Rows.ItemRow2;
        var baseInfCache3: Rows.ItemRow2;
        var commonProps4: Rows.ItemRowCommonProps;
        var item9: Rows.ItemRow2;
        var item23: Rows.ItemRow2;
        var baseInfCache4: Rows.ItemRow2;
        var commonProps5: Rows.ItemRowCommonProps;
        var item12: Rows.ItemRow2;
        var item24: Rows.ItemRow2;
        var buffedInfCache3: Rows.ItemRow2;
        var baseInfCache5: Rows.ItemRow2;
        var commonProps6: Rows.ItemRowCommonProps;
        var item14: Rows.ItemRow2;
        var item25: Rows.ItemRow2;
        var baseInfCache6: Rows.ItemRow2;
        var commonProps7: Rows.ItemRowCommonProps;
        var item17: Rows.ItemRow2;
        var baseInfCache7: Rows.ItemRow2;
        var baseInfCache8: Rows.ItemRow2;
        var baseInfCache9: Rows.ItemRow2;
        this.cancelVelocities();
        (cast this.parent : en.Hero).onInvisibilityBreakingAction();
        var item26: tool.InventItem;
        var item27: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var owl: en.pet.Owl;
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            if (this._buffedInfCache != null) {
                buffedInfCache = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    var item3: tool.InventItem = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind2: tool.InventItemKind = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam765):
                                itemData2 = enumParam765;
                            case Active(enumParam766):
                                itemData2 = enumParam766;
                            case Talisman(enumParam767):
                                itemData2 = enumParam767;
                            case BagItem(enumParam768):
                                itemData2 = enumParam768;
                            case __D_Passive:
                                itemData2 = null;
                            case Consumable(enumParam769):
                                itemData2 = enumParam769;
                            case PreciousLoot(enumParam770):
                                itemData2 = enumParam770;
                            case Meta(enumParam771):
                                itemData2 = enumParam771;
                            case Perk(enumParam772):
                                itemData2 = enumParam772;
                            case Skin(enumParam773):
                                itemData2 = enumParam773;
                            case Head(enumParam774):
                                itemData2 = enumParam774;
                            case Aspect(enumParam775):
                                itemData2 = enumParam775;
                            case BossRushStatueUnlock(enumParam776):
                                itemData2 = enumParam776;
                        }
                        item3._itemData = dataItem.byId.get(itemData2);
                    }
                    baseInfCache = this._baseInfCache = (cast item3._itemData);
                } else {
                    baseInfCache = this._baseInfCache;
                }
                commonProps2 = baseInfCache.commonProps;
                item4 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                if (item4 == null) {
                    if (this._baseInfCache == null) {
                        var item5: tool.InventItem = this.item;
                        if (item5._itemData == null) {
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind3: tool.InventItemKind = item5.kind;
                            switch (kind3) {
                                case Weapon(enumParam777):
                                    itemData2 = enumParam777;
                                case Active(enumParam778):
                                    itemData2 = enumParam778;
                                case Talisman(enumParam779):
                                    itemData2 = enumParam779;
                                case BagItem(enumParam780):
                                    itemData2 = enumParam780;
                                case __D_Passive:
                                    itemData2 = null;
                                case Consumable(enumParam781):
                                    itemData2 = enumParam781;
                                case PreciousLoot(enumParam782):
                                    itemData2 = enumParam782;
                                case Meta(enumParam783):
                                    itemData2 = enumParam783;
                                case Perk(enumParam784):
                                    itemData2 = enumParam784;
                                case Skin(enumParam785):
                                    itemData2 = enumParam785;
                                case Head(enumParam786):
                                    itemData2 = enumParam786;
                                case Aspect(enumParam787):
                                    itemData2 = enumParam787;
                                case BossRushStatueUnlock(enumParam788):
                                    itemData2 = enumParam788;
                            }
                            item5._itemData = dataItem2.byId.get(itemData2);
                        }
                        item = this._baseInfCache = (cast item5._itemData);
                        buffedInfCache = item;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        var item6: tool.InventItem = this.item;
                        if (item6._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind4: tool.InventItemKind = item6.kind;
                            switch (kind4) {
                                case Weapon(enumParam789):
                                    itemData2 = enumParam789;
                                case Active(enumParam790):
                                    itemData2 = enumParam790;
                                case Talisman(enumParam791):
                                    itemData2 = enumParam791;
                                case BagItem(enumParam792):
                                    itemData2 = enumParam792;
                                case __D_Passive:
                                    itemData2 = null;
                                case Consumable(enumParam793):
                                    itemData2 = enumParam793;
                                case PreciousLoot(enumParam794):
                                    itemData2 = enumParam794;
                                case Meta(enumParam795):
                                    itemData2 = enumParam795;
                                case Perk(enumParam796):
                                    itemData2 = enumParam796;
                                case Skin(enumParam797):
                                    itemData2 = enumParam797;
                                case Head(enumParam798):
                                    itemData2 = enumParam798;
                                case Aspect(enumParam799):
                                    itemData2 = enumParam799;
                                case BossRushStatueUnlock(enumParam800):
                                    itemData2 = enumParam800;
                            }
                            item6._itemData = dataItem3.byId.get(itemData2);
                        }
                        baseInfCache2 = this._baseInfCache = (cast item6._itemData);
                    } else {
                        baseInfCache2 = this._baseInfCache;
                    }
                    buffedInfCache = this._buffedInfCache = (cast ((cast baseInfCache2.commonProps : Data.Item_commonProps).item));
                }
            }
        } else {
            if (this._baseInfCache == null) {
                item26 = this.item;
                if (item26._itemData == null) {
                    item27 = Data.item;
                    kind = item26.kind;
                    switch (kind) {
                        case Weapon(enumParam813):
                            itemData2 = enumParam813;
                        case Active(enumParam814):
                            itemData2 = enumParam814;
                        case Talisman(enumParam815):
                            itemData2 = enumParam815;
                        case BagItem(enumParam816):
                            itemData2 = enumParam816;
                        case __D_Passive:
                            itemData2 = null;
                        case Consumable(enumParam817):
                            itemData2 = enumParam817;
                        case PreciousLoot(enumParam818):
                            itemData2 = enumParam818;
                        case Meta(enumParam819):
                            itemData2 = enumParam819;
                        case Perk(enumParam820):
                            itemData2 = enumParam820;
                        case Skin(enumParam821):
                            itemData2 = enumParam821;
                        case Head(enumParam822):
                            itemData2 = enumParam822;
                        case Aspect(enumParam823):
                            itemData2 = enumParam823;
                        case BossRushStatueUnlock(enumParam824):
                            itemData2 = enumParam824;
                    }
                    item26._itemData = item27.byId.get(itemData2);
                }
                item2 = this._baseInfCache = (cast item26._itemData);
                buffedInfCache = item2;
            } else {
                buffedInfCache = this._baseInfCache;
            }
        }
        var propsEffectCharge: Null<Float> = buffedInfCache.props.effectCharge;
        var item28: tool.InventItem;
        var item29: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind15: tool.InventItemKind;
        var owl2: en.pet.Owl;
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            if (this._buffedInfCache != null) {
                buffedInfCache2 = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    var item8: tool.InventItem = this.item;
                    if (item8._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind5: tool.InventItemKind = item8.kind;
                        switch (kind5) {
                            case Weapon(enumParam825):
                                itemData2 = enumParam825;
                            case Active(enumParam826):
                                itemData2 = enumParam826;
                            case Talisman(enumParam827):
                                itemData2 = enumParam827;
                            case BagItem(enumParam828):
                                itemData2 = enumParam828;
                            case __D_Passive:
                                itemData2 = null;
                            case Consumable(enumParam829):
                                itemData2 = enumParam829;
                            case PreciousLoot(enumParam830):
                                itemData2 = enumParam830;
                            case Meta(enumParam831):
                                itemData2 = enumParam831;
                            case Perk(enumParam832):
                                itemData2 = enumParam832;
                            case Skin(enumParam833):
                                itemData2 = enumParam833;
                            case Head(enumParam834):
                                itemData2 = enumParam834;
                            case Aspect(enumParam835):
                                itemData2 = enumParam835;
                            case BossRushStatueUnlock(enumParam836):
                                itemData2 = enumParam836;
                        }
                        item8._itemData = dataItem4.byId.get(itemData2);
                    }
                    baseInfCache3 = this._baseInfCache = (cast item8._itemData);
                } else {
                    baseInfCache3 = this._baseInfCache;
                }
                commonProps4 = baseInfCache3.commonProps;
                item9 = (cast ((cast commonProps4 : Data.Item_commonProps).item));
                if (item9 == null) {
                    if (this._baseInfCache == null) {
                        var item10: tool.InventItem = this.item;
                        if (item10._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind6: tool.InventItemKind = item10.kind;
                            switch (kind6) {
                                case Weapon(enumParam837):
                                    itemData2 = enumParam837;
                                case Active(enumParam838):
                                    itemData2 = enumParam838;
                                case Talisman(enumParam839):
                                    itemData2 = enumParam839;
                                case BagItem(enumParam840):
                                    itemData2 = enumParam840;
                                case __D_Passive:
                                    itemData2 = null;
                                case Consumable(enumParam841):
                                    itemData2 = enumParam841;
                                case PreciousLoot(enumParam842):
                                    itemData2 = enumParam842;
                                case Meta(enumParam843):
                                    itemData2 = enumParam843;
                                case Perk(enumParam844):
                                    itemData2 = enumParam844;
                                case Skin(enumParam845):
                                    itemData2 = enumParam845;
                                case Head(enumParam846):
                                    itemData2 = enumParam846;
                                case Aspect(enumParam847):
                                    itemData2 = enumParam847;
                                case BossRushStatueUnlock(enumParam848):
                                    itemData2 = enumParam848;
                            }
                            item10._itemData = dataItem5.byId.get(itemData2);
                        }
                        item23 = this._baseInfCache = (cast item10._itemData);
                        buffedInfCache2 = item23;
                    } else {
                        buffedInfCache2 = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        var item11: tool.InventItem = this.item;
                        if (item11._itemData == null) {
                            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind7: tool.InventItemKind = item11.kind;
                            switch (kind7) {
                                case Weapon(enumParam849):
                                    itemData2 = enumParam849;
                                case Active(enumParam850):
                                    itemData2 = enumParam850;
                                case Talisman(enumParam851):
                                    itemData2 = enumParam851;
                                case BagItem(enumParam852):
                                    itemData2 = enumParam852;
                                case __D_Passive:
                                    itemData2 = null;
                                case Consumable(enumParam853):
                                    itemData2 = enumParam853;
                                case PreciousLoot(enumParam854):
                                    itemData2 = enumParam854;
                                case Meta(enumParam855):
                                    itemData2 = enumParam855;
                                case Perk(enumParam856):
                                    itemData2 = enumParam856;
                                case Skin(enumParam857):
                                    itemData2 = enumParam857;
                                case Head(enumParam858):
                                    itemData2 = enumParam858;
                                case Aspect(enumParam859):
                                    itemData2 = enumParam859;
                                case BossRushStatueUnlock(enumParam860):
                                    itemData2 = enumParam860;
                            }
                            item11._itemData = dataItem6.byId.get(itemData2);
                        }
                        baseInfCache4 = this._baseInfCache = (cast item11._itemData);
                    } else {
                        baseInfCache4 = this._baseInfCache;
                    }
                    buffedInfCache2 = this._buffedInfCache = (cast ((cast baseInfCache4.commonProps : Data.Item_commonProps).item));
                }
            }
        } else {
            if (this._baseInfCache == null) {
                item28 = this.item;
                if (item28._itemData == null) {
                    item29 = Data.item;
                    kind15 = item28.kind;
                    switch (kind15) {
                        case Weapon(enumParam873):
                            itemData2 = enumParam873;
                        case Active(enumParam874):
                            itemData2 = enumParam874;
                        case Talisman(enumParam875):
                            itemData2 = enumParam875;
                        case BagItem(enumParam876):
                            itemData2 = enumParam876;
                        case __D_Passive:
                            itemData2 = null;
                        case Consumable(enumParam877):
                            itemData2 = enumParam877;
                        case PreciousLoot(enumParam878):
                            itemData2 = enumParam878;
                        case Meta(enumParam879):
                            itemData2 = enumParam879;
                        case Perk(enumParam880):
                            itemData2 = enumParam880;
                        case Skin(enumParam881):
                            itemData2 = enumParam881;
                        case Head(enumParam882):
                            itemData2 = enumParam882;
                        case Aspect(enumParam883):
                            itemData2 = enumParam883;
                        case BossRushStatueUnlock(enumParam884):
                            itemData2 = enumParam884;
                    }
                    item28._itemData = item29.byId.get(itemData2);
                }
                item24 = this._baseInfCache = (cast item28._itemData);
                buffedInfCache2 = item24;
            } else {
                buffedInfCache2 = this._baseInfCache;
            }
        }
        var t: Float = cast(propsEffectCharge, Float) + cast(buffedInfCache2.props.effectCD, Float);
        var n: Int = (this.cd != null && this.cd.fastCheck.exists(230686720) ? 2 : 1);
        var dps2: Dynamic;
        var item30: tool.InventItem;
        var item31: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind16: tool.InventItemKind;
        var owl3: en.pet.Owl;
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            if (this._buffedInfCache != null) {
                buffedInfCache3 = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    var item13: tool.InventItem = this.item;
                    if (item13._itemData == null) {
                        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind8: tool.InventItemKind = item13.kind;
                        switch (kind8) {
                            case Weapon(enumParam885):
                                itemData2 = enumParam885;
                            case Active(enumParam886):
                                itemData2 = enumParam886;
                            case Talisman(enumParam887):
                                itemData2 = enumParam887;
                            case BagItem(enumParam888):
                                itemData2 = enumParam888;
                            case __D_Passive:
                                itemData2 = null;
                            case Consumable(enumParam889):
                                itemData2 = enumParam889;
                            case PreciousLoot(enumParam890):
                                itemData2 = enumParam890;
                            case Meta(enumParam891):
                                itemData2 = enumParam891;
                            case Perk(enumParam892):
                                itemData2 = enumParam892;
                            case Skin(enumParam893):
                                itemData2 = enumParam893;
                            case Head(enumParam894):
                                itemData2 = enumParam894;
                            case Aspect(enumParam895):
                                itemData2 = enumParam895;
                            case BossRushStatueUnlock(enumParam896):
                                itemData2 = enumParam896;
                        }
                        item13._itemData = dataItem7.byId.get(itemData2);
                    }
                    baseInfCache5 = this._baseInfCache = (cast item13._itemData);
                } else {
                    baseInfCache5 = this._baseInfCache;
                }
                commonProps6 = baseInfCache5.commonProps;
                item14 = (cast ((cast commonProps6 : Data.Item_commonProps).item));
                if (item14 == null) {
                    if (this._baseInfCache == null) {
                        var item15: tool.InventItem = this.item;
                        if (item15._itemData == null) {
                            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind9: tool.InventItemKind = item15.kind;
                            switch (kind9) {
                                case Weapon(enumParam897):
                                    itemData2 = enumParam897;
                                case Active(enumParam898):
                                    itemData2 = enumParam898;
                                case Talisman(enumParam899):
                                    itemData2 = enumParam899;
                                case BagItem(enumParam900):
                                    itemData2 = enumParam900;
                                case __D_Passive:
                                    itemData2 = null;
                                case Consumable(enumParam901):
                                    itemData2 = enumParam901;
                                case PreciousLoot(enumParam902):
                                    itemData2 = enumParam902;
                                case Meta(enumParam903):
                                    itemData2 = enumParam903;
                                case Perk(enumParam904):
                                    itemData2 = enumParam904;
                                case Skin(enumParam905):
                                    itemData2 = enumParam905;
                                case Head(enumParam906):
                                    itemData2 = enumParam906;
                                case Aspect(enumParam907):
                                    itemData2 = enumParam907;
                                case BossRushStatueUnlock(enumParam908):
                                    itemData2 = enumParam908;
                            }
                            item15._itemData = dataItem8.byId.get(itemData2);
                        }
                        item25 = this._baseInfCache = (cast item15._itemData);
                        buffedInfCache3 = item25;
                    } else {
                        buffedInfCache3 = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        var item16: tool.InventItem = this.item;
                        if (item16._itemData == null) {
                            var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind10: tool.InventItemKind = item16.kind;
                            switch (kind10) {
                                case Weapon(enumParam909):
                                    itemData2 = enumParam909;
                                case Active(enumParam910):
                                    itemData2 = enumParam910;
                                case Talisman(enumParam911):
                                    itemData2 = enumParam911;
                                case BagItem(enumParam912):
                                    itemData2 = enumParam912;
                                case __D_Passive:
                                    itemData2 = null;
                                case Consumable(enumParam913):
                                    itemData2 = enumParam913;
                                case PreciousLoot(enumParam914):
                                    itemData2 = enumParam914;
                                case Meta(enumParam915):
                                    itemData2 = enumParam915;
                                case Perk(enumParam916):
                                    itemData2 = enumParam916;
                                case Skin(enumParam917):
                                    itemData2 = enumParam917;
                                case Head(enumParam918):
                                    itemData2 = enumParam918;
                                case Aspect(enumParam919):
                                    itemData2 = enumParam919;
                                case BossRushStatueUnlock(enumParam920):
                                    itemData2 = enumParam920;
                            }
                            item16._itemData = dataItem9.byId.get(itemData2);
                        }
                        baseInfCache6 = this._baseInfCache = (cast item16._itemData);
                    } else {
                        baseInfCache6 = this._baseInfCache;
                    }
                    buffedInfCache3 = this._buffedInfCache = (cast ((cast baseInfCache6.commonProps : Data.Item_commonProps).item));
                }
            }
            dps2 = buffedInfCache3.props.dps2;
        } else {
            if (this._baseInfCache == null) {
                item30 = this.item;
                if (item30._itemData == null) {
                    item31 = Data.item;
                    kind16 = item30.kind;
                    switch (kind16) {
                        case Weapon(enumParam933):
                            itemData2 = enumParam933;
                        case Active(enumParam934):
                            itemData2 = enumParam934;
                        case Talisman(enumParam935):
                            itemData2 = enumParam935;
                        case BagItem(enumParam936):
                            itemData2 = enumParam936;
                        case __D_Passive:
                            itemData2 = null;
                        case Consumable(enumParam937):
                            itemData2 = enumParam937;
                        case PreciousLoot(enumParam938):
                            itemData2 = enumParam938;
                        case Meta(enumParam939):
                            itemData2 = enumParam939;
                        case Perk(enumParam940):
                            itemData2 = enumParam940;
                        case Skin(enumParam941):
                            itemData2 = enumParam941;
                        case Head(enumParam942):
                            itemData2 = enumParam942;
                        case Aspect(enumParam943):
                            itemData2 = enumParam943;
                        case BossRushStatueUnlock(enumParam944):
                            itemData2 = enumParam944;
                    }
                    item30._itemData = item31.byId.get(itemData2);
                }
                baseInfCache7 = this._baseInfCache = (cast item30._itemData);
            } else {
                baseInfCache7 = this._baseInfCache;
            }
            dps2 = baseInfCache7.props.dps;
        }
        var rpRng: libs.Rand = null;
        var rpMode: Bool = false;
        var dps3: Float;
        if (dps2 == null) {
            dps3 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(dps2);
            switch (typeof) {
                case TInt, TFloat:
                    dps3 = cast(dps2, Float);
                case TBool:
                    dps3 = (cast(dps2, Bool) == true ? 1.0 : 0.0);
                case TClass(var38):
                    if (var38 == hl.types.ArrayBase) {
                        var dps4: Array<Float> = dps2;
                        if (dps4.length == 1) {
                            if (!rpMode && !Cdb.NO_RANDOM) {
                                var dp: Float = dps4[0];
                                var value2: Float;
                                if (rpRng == null) {
                                    value2 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rpRng.seed * 16807.0) % 2147483647.0;
                                    rpRng.seed = seed;
                                    value2 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value3: Float = dp * value2;
                                var value4: Float;
                                if (Type.typeof(dps4[0]) == Type.ValueType.TInt) {
                                    value4 = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0)));
                                } else {
                                    value4 = value3;
                                }
                                dps3 = value4;
                            } else {
                                dps3 = dps4[0];
                            }
                        } else {
                            if (rpMode) {
                                dps3 = (dps4[0] + dps4[1]) * 0.5;
                            } else {
                                if (rpRng == null) {
                                    var dp2: Float = dps4[0];
                                    var rpHigh: Float = dps4[1];
                                    dps3 = dp2 + Math.random() * (rpHigh - dp2);
                                } else {
                                    var dp3: Float = dps4[0];
                                    var seed2: Float = (rpRng.seed * 16807.0) % 2147483647.0;
                                    rpRng.seed = seed2;
                                    dps3 = dp3 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (dps4[1] - dp3);
                                }
                            }
                        }
                    } else if (var38 == String) {
                        var dps5: String;
                        if (dps2 == null) {
                            dps5 = null;
                        } else {
                            dps5 = Std.string(dps2);
                        }
                        itemData2 = dps5.substr(1, 999);
                        dps3 = cast(Std.parseInt("0x" + itemData2), Int);
                    } else {
                        dps3 = 0.0;
                    }
                default:
                    dps3 = 0.0;
            }
        }
        var dps: Float = dps3 / n;
        for (i in 0...n) {
            var this2: en.pet.Owl = this;
            var this3: en.pet.Owl = this;
            var item18: tool.InventItem = this3.item;
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this2, item18, dps * t);
            var value5: Null<Float> = 0.9;
            if (value5 == null) {
                value5 = 1.0;
            }
            var b: en.Bullet = new en.Bullet(this.parent, atk, shootAng, value5, "smallArrow");
            b.init();
            if (n == 1) {
                var shootX: Float = this.get_shootX();
                var shootY: Float = this.get_shootY();
                b.initOrigin(shootX, shootY);
            } else {
                var value6: Float = this.get_shootX() + 4 * i / (n - 1);
                var shootY2: Float = this.get_shootY();
                b.initOrigin(value6, shootY2 - 4 * i / (n - 1));
                var value7: Float = 0.06 * i / (n - 1);
                b.bulletDelayF = (value7 <= 0.0 ? 0.0 : 60.0 * value7);
            }
            if (this._baseInfCache == null) {
                var item19: tool.InventItem = this.item;
                if (item19._itemData == null) {
                    var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind11: tool.InventItemKind = item19.kind;
                    switch (kind11) {
                        case Weapon(enumParam945):
                            itemData2 = enumParam945;
                        case Active(enumParam946):
                            itemData2 = enumParam946;
                        case Talisman(enumParam947):
                            itemData2 = enumParam947;
                        case BagItem(enumParam948):
                            itemData2 = enumParam948;
                        case __D_Passive:
                            itemData2 = null;
                        case Consumable(enumParam949):
                            itemData2 = enumParam949;
                        case PreciousLoot(enumParam950):
                            itemData2 = enumParam950;
                        case Meta(enumParam951):
                            itemData2 = enumParam951;
                        case Perk(enumParam952):
                            itemData2 = enumParam952;
                        case Skin(enumParam953):
                            itemData2 = enumParam953;
                        case Head(enumParam954):
                            itemData2 = enumParam954;
                        case Aspect(enumParam955):
                            itemData2 = enumParam955;
                        case BossRushStatueUnlock(enumParam956):
                            itemData2 = enumParam956;
                    }
                    item19._itemData = dataItem10.byId.get(itemData2);
                }
                baseInfCache8 = this._baseInfCache = (cast item19._itemData);
            } else {
                baseInfCache8 = this._baseInfCache;
            }
            b.maxDist = cast(baseInfCache8.props.range, Float) * 2.0 * 24.0;
            b.onScreenPadding = 150;
            if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                b.tail = en.BulletTail.Line(16728064, 1.0, cast 2);
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var cd2: tool.Cooldown = this.cd;
        if (this._baseInfCache == null) {
            var item20: tool.InventItem = this.item;
            if (item20._itemData == null) {
                var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind12: tool.InventItemKind = item20.kind;
                switch (kind12) {
                    case Weapon(enumParam957):
                        itemData2 = enumParam957;
                    case Active(enumParam958):
                        itemData2 = enumParam958;
                    case Talisman(enumParam959):
                        itemData2 = enumParam959;
                    case BagItem(enumParam960):
                        itemData2 = enumParam960;
                    case __D_Passive:
                        itemData2 = null;
                    case Consumable(enumParam961):
                        itemData2 = enumParam961;
                    case PreciousLoot(enumParam962):
                        itemData2 = enumParam962;
                    case Meta(enumParam963):
                        itemData2 = enumParam963;
                    case Perk(enumParam964):
                        itemData2 = enumParam964;
                    case Skin(enumParam965):
                        itemData2 = enumParam965;
                    case Head(enumParam966):
                        itemData2 = enumParam966;
                    case Aspect(enumParam967):
                        itemData2 = enumParam967;
                    case BossRushStatueUnlock(enumParam968):
                        itemData2 = enumParam968;
                }
                item20._itemData = dataItem11.byId.get(itemData2);
            }
            baseInfCache9 = this._baseInfCache = (cast item20._itemData);
        } else {
            baseInfCache9 = this._baseInfCache;
        }
        cd3._setF(689963008, cast(baseInfCache9.props.lock, Float) * cd2.baseFps, false);
        var audioRecv1 = this._level.lAudio;
        var loader1: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv1.playEventAt((cast loader1.loadCache("sfx/active/active_owl_shot.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
        return;
    };
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_owl_pop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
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

    public override function onBuff(buffItem: tool.InventItem): Void {
        var buffedInfCache: Rows.ItemRow2;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var itemData: Rows.ItemRow2;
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
        var buffedInfCache2: Rows.ItemRow2;
        var item8: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var itemData4: Rows.ItemRow2;
        var item10: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var itemData5: Rows.ItemRow2;
        var item11: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var itemData6: Rows.ItemRow2;
        var commonProps5: Rows.ItemRowCommonProps;
        var item12: Rows.ItemRow2;
        var buffedInfCache3: Rows.ItemRow2;
        var item13: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var itemData7: Rows.ItemRow2;
        var commonProps6: Rows.ItemRowCommonProps;
        var item14: Rows.ItemRow2;
        var item15: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var itemData8: Rows.ItemRow2;
        var item16: tool.InventItem;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var itemData9: Rows.ItemRow2;
        var commonProps7: Rows.ItemRowCommonProps;
        var item17: Rows.ItemRow2;
        var item18: tool.InventItem;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var itemData10: Rows.ItemRow2;
        super.onBuff(buffItem);
        this._level.fx.smallIceExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16754176);
        var value: Null<Float> = 0.15;
        var value2: Null<Float> = 0.1;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(16754176, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        var shoot: OldSkill = this.shoot;
        if (this._buffedInfCache != null) {
            buffedInfCache = this._buffedInfCache;
        } else {
            if (this._baseInfCache == null) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam352):
                            enumParam = enumParam352;
                        case Active(enumParam353):
                            enumParam = enumParam353;
                        case Talisman(enumParam354):
                            enumParam = enumParam354;
                        case BagItem(enumParam355):
                            enumParam = enumParam355;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam356):
                            enumParam = enumParam356;
                        case PreciousLoot(enumParam357):
                            enumParam = enumParam357;
                        case Meta(enumParam358):
                            enumParam = enumParam358;
                        case Perk(enumParam359):
                            enumParam = enumParam359;
                        case Skin(enumParam360):
                            enumParam = enumParam360;
                        case Head(enumParam361):
                            enumParam = enumParam361;
                        case Aspect(enumParam362):
                            enumParam = enumParam362;
                        case BossRushStatueUnlock(enumParam363):
                            enumParam = enumParam363;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
                this._baseInfCache = itemData;
            } else {
                itemData = this._baseInfCache;
            }
            var commonProps2: Rows.ItemRowCommonProps = itemData.commonProps;
            var item4: Rows.ItemRow2 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
            if (item4 == null) {
                if (this._baseInfCache == null) {
                    item5 = this.item;
                    if (item5._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item5.kind;
                        switch (kind3) {
                            case Weapon(enumParam364):
                                enumParam = enumParam364;
                            case Active(enumParam365):
                                enumParam = enumParam365;
                            case Talisman(enumParam366):
                                enumParam = enumParam366;
                            case BagItem(enumParam367):
                                enumParam = enumParam367;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam368):
                                enumParam = enumParam368;
                            case PreciousLoot(enumParam369):
                                enumParam = enumParam369;
                            case Meta(enumParam370):
                                enumParam = enumParam370;
                            case Perk(enumParam371):
                                enumParam = enumParam371;
                            case Skin(enumParam372):
                                enumParam = enumParam372;
                            case Head(enumParam373):
                                enumParam = enumParam373;
                            case Aspect(enumParam374):
                                enumParam = enumParam374;
                            case BossRushStatueUnlock(enumParam375):
                                enumParam = enumParam375;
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
                            case Weapon(enumParam376):
                                enumParam = enumParam376;
                            case Active(enumParam377):
                                enumParam = enumParam377;
                            case Talisman(enumParam378):
                                enumParam = enumParam378;
                            case BagItem(enumParam379):
                                enumParam = enumParam379;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam380):
                                enumParam = enumParam380;
                            case PreciousLoot(enumParam381):
                                enumParam = enumParam381;
                            case Meta(enumParam382):
                                enumParam = enumParam382;
                            case Perk(enumParam383):
                                enumParam = enumParam383;
                            case Skin(enumParam384):
                                enumParam = enumParam384;
                            case Head(enumParam385):
                                enumParam = enumParam385;
                            case Aspect(enumParam386):
                                enumParam = enumParam386;
                            case BossRushStatueUnlock(enumParam387):
                                enumParam = enumParam387;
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
        var propsEffectCharge: Null<Float> = buffedInfCache.props.effectCharge;
        if (this._buffedInfCache != null) {
            buffedInfCache2 = this._buffedInfCache;
        } else {
            if (this._baseInfCache == null) {
                item8 = this.item;
                if (item8._itemData == null) {
                    dataItem4 = Data.item;
                    kind5 = item8.kind;
                    switch (kind5) {
                        case Weapon(enumParam388):
                            enumParam = enumParam388;
                        case Active(enumParam389):
                            enumParam = enumParam389;
                        case Talisman(enumParam390):
                            enumParam = enumParam390;
                        case BagItem(enumParam391):
                            enumParam = enumParam391;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam392):
                            enumParam = enumParam392;
                        case PreciousLoot(enumParam393):
                            enumParam = enumParam393;
                        case Meta(enumParam394):
                            enumParam = enumParam394;
                        case Perk(enumParam395):
                            enumParam = enumParam395;
                        case Skin(enumParam396):
                            enumParam = enumParam396;
                        case Head(enumParam397):
                            enumParam = enumParam397;
                        case Aspect(enumParam398):
                            enumParam = enumParam398;
                        case BossRushStatueUnlock(enumParam399):
                            enumParam = enumParam399;
                    }
                    item8._itemData = dataItem4.byId.get(enumParam);
                }
                itemData4 = (cast item8._itemData);
                this._baseInfCache = itemData4;
            } else {
                itemData4 = this._baseInfCache;
            }
            var commonProps4: Rows.ItemRowCommonProps = itemData4.commonProps;
            var item9: Rows.ItemRow2 = (cast ((cast commonProps4 : Data.Item_commonProps).item));
            if (item9 == null) {
                if (this._baseInfCache == null) {
                    item10 = this.item;
                    if (item10._itemData == null) {
                        dataItem5 = Data.item;
                        kind6 = item10.kind;
                        switch (kind6) {
                            case Weapon(enumParam400):
                                enumParam = enumParam400;
                            case Active(enumParam401):
                                enumParam = enumParam401;
                            case Talisman(enumParam402):
                                enumParam = enumParam402;
                            case BagItem(enumParam403):
                                enumParam = enumParam403;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam404):
                                enumParam = enumParam404;
                            case PreciousLoot(enumParam405):
                                enumParam = enumParam405;
                            case Meta(enumParam406):
                                enumParam = enumParam406;
                            case Perk(enumParam407):
                                enumParam = enumParam407;
                            case Skin(enumParam408):
                                enumParam = enumParam408;
                            case Head(enumParam409):
                                enumParam = enumParam409;
                            case Aspect(enumParam410):
                                enumParam = enumParam410;
                            case BossRushStatueUnlock(enumParam411):
                                enumParam = enumParam411;
                        }
                        item10._itemData = dataItem5.byId.get(enumParam);
                    }
                    itemData5 = (cast item10._itemData);
                    this._baseInfCache = itemData5;
                    buffedInfCache2 = itemData5;
                } else {
                    buffedInfCache2 = this._baseInfCache;
                }
            } else {
                if (this._baseInfCache == null) {
                    item11 = this.item;
                    if (item11._itemData == null) {
                        dataItem6 = Data.item;
                        kind7 = item11.kind;
                        switch (kind7) {
                            case Weapon(enumParam412):
                                enumParam = enumParam412;
                            case Active(enumParam413):
                                enumParam = enumParam413;
                            case Talisman(enumParam414):
                                enumParam = enumParam414;
                            case BagItem(enumParam415):
                                enumParam = enumParam415;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam416):
                                enumParam = enumParam416;
                            case PreciousLoot(enumParam417):
                                enumParam = enumParam417;
                            case Meta(enumParam418):
                                enumParam = enumParam418;
                            case Perk(enumParam419):
                                enumParam = enumParam419;
                            case Skin(enumParam420):
                                enumParam = enumParam420;
                            case Head(enumParam421):
                                enumParam = enumParam421;
                            case Aspect(enumParam422):
                                enumParam = enumParam422;
                            case BossRushStatueUnlock(enumParam423):
                                enumParam = enumParam423;
                        }
                        item11._itemData = dataItem6.byId.get(enumParam);
                    }
                    itemData6 = (cast item11._itemData);
                    this._baseInfCache = itemData6;
                } else {
                    itemData6 = this._baseInfCache;
                }
                commonProps5 = itemData6.commonProps;
                item12 = (cast ((cast commonProps5 : Data.Item_commonProps).item));
                this._buffedInfCache = item12;
                buffedInfCache2 = item12;
            }
        }
        shoot.setTimers(cast(propsEffectCharge, Float), cast(buffedInfCache2.props.effectCD, Float), null);
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            if (this._buffedInfCache != null) {
                buffedInfCache3 = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    item13 = this.item;
                    if (item13._itemData == null) {
                        dataItem7 = Data.item;
                        kind8 = item13.kind;
                        switch (kind8) {
                            case Weapon(enumParam424):
                                enumParam = enumParam424;
                            case Active(enumParam425):
                                enumParam = enumParam425;
                            case Talisman(enumParam426):
                                enumParam = enumParam426;
                            case BagItem(enumParam427):
                                enumParam = enumParam427;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam428):
                                enumParam = enumParam428;
                            case PreciousLoot(enumParam429):
                                enumParam = enumParam429;
                            case Meta(enumParam430):
                                enumParam = enumParam430;
                            case Perk(enumParam431):
                                enumParam = enumParam431;
                            case Skin(enumParam432):
                                enumParam = enumParam432;
                            case Head(enumParam433):
                                enumParam = enumParam433;
                            case Aspect(enumParam434):
                                enumParam = enumParam434;
                            case BossRushStatueUnlock(enumParam435):
                                enumParam = enumParam435;
                        }
                        item13._itemData = dataItem7.byId.get(enumParam);
                    }
                    itemData7 = (cast item13._itemData);
                    this._baseInfCache = itemData7;
                } else {
                    itemData7 = this._baseInfCache;
                }
                commonProps6 = itemData7.commonProps;
                item14 = (cast ((cast commonProps6 : Data.Item_commonProps).item));
                if (item14 == null) {
                    if (this._baseInfCache == null) {
                        item15 = this.item;
                        if (item15._itemData == null) {
                            dataItem8 = Data.item;
                            kind9 = item15.kind;
                            switch (kind9) {
                                case Weapon(enumParam436):
                                    enumParam = enumParam436;
                                case Active(enumParam437):
                                    enumParam = enumParam437;
                                case Talisman(enumParam438):
                                    enumParam = enumParam438;
                                case BagItem(enumParam439):
                                    enumParam = enumParam439;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam440):
                                    enumParam = enumParam440;
                                case PreciousLoot(enumParam441):
                                    enumParam = enumParam441;
                                case Meta(enumParam442):
                                    enumParam = enumParam442;
                                case Perk(enumParam443):
                                    enumParam = enumParam443;
                                case Skin(enumParam444):
                                    enumParam = enumParam444;
                                case Head(enumParam445):
                                    enumParam = enumParam445;
                                case Aspect(enumParam446):
                                    enumParam = enumParam446;
                                case BossRushStatueUnlock(enumParam447):
                                    enumParam = enumParam447;
                            }
                            item15._itemData = dataItem8.byId.get(enumParam);
                        }
                        itemData8 = (cast item15._itemData);
                        this._baseInfCache = itemData8;
                        buffedInfCache3 = itemData8;
                    } else {
                        buffedInfCache3 = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item16 = this.item;
                        if (item16._itemData == null) {
                            dataItem9 = Data.item;
                            kind10 = item16.kind;
                            switch (kind10) {
                                case Weapon(enumParam448):
                                    enumParam = enumParam448;
                                case Active(enumParam449):
                                    enumParam = enumParam449;
                                case Talisman(enumParam450):
                                    enumParam = enumParam450;
                                case BagItem(enumParam451):
                                    enumParam = enumParam451;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam452):
                                    enumParam = enumParam452;
                                case PreciousLoot(enumParam453):
                                    enumParam = enumParam453;
                                case Meta(enumParam454):
                                    enumParam = enumParam454;
                                case Perk(enumParam455):
                                    enumParam = enumParam455;
                                case Skin(enumParam456):
                                    enumParam = enumParam456;
                                case Head(enumParam457):
                                    enumParam = enumParam457;
                                case Aspect(enumParam458):
                                    enumParam = enumParam458;
                                case BossRushStatueUnlock(enumParam459):
                                    enumParam = enumParam459;
                            }
                            item16._itemData = dataItem9.byId.get(enumParam);
                        }
                        itemData9 = (cast item16._itemData);
                        this._baseInfCache = itemData9;
                    } else {
                        itemData9 = this._baseInfCache;
                    }
                    commonProps7 = itemData9.commonProps;
                    item17 = (cast ((cast commonProps7 : Data.Item_commonProps).item));
                    this._buffedInfCache = item17;
                    buffedInfCache3 = item17;
                }
            }
        } else {
            if (this._baseInfCache == null) {
                item18 = this.item;
                if (item18._itemData == null) {
                    dataItem10 = Data.item;
                    kind11 = item18.kind;
                    switch (kind11) {
                        case Weapon(enumParam460):
                            enumParam = enumParam460;
                        case Active(enumParam461):
                            enumParam = enumParam461;
                        case Talisman(enumParam462):
                            enumParam = enumParam462;
                        case BagItem(enumParam463):
                            enumParam = enumParam463;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam464):
                            enumParam = enumParam464;
                        case PreciousLoot(enumParam465):
                            enumParam = enumParam465;
                        case Meta(enumParam466):
                            enumParam = enumParam466;
                        case Perk(enumParam467):
                            enumParam = enumParam467;
                        case Skin(enumParam468):
                            enumParam = enumParam468;
                        case Head(enumParam469):
                            enumParam = enumParam469;
                        case Aspect(enumParam470):
                            enumParam = enumParam470;
                        case BossRushStatueUnlock(enumParam471):
                            enumParam = enumParam471;
                    }
                    item18._itemData = dataItem10.byId.get(enumParam);
                }
                itemData10 = (cast item18._itemData);
                this._baseInfCache = itemData10;
                buffedInfCache3 = itemData10;
            } else {
                buffedInfCache3 = this._baseInfCache;
            }
        }
        var propsFrict: Null<Float> = buffedInfCache3.props.frict;
        this.frict = cast(propsFrict, Float);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_owl_use.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
    }

    public override function onDebuff(buffItem: tool.InventItem): Void {
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var buffedInfCache: Rows.ItemRow2;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var itemData3: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item6: Rows.ItemRow2;
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var itemData4: Rows.ItemRow2;
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var itemData5: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item9: Rows.ItemRow2;
        var item10: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var itemData6: Rows.ItemRow2;
        super.onDebuff(buffItem);
        var shoot: OldSkill = this.shoot;
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam193):
                        enumParam = enumParam193;
                    case Active(enumParam194):
                        enumParam = enumParam194;
                    case Talisman(enumParam195):
                        enumParam = enumParam195;
                    case BagItem(enumParam196):
                        enumParam = enumParam196;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam197):
                        enumParam = enumParam197;
                    case PreciousLoot(enumParam198):
                        enumParam = enumParam198;
                    case Meta(enumParam199):
                        enumParam = enumParam199;
                    case Perk(enumParam200):
                        enumParam = enumParam200;
                    case Skin(enumParam201):
                        enumParam = enumParam201;
                    case Head(enumParam202):
                        enumParam = enumParam202;
                    case Aspect(enumParam203):
                        enumParam = enumParam203;
                    case BossRushStatueUnlock(enumParam204):
                        enumParam = enumParam204;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsEffectCharge: Null<Float> = itemData.props.effectCharge;
        if (this._baseInfCache == null) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam205):
                        enumParam = enumParam205;
                    case Active(enumParam206):
                        enumParam = enumParam206;
                    case Talisman(enumParam207):
                        enumParam = enumParam207;
                    case BagItem(enumParam208):
                        enumParam = enumParam208;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam209):
                        enumParam = enumParam209;
                    case PreciousLoot(enumParam210):
                        enumParam = enumParam210;
                    case Meta(enumParam211):
                        enumParam = enumParam211;
                    case Perk(enumParam212):
                        enumParam = enumParam212;
                    case Skin(enumParam213):
                        enumParam = enumParam213;
                    case Head(enumParam214):
                        enumParam = enumParam214;
                    case Aspect(enumParam215):
                        enumParam = enumParam215;
                    case BossRushStatueUnlock(enumParam216):
                        enumParam = enumParam216;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
            this._baseInfCache = itemData2;
        } else {
            itemData2 = this._baseInfCache;
        }
        shoot.setTimers(cast(propsEffectCharge, Float), cast(itemData2.props.effectCD, Float), null);
        this._level.fx.smallIceExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            if (this._buffedInfCache != null) {
                buffedInfCache = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    item5 = this.item;
                    if (item5._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = item5.kind;
                        switch (kind4) {
                            case Weapon(enumParam217):
                                enumParam = enumParam217;
                            case Active(enumParam218):
                                enumParam = enumParam218;
                            case Talisman(enumParam219):
                                enumParam = enumParam219;
                            case BagItem(enumParam220):
                                enumParam = enumParam220;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam221):
                                enumParam = enumParam221;
                            case PreciousLoot(enumParam222):
                                enumParam = enumParam222;
                            case Meta(enumParam223):
                                enumParam = enumParam223;
                            case Perk(enumParam224):
                                enumParam = enumParam224;
                            case Skin(enumParam225):
                                enumParam = enumParam225;
                            case Head(enumParam226):
                                enumParam = enumParam226;
                            case Aspect(enumParam227):
                                enumParam = enumParam227;
                            case BossRushStatueUnlock(enumParam228):
                                enumParam = enumParam228;
                        }
                        item5._itemData = dataItem3.byId.get(enumParam);
                    }
                    itemData3 = (cast item5._itemData);
                    this._baseInfCache = itemData3;
                } else {
                    itemData3 = this._baseInfCache;
                }
                commonProps2 = itemData3.commonProps;
                item6 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                if (item6 == null) {
                    if (this._baseInfCache == null) {
                        item7 = this.item;
                        if (item7._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = item7.kind;
                            switch (kind5) {
                                case Weapon(enumParam229):
                                    enumParam = enumParam229;
                                case Active(enumParam230):
                                    enumParam = enumParam230;
                                case Talisman(enumParam231):
                                    enumParam = enumParam231;
                                case BagItem(enumParam232):
                                    enumParam = enumParam232;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam233):
                                    enumParam = enumParam233;
                                case PreciousLoot(enumParam234):
                                    enumParam = enumParam234;
                                case Meta(enumParam235):
                                    enumParam = enumParam235;
                                case Perk(enumParam236):
                                    enumParam = enumParam236;
                                case Skin(enumParam237):
                                    enumParam = enumParam237;
                                case Head(enumParam238):
                                    enumParam = enumParam238;
                                case Aspect(enumParam239):
                                    enumParam = enumParam239;
                                case BossRushStatueUnlock(enumParam240):
                                    enumParam = enumParam240;
                            }
                            item7._itemData = dataItem4.byId.get(enumParam);
                        }
                        itemData4 = (cast item7._itemData);
                        this._baseInfCache = itemData4;
                        buffedInfCache = itemData4;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item8 = this.item;
                        if (item8._itemData == null) {
                            dataItem5 = Data.item;
                            kind6 = item8.kind;
                            switch (kind6) {
                                case Weapon(enumParam241):
                                    enumParam = enumParam241;
                                case Active(enumParam242):
                                    enumParam = enumParam242;
                                case Talisman(enumParam243):
                                    enumParam = enumParam243;
                                case BagItem(enumParam244):
                                    enumParam = enumParam244;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam245):
                                    enumParam = enumParam245;
                                case PreciousLoot(enumParam246):
                                    enumParam = enumParam246;
                                case Meta(enumParam247):
                                    enumParam = enumParam247;
                                case Perk(enumParam248):
                                    enumParam = enumParam248;
                                case Skin(enumParam249):
                                    enumParam = enumParam249;
                                case Head(enumParam250):
                                    enumParam = enumParam250;
                                case Aspect(enumParam251):
                                    enumParam = enumParam251;
                                case BossRushStatueUnlock(enumParam252):
                                    enumParam = enumParam252;
                            }
                            item8._itemData = dataItem5.byId.get(enumParam);
                        }
                        itemData5 = (cast item8._itemData);
                        this._baseInfCache = itemData5;
                    } else {
                        itemData5 = this._baseInfCache;
                    }
                    commonProps3 = itemData5.commonProps;
                    item9 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
                    this._buffedInfCache = item9;
                    buffedInfCache = item9;
                }
            }
        } else {
            if (this._baseInfCache == null) {
                item10 = this.item;
                if (item10._itemData == null) {
                    dataItem6 = Data.item;
                    kind7 = item10.kind;
                    switch (kind7) {
                        case Weapon(enumParam253):
                            enumParam = enumParam253;
                        case Active(enumParam254):
                            enumParam = enumParam254;
                        case Talisman(enumParam255):
                            enumParam = enumParam255;
                        case BagItem(enumParam256):
                            enumParam = enumParam256;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam257):
                            enumParam = enumParam257;
                        case PreciousLoot(enumParam258):
                            enumParam = enumParam258;
                        case Meta(enumParam259):
                            enumParam = enumParam259;
                        case Perk(enumParam260):
                            enumParam = enumParam260;
                        case Skin(enumParam261):
                            enumParam = enumParam261;
                        case Head(enumParam262):
                            enumParam = enumParam262;
                        case Aspect(enumParam263):
                            enumParam = enumParam263;
                        case BossRushStatueUnlock(enumParam264):
                            enumParam = enumParam264;
                    }
                    item10._itemData = dataItem6.byId.get(enumParam);
                }
                itemData6 = (cast item10._itemData);
                this._baseInfCache = itemData6;
                buffedInfCache = itemData6;
            } else {
                buffedInfCache = this._baseInfCache;
            }
        }
        var propsFrict: Null<Float> = buffedInfCache.props.frict;
        this.frict = cast(propsFrict, Float);
    }

    public override function postUpdate(): Void {
        var flag: Bool;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        super.postUpdate();
        var levelMap: LevelMap;
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var flag2: Bool;
        if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
            if (levelMap.hasCollEq(cx2, cy2, 225, 1)) {
                var flag3: Bool;
                if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
                    if (levelMap.collisions[cx2 + cy2 * levelMap.wid] & 8 != 0) {
                        if (levelMap.hasColl(cx2, cy2 + 1)) {
                            var rpAbove = cy2 - 1;
                            flag3 = cx2 >= 0 && cx2 < levelMap.wid && rpAbove >= 0 && rpAbove < levelMap.hei && levelMap.collisions[cx2 + rpAbove * levelMap.wid] & 512 != 0;
                        } else {
                            flag3 = true;
                        }
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = false;
                }
                flag2 = !flag3;
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        var flag4: Bool;
        if (!flag2) {
            var levelMap2: LevelMap;
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            var cx3: Int = this.cx;
            var n: Int = this.cy - 1;
            if (cx3 >= 0 && cx3 < levelMap2.wid && n >= 0 && n < levelMap2.hei) {
                if (levelMap2.hasCollEq(cx3, n, 225, 1)) {
                    var flag5: Bool;
                    if (cx3 >= 0 && cx3 < levelMap2.wid && n >= 0 && n < levelMap2.hei) {
                        if (levelMap2.collisions[cx3 + n * levelMap2.wid] & 8 != 0) {
                            if (levelMap2.hasColl(cx3, n + 1)) {
                                var rpAbove2 = n - 1;
                                flag5 = cx3 >= 0 && cx3 < levelMap2.wid && rpAbove2 >= 0 && rpAbove2 < levelMap2.hei && levelMap2.collisions[cx3 + rpAbove2 * levelMap2.wid] & 512 != 0;
                            } else {
                                flag5 = true;
                            }
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = false;
                    }
                    flag4 = !flag5;
                } else {
                    flag4 = false;
                }
            } else {
                flag4 = false;
            }
        } else {
            flag4 = true;
        }
        var flag6: Bool;
        if (!flag4) {
            var levelMap3: LevelMap;
            if (this._level == null) {
                levelMap3 = null;
            } else {
                levelMap3 = this._level.map;
            }
            var cx4: Int = this.cx;
            var n2: Int = this.cy - 2;
            if (cx4 >= 0 && cx4 < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                if (levelMap3.hasCollEq(cx4, n2, 225, 1)) {
                    var flag7: Bool;
                    if (cx4 >= 0 && cx4 < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                        if (levelMap3.collisions[cx4 + n2 * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(cx4, n2 + 1)) {
                                var rpAbove3 = n2 - 1;
                                flag7 = cx4 >= 0 && cx4 < levelMap3.wid && rpAbove3 >= 0 && rpAbove3 < levelMap3.hei && levelMap3.collisions[cx4 + rpAbove3 * levelMap3.wid] & 512 != 0;
                            } else {
                                flag7 = true;
                            }
                        } else {
                            flag7 = false;
                        }
                    } else {
                        flag7 = false;
                    }
                    flag6 = !flag7;
                } else {
                    flag6 = false;
                }
            } else {
                flag6 = false;
            }
        } else {
            flag6 = true;
        }
        if (flag6) {
            if (!this.onFront) {
                this.onFront = true;
                super.setDepth(Const.DP_FOREGROUND);
            }
        } else {
            if (this.onFront) {
                this.onFront = false;
                super.setDepth(Const.DP_ROOM_MAIN_BACK);
            }
        }
        var anim: AnimManager = this.spr.get_anim();
        {
            var value: Float = (this.cx + this.xr) * 24.0;
            var value2: Float = (this.cy + this.yr) * 24.0;
            var tx: Float = this.tx;
            var ty: Float = this.ty;
            var speed: Float = (Math.sqrt((value - tx) * (value - tx) + (value2 - ty) * (value2 - ty)) >= 40.0 ? 0.8 : 0.25);
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = speed;
            }
        }
        var spr2: HSprite = this.spr;
        spr2.y -= this.hei * 0.5;
        {
            var spr3: HSprite = this.spr;
            var x: Float = spr3.x + Math.cos(pr.Game.ME.ftime * 0.031) * 2.0;
            spr3.x = x;
        }
        {
            var spr4: HSprite = this.spr;
            var rpY2 = spr4.y + Math.sin(pr.Game.ME.ftime * 0.041) * 2.0;
            spr4.y = rpY2;
        }
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            if (!this.cd._hasSetF(-1910505472, 0.03 * this.cd.baseFps, false)) {
                this._level.fx.buffedOwl(this, 44799);
            }
            if (!this.cd._hasSetF(597688320, 0.06 * this.cd.baseFps, false)) {
                tool.OnionSkin.fromEntity(this, null, 44799, 0.4);
            }
            var ty = this.dx + this.bdx;
            var flag8: Bool;
            if (!((ty < 0.0 ? -ty : ty) >= 0.1)) {
                var speed = this.dy + this.bdy;
                flag8 = (speed < 0.0 ? -speed : speed) >= 0.1;
            } else {
                flag8 = true;
            }
            if (flag8) {
                this._level.fx.tailLine(this, 44799, 0.5, 2.0, 1.0, cast 0, this.hei * 0.5);
            }
        } else {
            this._level.fx.tailLine(this, this.color, 0.2, 1.0, 1.0, cast 0, this.hei * 0.5);
        }
    }

    public override function onHeroTeleport(): Void {
        super.onHeroTeleport();
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function initTarget(): Void {
        var probeFlag: Bool = false;
        var omitted: Null<Int> = null;
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var props: Rows.ItemRowProps;
        var flag: Bool;
        var flag2: Bool;
        var levelMap: LevelMap;
        var flag3: Bool;
        var levelMap2: LevelMap;
        var flag4: Bool;
        var levelMap3: LevelMap;
        var flag5: Bool;
        var levelMap4: LevelMap;
        var flag6: Bool;
        var n: Int;
        var levelMap5: LevelMap;
        var flag7: Bool;
        var levelMap6: LevelMap;
        var flag8: Bool;
        var levelMap7: LevelMap;
        var wid9: Int;
        var n2: Int;
        var flag9: Bool;
        var fastSpots3: Array<SpotFlags>;
        var fastSpot: SpotFlags;
        var n3: Int;
        var flag10: Bool;
        var n4: Int;
        var n5: Int;
        var n6: Int;
        var n7: Int;
        var flag11: Bool;
        var n8: Int;
        var n9: Int;
        var n10: Int;
        var n11: Int;
        var n12: Int;
        var n13: Int;
        var n14: Int;
        var n15: Int;
        var flag12: Bool;
        var n16: Int;
        var levelMap8: LevelMap;
        var wid4: Int;
        var flag13: Bool;
        var wid10: Int;
        var levelMap9: LevelMap;
        var flag14: Bool;
        var levelMap10: LevelMap;
        var omitted2: Int;
        var wid11: Int;
        var n18: Int;
        var flag15: Bool;
        var fastSpots4: Array<SpotFlags>;
        var fastSpot2: SpotFlags;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var levelMap11: LevelMap;
        var wid12: Int;
        var flag16: Bool;
        var wid13: Int;
        var levelMap12: LevelMap;
        var flag17: Bool;
        var levelMap13: LevelMap;
        var omitted3: Int;
        var wid14: Int;
        var n22: Int;
        var flag18: Bool;
        var fastSpots5: Array<SpotFlags>;
        var fastSpot3: SpotFlags;
        var n23: Int;
        var n24: Int;
        var n25: Int;
        var n26: Int;
        var n27: Int;
        var n28: Int;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var n29: Int;
        var n30: Int;
        var n31: Int;
        var n32: Int;
        var flag19: Bool;
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var n36: Int;
        var n37: Int;
        var n38: Int;
        var n39: Int;
        var n40: Int;
        var flag20: Bool;
        var n41: Int;
        var n42: Int;
        var n43: Int;
        var n44: Int;
        var e1Cd4: tool.Cooldown;
        var e1Cd2: tool.Cooldown;
        var value: Float;
        var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
        var flag21: Bool;
        var e1Cd5: tool.Cooldown;
        var uid: Int;
        var n45: Int;
        var e1Cd3: tool.Cooldown;
        super.initTarget();
        var secondChoice: Entity = null;
        var parent2: Entity = this.parent;
        var e: tool.Team.TeamIterator;
        if (parent2._team == null) {
            e = null;
        } else {
            var team: tool.Team = parent2._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.life > 0 && !e1.destroyed && Std.is(e1, en.Mob) && e1.canBeHitBy(this.parent)) {
                if (e1.affects[28].length <= 0) {
                    if (e1.affects[76].length <= 0) {
                        var parent3: Entity;
                        parent3 = this.parent;
                        var value2: Float;
                        if (e1 == null) {
                            value2 = 99999.0;
                        } else {
                            var value3: Float;
                            if (e1 == null) {
                                value3 = 99999.0;
                            } else {
                                var e1Xr: Float;
                                e1Xr = e1.xr;
                                var value4: Float;
                                value4 = (parent3.cx + parent3.xr) - (e1.cx + e1.xr);
                                var value5: Float;
                                value5 = (parent3.cy + parent3.yr) - 0.020833333333333332 * parent3.hei;
                                var value6: Float;
                                value6 = (e1.cy + e1.yr) - 0.020833333333333332 * e1.hei;
                                value3 = value4 * value4 + (value5 - value6) * (value5 - value6);
                            }
                            value2 = Math.sqrt(value3);
                        }
                        if (this._baseInfCache == null) {
                            var item: tool.InventItem;
                            item = this.item;
                            if (item._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem = Data.item;
                                switch (item.kind) {
                                    case Weapon(enumParam821):
                                        enumParam = enumParam821;
                                    case Active(enumParam822):
                                        enumParam = enumParam822;
                                    case Talisman(enumParam823):
                                        enumParam = enumParam823;
                                    case BagItem(enumParam824):
                                        enumParam = enumParam824;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam825):
                                        enumParam = enumParam825;
                                    case PreciousLoot(enumParam826):
                                        enumParam = enumParam826;
                                    case Meta(enumParam827):
                                        enumParam = enumParam827;
                                    case Perk(enumParam828):
                                        enumParam = enumParam828;
                                    case Skin(enumParam829):
                                        enumParam = enumParam829;
                                    case Head(enumParam830):
                                        enumParam = enumParam830;
                                    case Aspect(enumParam831):
                                        enumParam = enumParam831;
                                    case BossRushStatueUnlock(enumParam832):
                                        enumParam = enumParam832;
                                }
                                item._itemData = dataItem.byId.get(enumParam);
                            }
                            itemData = (cast item._itemData);
                            this._baseInfCache = itemData;
                        } else {
                            itemData = this._baseInfCache;
                        }
                        props = itemData.props;
                        flag = value2 <= cast(itemData.props.range, Float);
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag) {
                var parent4: Entity = this.parent;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    flag2 = false;
                } else {
                    if (parent4._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = parent4._level.map;
                    }
                    var e1Cx3: Int = e1.cx;
                    var e1Cy3: Int = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy3 >= 0 && e1Cy3 < levelMap.hei) {
                        flag2 = levelMap.collisions[e1Cx3 + e1Cy3 * levelMap.wid] & 1 != 0;
                    } else {
                        flag2 = true;
                    }
                }
                if (flag2) {
                    flag3 = parent4.sightCheckCase((e1.cx - 1), e1.cy, (null : Null<Int>)) || parent4.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var n46: Int = Std.int((parent4.cx + parent4.xr) * 24.0 / 24.0);
                    var n47: Int = Std.int((((parent4.cy + parent4.yr) * 24.0) - parent4.hei * 0.5) / 24.0);
                    var n48: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                    var n49: Int = Std.int((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) / 24.0);
                    if (omitted != null) {
                        var n50: Int = n46;
                        var n51: Int = n47;
                        var n52: Int = n48;
                        var n17: Int = n49;
                        if (parent4._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = parent4._level.map;
                        }
                        if (!(n46 >= 0 && n46 < levelMap2.wid && n47 >= 0 && n47 < levelMap2.hei) || (n46 >= 0 && n46 < levelMap2.wid && n47 >= 0 && n47 < levelMap2.hei ? levelMap2.collisions[n46 + n47 * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[n46 + n47 * levelMap2.wid] & 4 == 0) {
                            if (probeFlag) {
                                if (parent4._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = parent4._level.map;
                                }
                                if (n46 >= 0 && n46 < levelMap3.wid && n47 >= 0 && n47 < levelMap3.hei) {
                                    if (levelMap3.collisions[n46 + n47 * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(n46, n47 + 1)) {
                                            var rtIndex = n47 - 1;
                                            flag5 = n46 >= 0 && n46 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n46 + (rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            flag5 = true;
                                        }
                                    } else {
                                        flag5 = false;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = true;
                        }
                        if (!flag5) {
                            if (parent4._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = parent4._level.map;
                            }
                            var omitted4: Int = cast(omitted, Int);
                            var n53: Int = n46 + n47 * levelMap4.wid;
                            if (n53 >= levelMap4.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot4: SpotFlags = levelMap4.fastSpots[n53];
                                if (fastSpot4 != null && (omitted4 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << omitted4 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        if (flag6) {
                            if (parent4._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = parent4._level.map;
                            }
                            if (!(n48 >= 0 && n48 < levelMap5.wid && n49 >= 0 && n49 < levelMap5.hei) || (n48 >= 0 && n48 < levelMap5.wid && n49 >= 0 && n49 < levelMap5.hei ? levelMap5.collisions[n48 + n49 * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[n48 + n49 * levelMap5.wid] & 4 == 0) {
                                if (probeFlag) {
                                    if (parent4._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = parent4._level.map;
                                    }
                                    if (n48 >= 0 && n48 < levelMap6.wid && n49 >= 0 && n49 < levelMap6.hei) {
                                        if (levelMap6.collisions[n48 + n49 * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(n48, n49 + 1)) {
                                                var rtIndex = n49 - 1;
                                                flag8 = n48 >= 0 && n48 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n48 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag8 = true;
                                            }
                                        } else {
                                            flag8 = false;
                                        }
                                    } else {
                                        flag8 = false;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = true;
                            }
                            if (!flag8) {
                                if (parent4._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = parent4._level.map;
                                }
                                var omitted5: Int = cast(omitted, Int);
                                n2 = n48 + n49 * levelMap7.wid;
                                if (n2 >= levelMap7.fastSpots.length) {
                                    flag9 = false;
                                } else {
                                    fastSpot = levelMap7.fastSpots[n2];
                                    if (fastSpot != null && (omitted5 > 31 ? fastSpot.high : fastSpot.low) & 1 << omitted5 != 0) { flag9 = true; } else { flag9 = false; }
                                }
                            } else {
                                flag9 = true;
                            }
                            flag10 = !flag9;
                        } else {
                            flag10 = true;
                        }
                        if (flag10) {
                            flag3 = false;
                        } else {
                            n4 = n49 - n47;
                            n5 = n48 - n46;
                            if (n4 < 0) {
                                n6 = -n4;
                            } else {
                                n6 = n4;
                            }
                            n7 = (n5 < 0 ? -n5 : n5);
                            flag11 = n6 > n7;
                            if (flag11) {
                                n50 = n47;
                                n51 = n46;
                                n52 = n49;
                                n17 = n48;
                            }
                            if (n52 < n50) {
                                n8 = n50;
                                n50 = n52;
                                n52 = n8;
                                n9 = n51;
                                n51 = n17;
                                n17 = n9;
                            }
                            n10 = n52 - n50;
                            n11 = n17 - n51;
                            n12 = Math.floor(cast((n11 < 0 ? -n11 : n11), Int));
                            n13 = Math.floor(n10 / 2.0);
                            n14 = n51;
                            n15 = (n51 < n17 ? 1 : -1);
                            flag12 = true;
                            if (flag11) {
                                for (i in n50...(n52 + 1)) {
                                    if (parent4._level == null) {
                                        levelMap8 = null;
                                    } else {
                                        levelMap8 = parent4._level.map;
                                    }
                                    if (!(n14 >= 0 && n14 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n14 >= 0 && n14 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n14 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n14 + i * levelMap8.wid] & 4 == 0) {
                                        if (probeFlag) {
                                            if (parent4._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = parent4._level.map;
                                            }
                                            if (n14 >= 0 && n14 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[n14 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(n14, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag14 = n14 >= 0 && n14 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n14 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag14 = true;
                                                    }
                                                } else {
                                                    flag14 = false;
                                                }
                                            } else {
                                                flag14 = false;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    if (!flag14) {
                                        if (parent4._level == null) {
                                            levelMap10 = null;
                                        } else {
                                            levelMap10 = parent4._level.map;
                                        }
                                        omitted2 = cast(omitted, Int);
                                        n18 = n14 + i * levelMap10.wid;
                                        if (n18 >= levelMap10.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            fastSpot2 = levelMap10.fastSpots[n18];
                                            if (fastSpot2 != null && (omitted2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << omitted2 != 0) { flag15 = true; } else { flag15 = false; }
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag12 = false;
                                        break;
                                    }
                                    n20 = n13 - n12;
                                    n13 = n20;
                                    if (n20 < 0) {
                                        n14 += n15;
                                        n13 += n10;
                                    }
                                }
                            } else {
                                for (i2 in n50...(n52 + 1)) {
                                    if (parent4._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = parent4._level.map;
                                    }
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n14 >= 0 && n14 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n14 >= 0 && n14 < levelMap11.hei ? levelMap11.collisions[i2 + n14 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n14 * levelMap11.wid] & 4 == 0) {
                                        if (probeFlag) {
                                            if (parent4._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = parent4._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n14 >= 0 && n14 < levelMap12.hei) {
                                                if (levelMap12.collisions[i2 + n14 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n14 + 1)) {
                                                        var rtIndex = n14 - 1;
                                                        flag17 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag17 = true;
                                                    }
                                                } else {
                                                    flag17 = false;
                                                }
                                            } else {
                                                flag17 = false;
                                            }
                                        } else {
                                            flag17 = false;
                                        }
                                    } else {
                                        flag17 = true;
                                    }
                                    if (!flag17) {
                                        if (parent4._level == null) {
                                            levelMap13 = null;
                                        } else {
                                            levelMap13 = parent4._level.map;
                                        }
                                        omitted3 = cast(omitted, Int);
                                        n22 = i2 + n14 * levelMap13.wid;
                                        if (n22 >= levelMap13.fastSpots.length) {
                                            flag18 = false;
                                        } else {
                                            fastSpot3 = levelMap13.fastSpots[n22];
                                            if (fastSpot3 != null && (omitted3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << omitted3 != 0) { flag18 = true; } else { flag18 = false; }
                                        }
                                    } else {
                                        flag18 = true;
                                    }
                                    if (!flag18) {
                                        flag12 = false;
                                        break;
                                    }
                                    n24 = n13 - n12;
                                    n13 = n24;
                                    if (n24 < 0) {
                                        n14 += n15;
                                        n13 += n10;
                                    }
                                }
                            }
                            flag3 = flag12;
                        }
                    } else {
                        n25 = n46;
                        n26 = n47;
                        n27 = n48;
                        n28 = n49;
                        if (probeFlag) {
                            isPositionEmptyWithoutOneWay = parent4.isPositionEmptyWithoutOneWay;
                        } else {
                            isPositionEmptyWithoutOneWay = parent4.isPositionEmpty;
                        }
                        if (!(isPositionEmptyWithoutOneWay(n46, n47) && isPositionEmptyWithoutOneWay(n48, n49))) {
                            flag3 = false;
                        } else {
                            n29 = n49 - n47;
                            n30 = n48 - n46;
                            n31 = (n29 < 0 ? -n29 : n29);
                            n32 = (n30 < 0 ? -n30 : n30);
                            flag19 = n31 > n32;
                            if (flag19) {
                                n25 = n47;
                                n26 = n46;
                                n27 = n49;
                                n28 = n48;
                            }
                            if (n27 < n25) {
                                n33 = n25;
                                n25 = n27;
                                n27 = n33;
                                n34 = n26;
                                n26 = n28;
                                n28 = n34;
                            }
                            n35 = n27 - n25;
                            n36 = n28 - n26;
                            n37 = Math.floor(cast((n36 < 0 ? -n36 : n36), Int));
                            n38 = Math.floor(n35 / 2.0);
                            n39 = n26;
                            n40 = (n26 < n28 ? 1 : -1);
                            flag20 = true;
                            if (flag19) {
                                for (i3 in n25...(n27 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(n39, i3)) {
                                        flag20 = false;
                                        break;
                                    }
                                    n42 = n38 - n37;
                                    n38 = n42;
                                    if (n42 < 0) {
                                        n39 += n40;
                                        n38 += n35;
                                    }
                                }
                            } else {
                                for (i4 in n25...(n27 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n39)) {
                                        flag20 = false;
                                        break;
                                    }
                                    n44 = n38 - n37;
                                    n38 = n44;
                                    if (n44 < 0) {
                                        n39 += n40;
                                        n38 += n35;
                                    }
                                }
                            }
                            flag3 = flag20;
                        }
                    }
                }
            } else {
                flag3 = false;
            }
            if (flag3) {
                if (e1.cd.fastCheck.exists(-1908408320) && !e1.cd.fastCheck.exists(-1906311168 | (this.__uid & 2097151))) {
                    secondChoice = e1;
                } else {
                    this.target = e1;
                    e1Cd4 = e1.cd;
                    e1Cd2 = e1.cd;
                    value = 0.8 * e1.cd.baseFps;
                    fastCheck = e1Cd4.fastCheck;
                    if (e1Cd4.fastCheck.exists(-1908408320)) {
                        flag21 = true;
                    } else {
                        e1Cd4._setF(-1908408320, value, false);
                        flag21 = false;
                    }
                    if (!flag21) {
                        e1Cd5 = e1.cd;
                        uid = this.__uid;
                        n45 = -1906311168 | (this.__uid & 2097151);
                        e1Cd3 = e1.cd;
                        e1Cd5._setF(n45, 0.8 * e1.cd.baseFps, false);
                    }
                    break;
                }
            }
        }
        if (this.target == null && secondChoice != null) {
            this.target = secondChoice;
        }
    }

    public override function onParentAttackResultReceived(a: tool.atk.AttackData): Void {
        if (this.life <= 0 || this.destroyed || !Std.is(this.parent, en.Hero)) {
            return;
        }
        super.onParentAttackResultReceived(a);
        if (a.isSuccess()) {
            this.depop();
        }
    }

    public override function fixedUpdate(): Void {
        var itemData: Rows.ItemRow2;
        var flag: Bool;
        var levelMap: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var n: Int;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var n5: Int;
        var n6: Int;
        var n7: Int;
        var n8: Int;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag2: Bool;
        var levelMap4: LevelMap;
        var n9: Int;
        var n10: Int;
        var flag3: Bool;
        var spotFlags: SpotFlags;
        var n11: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag4: Bool;
        var levelMap7: LevelMap;
        var n12: Int;
        var n13: Int;
        var flag5: Bool;
        var spotFlags2: SpotFlags;
        var n14: Int;
        var flag6: Bool;
        var n15: Int;
        var n16: Int;
        var n17: Int;
        var n18: Int;
        var flag7: Bool;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var n22: Int;
        var n23: Int;
        var n24: Int;
        var n25: Int;
        var n26: Int;
        var flag8: Bool;
        var n27: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag9: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var list: Array<Int>;
        var n28: Int;
        var n29: Int;
        var n30: Int;
        var flag10: Bool;
        var levelMap10: LevelMap;
        var n31: Int;
        var wid4: Int;
        var n32: Int;
        var flag11: Bool;
        var fastSpots2: Array<SpotFlags>;
        var spotFlags3: SpotFlags;
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag12: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var list2: Array<Int>;
        var n36: Int;
        var n37: Int;
        var n38: Int;
        var flag13: Bool;
        var levelMap13: LevelMap;
        var n39: Int;
        var wid7: Int;
        var n40: Int;
        var flag14: Bool;
        var fastSpots3: Array<SpotFlags>;
        var spotFlags4: SpotFlags;
        var n41: Int;
        var n42: Int;
        var n43: Int;
        var n44: Int;
        var n45: Int;
        var n46: Int;
        var fn: ((Int, Int) -> Bool);
        var n47: Int;
        var n48: Int;
        var n49: Int;
        var n50: Int;
        var flag15: Bool;
        var n51: Int;
        var n52: Int;
        var n53: Int;
        var n54: Int;
        var n55: Int;
        var n56: Int;
        var n57: Int;
        var n58: Int;
        var flag16: Bool;
        var n59: Int;
        var flag17: Bool;
        var n60: Int;
        var n61: Int;
        var flag18: Bool;
        var n62: Int;
        var itemData2: Rows.ItemRow2;
        var buffedInfCache: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item6: Rows.ItemRow2;
        var itemData4: Rows.ItemRow2;
        var itemData5: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item9: Rows.ItemRow2;
        var itemData6: Rows.ItemRow2;
        var itemData7: Rows.ItemRow2;
        var buffedInfCache2: Rows.ItemRow2;
        var itemData8: Rows.ItemRow2;
        var commonProps4: Rows.ItemRowCommonProps;
        var item13: Rows.ItemRow2;
        var itemData9: Rows.ItemRow2;
        var itemData10: Rows.ItemRow2;
        var commonProps5: Rows.ItemRowCommonProps;
        var item16: Rows.ItemRow2;
        var itemData11: Rows.ItemRow2;
        var itemData12: Rows.ItemRow2;
        var flag19: Bool;
        var levelMap14: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var n63: Int;
        var n64: Int;
        var n65: Int;
        var n66: Int;
        var n67: Int;
        var n68: Int;
        var n69: Int;
        var n70: Int;
        var levelMap15: LevelMap;
        var levelMap16: LevelMap;
        var flag20: Bool;
        var levelMap17: LevelMap;
        var n71: Int;
        var n72: Int;
        var flag21: Bool;
        var spotFlags5: SpotFlags;
        var n73: Int;
        var levelMap18: LevelMap;
        var levelMap19: LevelMap;
        var flag22: Bool;
        var levelMap20: LevelMap;
        var n74: Int;
        var n75: Int;
        var flag23: Bool;
        var spotFlags6: SpotFlags;
        var n76: Int;
        var flag24: Bool;
        var n77: Int;
        var n78: Int;
        var n79: Int;
        var n80: Int;
        var flag25: Bool;
        var n81: Int;
        var n82: Int;
        var n83: Int;
        var n84: Int;
        var n85: Int;
        var n86: Int;
        var n87: Int;
        var n88: Int;
        var flag26: Bool;
        var n89: Int;
        var levelMap21: LevelMap;
        var wid8: Int;
        var flag27: Bool;
        var wid9: Int;
        var levelMap22: LevelMap;
        var list3: Array<Int>;
        var n90: Int;
        var n91: Int;
        var n92: Int;
        var flag28: Bool;
        var levelMap23: LevelMap;
        var n93: Int;
        var wid10: Int;
        var n94: Int;
        var flag29: Bool;
        var fastSpots4: Array<SpotFlags>;
        var spotFlags7: SpotFlags;
        var n95: Int;
        var n96: Int;
        var n97: Int;
        var levelMap24: LevelMap;
        var wid11: Int;
        var flag30: Bool;
        var wid12: Int;
        var levelMap25: LevelMap;
        var list4: Array<Int>;
        var n98: Int;
        var n99: Int;
        var n100: Int;
        var flag31: Bool;
        var levelMap26: LevelMap;
        var n101: Int;
        var wid13: Int;
        var n102: Int;
        var flag32: Bool;
        var fastSpots5: Array<SpotFlags>;
        var spotFlags8: SpotFlags;
        var n103: Int;
        var n104: Int;
        var n105: Int;
        var n106: Int;
        var n107: Int;
        var n108: Int;
        var fn2: ((Int, Int) -> Bool);
        var n109: Int;
        var n110: Int;
        var n111: Int;
        var n112: Int;
        var flag33: Bool;
        var n113: Int;
        var n114: Int;
        var n115: Int;
        var n116: Int;
        var n117: Int;
        var n118: Int;
        var n119: Int;
        var n120: Int;
        var flag34: Bool;
        var n121: Int;
        var flag35: Bool;
        var n122: Int;
        var n123: Int;
        var flag36: Bool;
        var n124: Int;
        super.fixedUpdate();
        var enumParam: String;
        var flag37: Bool;
        if (this.target != null) {
            var flag38: Bool;
            if (!this._level.game.hasCinematic()) {
                var parent2: Entity = this.parent;
                var target2: Entity = this.target;
                var value: Float;
                if (target2 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (target2 == null) {
                        value2 = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var value3: Float = parent2.cx + parent2.xr - (target2.cx + target2.xr);
                        var value4: Float = parent2.cy + parent2.yr - ctlHalf * parent2.hei - (target2.cy + target2.yr - ctlHalf * target2.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                if (this._baseInfCache == null) {
                    var item3: tool.InventItem = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind2: tool.InventItemKind = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam1985):
                                enumParam = enumParam1985;
                            case Active(enumParam1986):
                                enumParam = enumParam1986;
                            case Talisman(enumParam1987):
                                enumParam = enumParam1987;
                            case BagItem(enumParam1988):
                                enumParam = enumParam1988;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1989):
                                enumParam = enumParam1989;
                            case PreciousLoot(enumParam1990):
                                enumParam = enumParam1990;
                            case Meta(enumParam1991):
                                enumParam = enumParam1991;
                            case Perk(enumParam1992):
                                enumParam = enumParam1992;
                            case Skin(enumParam1993):
                                enumParam = enumParam1993;
                            case Head(enumParam1994):
                                enumParam = enumParam1994;
                            case Aspect(enumParam1995):
                                enumParam = enumParam1995;
                            case BossRushStatueUnlock(enumParam1996):
                                enumParam = enumParam1996;
                        }
                        item3._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = (cast item3._itemData);
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                flag38 = value > cast(itemData.props.range, Float) * 1.33;
            } else {
                flag38 = true;
            }
            if (!flag38) {
                var parent3: Entity = this.parent;
                var target3: Entity = this.target;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = parent3;
                var tr0_var13: Bool;
                if (Std.is(target3, en.inter.Door) || Std.is(target3, en.active.EtheralDoorSocle)) {
                    var tr0_var9: level.LevelMap;
                    if (parent3._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = parent3._level.map;
                    }
                    var tr0_eCx: Int = target3.cx;
                    var tr0_eCy: Int = target3.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                var tr0_var361_2: Bool;
                if (tr0_var13) {
                    tr0_var361_2 = parent3.sightCheckCase(target3.cx - 1, target3.cy, (null : Null<Int>)) || parent3.sightCheckCase(target3.cx + 1, target3.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((parent3.cx + parent3.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((target3.cx + target3.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((target3.cy + target3.yr) * 24.0 - target3.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        var tr0_var129: level.LevelMap;
                        if ((parent3 : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (parent3 : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var tr0_var16: level.LevelMap;
                                if ((parent3 : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (parent3 : Entity)._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            var tr0_var215: level.LevelMap;
                            if ((parent3 : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (parent3 : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            var tr0_var231: level.LevelMap;
                            if ((parent3 : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (parent3 : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var tr0_var35: level.LevelMap;
                                    if ((parent3 : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (parent3 : Entity)._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                var tr0_var322: level.LevelMap;
                                if ((parent3 : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (parent3 : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var364: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var397: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        var tr0_var451: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var480: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var516: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        var tr0_var573: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? parent3.isPositionEmptyWithoutOneWay : parent3.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
                flag37 = !tr0_var361_2;
            } else {
                flag37 = true;
            }
        } else {
            flag37 = false;
        }
        if (flag37) {
            this.target = null;
        }
        var flag39: Bool;
        if (this.target != null) {
            var target4: Entity = this.target;
            flag39 = !(target4.life > 0 && !target4.destroyed && Std.is(target4, en.Mob) && target4.canBeHitBy(this.parent) && target4.affects[28].length <= 0 && target4.affects[76].length <= 0);
        } else {
            flag39 = false;
        }
        if (flag39) {
            this.target = null;
        }
        if (this.target != null && this.target.cd.fastCheck.exists(-1908408320) && !this.target.cd.fastCheck.exists(-1906311168 | (this.__uid & 2097151)) && !this.cd._hasSetF(-1904214016, 0.3 * this.cd.baseFps, false)) {
            this.initTarget();
        }
        if (!super.aiLocked()) {
            if (this.target != null) {
                var parent4: Entity = this.parent;
                var target5: Entity = this.target;
                var target6: Entity = this.target;
                this.tx = ((parent4.cx + parent4.xr) * 24.0 + (target5.cx + target5.xr) * 24.0) * 0.5 + this.petIdx * 24;
                this.ty = (target6.cy + target6.yr) * 24.0 - 60.0;
            } else {
                var parent5: Entity = this.parent;
                var tx: Float = (parent5.cx + parent5.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1) + this.petIdx * 24;
                var parent6: Entity = this.parent;
                var value5: Float = (parent6.cy + parent6.yr) * 24.0;
                if (this._baseInfCache == null) {
                    var item4: tool.InventItem = this.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind3: tool.InventItemKind = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam1997):
                                enumParam = enumParam1997;
                            case Active(enumParam1998):
                                enumParam = enumParam1998;
                            case Talisman(enumParam1999):
                                enumParam = enumParam1999;
                            case BagItem(enumParam2000):
                                enumParam = enumParam2000;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam2001):
                                enumParam = enumParam2001;
                            case PreciousLoot(enumParam2002):
                                enumParam = enumParam2002;
                            case Meta(enumParam2003):
                                enumParam = enumParam2003;
                            case Perk(enumParam2004):
                                enumParam = enumParam2004;
                            case Skin(enumParam2005):
                                enumParam = enumParam2005;
                            case Head(enumParam2006):
                                enumParam = enumParam2006;
                            case Aspect(enumParam2007):
                                enumParam = enumParam2007;
                            case BossRushStatueUnlock(enumParam2008):
                                enumParam = enumParam2008;
                        }
                        item4._itemData = dataItem2.byId.get(enumParam);
                    }
                    itemData2 = (cast item4._itemData);
                    this._baseInfCache = itemData2;
                } else {
                    itemData2 = this._baseInfCache;
                }
                var value6: Float = value5 - cast(itemData2.props.distance, Float) * 24.0;
                var value7: Float = Math.random() * 20.0;
                this.tx = tx;
                this.ty = value6 - value7 + (this.petIdx : Int) % 2 * -24;
            }
            var value8: Float = (this.cx + this.xr) * 24.0;
            var value9: Float = (this.cy + this.yr) * 24.0;
            var tx2: Float = this.tx;
            var ty2: Float = this.ty;
            var d: Float = Math.sqrt((value8 - tx2) * (value8 - tx2) + (value9 - ty2) * (value9 - ty2));
            if (d > 5.0) {
                var farDist: Int = 240;
                var a: Float = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                var dx2: Float = (this : Owl).dx;
                var value10: Float = Math.cos(a);
                if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                    if (this._buffedInfCache != null) {
                        buffedInfCache = this._buffedInfCache;
                    } else {
                        if (this._baseInfCache == null) {
                            var item5: tool.InventItem = this.item;
                            if (item5._itemData == null) {
                                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind4: tool.InventItemKind = item5.kind;
                                switch (kind4) {
                                    case Weapon(enumParam2009):
                                        enumParam = enumParam2009;
                                    case Active(enumParam2010):
                                        enumParam = enumParam2010;
                                    case Talisman(enumParam2011):
                                        enumParam = enumParam2011;
                                    case BagItem(enumParam2012):
                                        enumParam = enumParam2012;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam2013):
                                        enumParam = enumParam2013;
                                    case PreciousLoot(enumParam2014):
                                        enumParam = enumParam2014;
                                    case Meta(enumParam2015):
                                        enumParam = enumParam2015;
                                    case Perk(enumParam2016):
                                        enumParam = enumParam2016;
                                    case Skin(enumParam2017):
                                        enumParam = enumParam2017;
                                    case Head(enumParam2018):
                                        enumParam = enumParam2018;
                                    case Aspect(enumParam2019):
                                        enumParam = enumParam2019;
                                    case BossRushStatueUnlock(enumParam2020):
                                        enumParam = enumParam2020;
                                }
                                item5._itemData = dataItem3.byId.get(enumParam);
                            }
                            itemData3 = (cast item5._itemData);
                            this._baseInfCache = itemData3;
                        } else {
                            itemData3 = this._baseInfCache;
                        }
                        commonProps2 = itemData3.commonProps;
                        item6 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                        if (item6 == null) {
                            if (this._baseInfCache == null) {
                                var item7: tool.InventItem = this.item;
                                if (item7._itemData == null) {
                                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind5: tool.InventItemKind = item7.kind;
                                    switch (kind5) {
                                        case Weapon(enumParam2021):
                                            enumParam = enumParam2021;
                                        case Active(enumParam2022):
                                            enumParam = enumParam2022;
                                        case Talisman(enumParam2023):
                                            enumParam = enumParam2023;
                                        case BagItem(enumParam2024):
                                            enumParam = enumParam2024;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam2025):
                                            enumParam = enumParam2025;
                                        case PreciousLoot(enumParam2026):
                                            enumParam = enumParam2026;
                                        case Meta(enumParam2027):
                                            enumParam = enumParam2027;
                                        case Perk(enumParam2028):
                                            enumParam = enumParam2028;
                                        case Skin(enumParam2029):
                                            enumParam = enumParam2029;
                                        case Head(enumParam2030):
                                            enumParam = enumParam2030;
                                        case Aspect(enumParam2031):
                                            enumParam = enumParam2031;
                                        case BossRushStatueUnlock(enumParam2032):
                                            enumParam = enumParam2032;
                                    }
                                    item7._itemData = dataItem4.byId.get(enumParam);
                                }
                                itemData4 = (cast item7._itemData);
                                this._baseInfCache = itemData4;
                                buffedInfCache = itemData4;
                            } else {
                                buffedInfCache = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                var item8: tool.InventItem = this.item;
                                if (item8._itemData == null) {
                                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind6: tool.InventItemKind = item8.kind;
                                    switch (kind6) {
                                        case Weapon(enumParam2033):
                                            enumParam = enumParam2033;
                                        case Active(enumParam2034):
                                            enumParam = enumParam2034;
                                        case Talisman(enumParam2035):
                                            enumParam = enumParam2035;
                                        case BagItem(enumParam2036):
                                            enumParam = enumParam2036;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam2037):
                                            enumParam = enumParam2037;
                                        case PreciousLoot(enumParam2038):
                                            enumParam = enumParam2038;
                                        case Meta(enumParam2039):
                                            enumParam = enumParam2039;
                                        case Perk(enumParam2040):
                                            enumParam = enumParam2040;
                                        case Skin(enumParam2041):
                                            enumParam = enumParam2041;
                                        case Head(enumParam2042):
                                            enumParam = enumParam2042;
                                        case Aspect(enumParam2043):
                                            enumParam = enumParam2043;
                                        case BossRushStatueUnlock(enumParam2044):
                                            enumParam = enumParam2044;
                                    }
                                    item8._itemData = dataItem5.byId.get(enumParam);
                                }
                                itemData5 = (cast item8._itemData);
                                this._baseInfCache = itemData5;
                            } else {
                                itemData5 = this._baseInfCache;
                            }
                            commonProps3 = itemData5.commonProps;
                            item9 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
                            this._buffedInfCache = item9;
                            buffedInfCache = item9;
                        }
                    }
                } else {
                    if (this._baseInfCache == null) {
                        var item10: tool.InventItem = this.item;
                        if (item10._itemData == null) {
                            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind7: tool.InventItemKind = item10.kind;
                            switch (kind7) {
                                case Weapon(enumParam2045):
                                    enumParam = enumParam2045;
                                case Active(enumParam2046):
                                    enumParam = enumParam2046;
                                case Talisman(enumParam2047):
                                    enumParam = enumParam2047;
                                case BagItem(enumParam2048):
                                    enumParam = enumParam2048;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam2049):
                                    enumParam = enumParam2049;
                                case PreciousLoot(enumParam2050):
                                    enumParam = enumParam2050;
                                case Meta(enumParam2051):
                                    enumParam = enumParam2051;
                                case Perk(enumParam2052):
                                    enumParam = enumParam2052;
                                case Skin(enumParam2053):
                                    enumParam = enumParam2053;
                                case Head(enumParam2054):
                                    enumParam = enumParam2054;
                                case Aspect(enumParam2055):
                                    enumParam = enumParam2055;
                                case BossRushStatueUnlock(enumParam2056):
                                    enumParam = enumParam2056;
                            }
                            item10._itemData = dataItem6.byId.get(enumParam);
                        }
                        itemData6 = (cast item10._itemData);
                        this._baseInfCache = itemData6;
                        buffedInfCache = itemData6;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                }
                var value11: Float = value10 * cast(buffedInfCache.props.speed, Float);
                if (this._baseInfCache == null) {
                    var item11: tool.InventItem = this.item;
                    if (item11._itemData == null) {
                        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind8: tool.InventItemKind = item11.kind;
                        switch (kind8) {
                            case Weapon(enumParam2057):
                                enumParam = enumParam2057;
                            case Active(enumParam2058):
                                enumParam = enumParam2058;
                            case Talisman(enumParam2059):
                                enumParam = enumParam2059;
                            case BagItem(enumParam2060):
                                enumParam = enumParam2060;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam2061):
                                enumParam = enumParam2061;
                            case PreciousLoot(enumParam2062):
                                enumParam = enumParam2062;
                            case Meta(enumParam2063):
                                enumParam = enumParam2063;
                            case Perk(enumParam2064):
                                enumParam = enumParam2064;
                            case Skin(enumParam2065):
                                enumParam = enumParam2065;
                            case Head(enumParam2066):
                                enumParam = enumParam2066;
                            case Aspect(enumParam2067):
                                enumParam = enumParam2067;
                            case BossRushStatueUnlock(enumParam2068):
                                enumParam = enumParam2068;
                        }
                        item11._itemData = dataItem7.byId.get(enumParam);
                    }
                    itemData7 = (cast item11._itemData);
                    this._baseInfCache = itemData7;
                } else {
                    itemData7 = this._baseInfCache;
                }
                var value12: Float = d / farDist;
                (this : Owl).dx = dx2 + value11 * (1.0 + cast(itemData7.props.bonus, Float) * (value12 < 0.0 ? 0.0 : (value12 > 1.0 ? 1.0 : value12)));
                var dy2: Float = (this : Owl).dy;
                var value13: Float = Math.sin(a);
                if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                    if (this._buffedInfCache != null) {
                        buffedInfCache2 = this._buffedInfCache;
                    } else {
                        if (this._baseInfCache == null) {
                            var item12: tool.InventItem = this.item;
                            if (item12._itemData == null) {
                                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind9: tool.InventItemKind = item12.kind;
                                switch (kind9) {
                                    case Weapon(enumParam2069):
                                        enumParam = enumParam2069;
                                    case Active(enumParam2070):
                                        enumParam = enumParam2070;
                                    case Talisman(enumParam2071):
                                        enumParam = enumParam2071;
                                    case BagItem(enumParam2072):
                                        enumParam = enumParam2072;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam2073):
                                        enumParam = enumParam2073;
                                    case PreciousLoot(enumParam2074):
                                        enumParam = enumParam2074;
                                    case Meta(enumParam2075):
                                        enumParam = enumParam2075;
                                    case Perk(enumParam2076):
                                        enumParam = enumParam2076;
                                    case Skin(enumParam2077):
                                        enumParam = enumParam2077;
                                    case Head(enumParam2078):
                                        enumParam = enumParam2078;
                                    case Aspect(enumParam2079):
                                        enumParam = enumParam2079;
                                    case BossRushStatueUnlock(enumParam2080):
                                        enumParam = enumParam2080;
                                }
                                item12._itemData = dataItem8.byId.get(enumParam);
                            }
                            itemData8 = (cast item12._itemData);
                            this._baseInfCache = itemData8;
                        } else {
                            itemData8 = this._baseInfCache;
                        }
                        commonProps4 = itemData8.commonProps;
                        item13 = (cast ((cast commonProps4 : Data.Item_commonProps).item));
                        if (item13 == null) {
                            if (this._baseInfCache == null) {
                                var item14: tool.InventItem = this.item;
                                if (item14._itemData == null) {
                                    var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind10: tool.InventItemKind = item14.kind;
                                    switch (kind10) {
                                        case Weapon(enumParam2081):
                                            enumParam = enumParam2081;
                                        case Active(enumParam2082):
                                            enumParam = enumParam2082;
                                        case Talisman(enumParam2083):
                                            enumParam = enumParam2083;
                                        case BagItem(enumParam2084):
                                            enumParam = enumParam2084;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam2085):
                                            enumParam = enumParam2085;
                                        case PreciousLoot(enumParam2086):
                                            enumParam = enumParam2086;
                                        case Meta(enumParam2087):
                                            enumParam = enumParam2087;
                                        case Perk(enumParam2088):
                                            enumParam = enumParam2088;
                                        case Skin(enumParam2089):
                                            enumParam = enumParam2089;
                                        case Head(enumParam2090):
                                            enumParam = enumParam2090;
                                        case Aspect(enumParam2091):
                                            enumParam = enumParam2091;
                                        case BossRushStatueUnlock(enumParam2092):
                                            enumParam = enumParam2092;
                                    }
                                    item14._itemData = dataItem9.byId.get(enumParam);
                                }
                                itemData9 = (cast item14._itemData);
                                this._baseInfCache = itemData9;
                                buffedInfCache2 = itemData9;
                            } else {
                                buffedInfCache2 = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                var item15: tool.InventItem = this.item;
                                if (item15._itemData == null) {
                                    var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind11: tool.InventItemKind = item15.kind;
                                    switch (kind11) {
                                        case Weapon(enumParam2093):
                                            enumParam = enumParam2093;
                                        case Active(enumParam2094):
                                            enumParam = enumParam2094;
                                        case Talisman(enumParam2095):
                                            enumParam = enumParam2095;
                                        case BagItem(enumParam2096):
                                            enumParam = enumParam2096;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam2097):
                                            enumParam = enumParam2097;
                                        case PreciousLoot(enumParam2098):
                                            enumParam = enumParam2098;
                                        case Meta(enumParam2099):
                                            enumParam = enumParam2099;
                                        case Perk(enumParam2100):
                                            enumParam = enumParam2100;
                                        case Skin(enumParam2101):
                                            enumParam = enumParam2101;
                                        case Head(enumParam2102):
                                            enumParam = enumParam2102;
                                        case Aspect(enumParam2103):
                                            enumParam = enumParam2103;
                                        case BossRushStatueUnlock(enumParam2104):
                                            enumParam = enumParam2104;
                                    }
                                    item15._itemData = dataItem10.byId.get(enumParam);
                                }
                                itemData10 = (cast item15._itemData);
                                this._baseInfCache = itemData10;
                            } else {
                                itemData10 = this._baseInfCache;
                            }
                            commonProps5 = itemData10.commonProps;
                            item16 = (cast ((cast commonProps5 : Data.Item_commonProps).item));
                            this._buffedInfCache = item16;
                            buffedInfCache2 = item16;
                        }
                    }
                } else {
                    if (this._baseInfCache == null) {
                        var item17: tool.InventItem = this.item;
                        if (item17._itemData == null) {
                            var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind12: tool.InventItemKind = item17.kind;
                            switch (kind12) {
                                case Weapon(enumParam2105):
                                    enumParam = enumParam2105;
                                case Active(enumParam2106):
                                    enumParam = enumParam2106;
                                case Talisman(enumParam2107):
                                    enumParam = enumParam2107;
                                case BagItem(enumParam2108):
                                    enumParam = enumParam2108;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam2109):
                                    enumParam = enumParam2109;
                                case PreciousLoot(enumParam2110):
                                    enumParam = enumParam2110;
                                case Meta(enumParam2111):
                                    enumParam = enumParam2111;
                                case Perk(enumParam2112):
                                    enumParam = enumParam2112;
                                case Skin(enumParam2113):
                                    enumParam = enumParam2113;
                                case Head(enumParam2114):
                                    enumParam = enumParam2114;
                                case Aspect(enumParam2115):
                                    enumParam = enumParam2115;
                                case BossRushStatueUnlock(enumParam2116):
                                    enumParam = enumParam2116;
                            }
                            item17._itemData = dataItem11.byId.get(enumParam);
                        }
                        itemData11 = (cast item17._itemData);
                        this._baseInfCache = itemData11;
                        buffedInfCache2 = itemData11;
                    } else {
                        buffedInfCache2 = this._baseInfCache;
                    }
                }
                var value14: Float = value13 * cast(buffedInfCache2.props.speed, Float);
                if (this._baseInfCache == null) {
                    var item18: tool.InventItem = this.item;
                    if (item18._itemData == null) {
                        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind13: tool.InventItemKind = item18.kind;
                        switch (kind13) {
                            case Weapon(enumParam2117):
                                enumParam = enumParam2117;
                            case Active(enumParam2118):
                                enumParam = enumParam2118;
                            case Talisman(enumParam2119):
                                enumParam = enumParam2119;
                            case BagItem(enumParam2120):
                                enumParam = enumParam2120;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam2121):
                                enumParam = enumParam2121;
                            case PreciousLoot(enumParam2122):
                                enumParam = enumParam2122;
                            case Meta(enumParam2123):
                                enumParam = enumParam2123;
                            case Perk(enumParam2124):
                                enumParam = enumParam2124;
                            case Skin(enumParam2125):
                                enumParam = enumParam2125;
                            case Head(enumParam2126):
                                enumParam = enumParam2126;
                            case Aspect(enumParam2127):
                                enumParam = enumParam2127;
                            case BossRushStatueUnlock(enumParam2128):
                                enumParam = enumParam2128;
                        }
                        item18._itemData = dataItem12.byId.get(enumParam);
                    }
                    itemData12 = (cast item18._itemData);
                    this._baseInfCache = itemData12;
                } else {
                    itemData12 = this._baseInfCache;
                }
                var value15: Float = d / farDist;
                (this : Owl).dy = dy2 + value14 * (1.0 + cast(itemData12.props.bonus, Float) * (value15 < 0.0 ? 0.0 : (value15 > 1.0 ? 1.0 : value15)));
            }
            if (d <= 30.0) {
                if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                    this.dx *= 0.6;
                    this.dy *= 0.6;
                } else {
                    this.dx *= 0.85;
                    this.dy *= 0.85;
                }
            }
            if (this.target != null) {
                var target7: Entity = this.target;
                var dir: Int;
                if (target7 == null) {
                    dir = this.dir;
                } else {
                    dir = ((this.cx + this.xr) * 24.0 > (target7.cx + target7.xr) * 24.0 ? -1 : 1);
                }
                dir = (dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir) {
                    this.onDirChange(dir);
                }
                @:bypassAccessor this.dir = dir;
            } else {
                if (this.tx >= (this.cx + this.xr) * 24.0 + 30.0) {
                    var ctlFacing = 1;
                    if (this.onDirChange != null && this.dir != ctlFacing) {
                        this.onDirChange(ctlFacing);
                    }
                    @:bypassAccessor this.dir = ctlFacing;
                } else {
                    if (this.tx <= (this.cx + this.xr) * 24.0 - 30.0) {
                        var ctlFacing = -1;
                        if (this.onDirChange != null && this.dir != ctlFacing) {
                            this.onDirChange(ctlFacing);
                        }
                        @:bypassAccessor this.dir = ctlFacing;
                    }
                }
            }
            var tr1_var361_2: Bool;
            if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(689963008) && this.target != null && this.shoot.isReady()) {
                var target8: Entity = this.target;
                var tr1_rtFlag0:Bool = false;
                var tr1_rtLimit0:Null<Int> = null;
                var tr1_rtOwner0:Entity = this;
                var tr1_var13: Bool;
                if (Std.is(target8, en.inter.Door) || Std.is(target8, en.active.EtheralDoorSocle)) {
                    var tr1_var9: level.LevelMap;
                    if (this._level == null) {
                        tr1_var9 = null;
                    } else {
                        tr1_var9 = this._level.map;
                    }
                    var tr1_eCx: Int = target8.cx;
                    var tr1_eCy: Int = target8.cy;
                    tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                } else {
                    tr1_var13 = false;
                }
                if (tr1_var13) {
                    tr1_var361_2 = super.sightCheckCase(target8.cx - 1, target8.cy, (null : Null<Int>)) || super.sightCheckCase(target8.cx + 1, target8.cy, (null : Null<Int>));
                } else {
                    var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr1_var115: Int = Std.int((target8.cx + target8.xr) * 24.0 / 24.0);
                    var tr1_var126: Int = Std.int(((target8.cy + target8.yr) * 24.0 - target8.hei * 0.5) / 24.0);
                    if (tr1_rtLimit0 != null) {
                        var tr1_var127: Int = tr1_var95;
                        var tr1_var29: Int = tr1_var106;
                        var tr1_var30: Int = tr1_var115;
                        var tr1_var31: Int = tr1_var126;
                        var tr1_var129: level.LevelMap;
                        if ((this : Entity)._level == null) {
                            tr1_var129 = null;
                        } else {
                            tr1_var129 = (this : Entity)._level.map;
                        }
                        var tr1_var37: Bool;
                        if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                var tr1_var16: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr1_var16 = null;
                                } else {
                                    tr1_var16 = (this : Entity)._level.map;
                                }
                                if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                    if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                        if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                            var tr1_rtIndex = tr1_var106 - 1;
                                            tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                        } else {
                                            tr1_var37 = true;
                                        }
                                    } else {
                                        tr1_var37 = false;
                                    }
                                } else {
                                    tr1_var37 = false;
                                }
                            } else {
                                tr1_var37 = false;
                            }
                        } else {
                            tr1_var37 = true;
                        }
                        var tr1_var40: Bool;
                        if (!tr1_var37) {
                            var tr1_var215: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr1_var215 = null;
                            } else {
                                tr1_var215 = (this : Entity)._level.map;
                            }
                            var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                            var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                            if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                tr1_var40 = false;
                            } else {
                                var tr1_var41: level.LevelTypes.SpotFlags = tr1_var215.fastSpots[tr1_var220];
                                if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                            }
                        } else {
                            tr1_var40 = true;
                        }
                        var tr1_var341: Bool;
                        if (tr1_var40) {
                            var tr1_var231: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr1_var231 = null;
                            } else {
                                tr1_var231 = (this : Entity)._level.map;
                            }
                            var tr1_var44: Bool;
                            if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    var tr1_var35: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        tr1_var35 = null;
                                    } else {
                                        tr1_var35 = (this : Entity)._level.map;
                                    }
                                    if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                        if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                            if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                var tr1_rtIndex = tr1_var126 - 1;
                                                tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                            } else {
                                                tr1_var44 = true;
                                            }
                                        } else {
                                            tr1_var44 = false;
                                        }
                                    } else {
                                        tr1_var44 = false;
                                    }
                                } else {
                                    tr1_var44 = false;
                                }
                            } else {
                                tr1_var44 = true;
                            }
                            var tr1_var45: Bool;
                            if (!tr1_var44) {
                                var tr1_var322: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr1_var322 = null;
                                } else {
                                    tr1_var322 = (this : Entity)._level.map;
                                }
                                var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                    tr1_var45 = false;
                                } else {
                                    var tr1_var332: level.LevelTypes.SpotFlags = tr1_var322.fastSpots[tr1_var327];
                                    if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                }
                            } else {
                                tr1_var45 = true;
                            }
                            tr1_var341 = !tr1_var45;
                        } else {
                            tr1_var341 = true;
                        }
                        if (tr1_var341) {
                            tr1_var361_2 = false;
                        } else {
                            var tr1_var344: Int = tr1_var126 - tr1_var106;
                            var tr1_var345: Int = tr1_var115 - tr1_var95;
                            var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                            var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                            var tr1_var350: Bool = tr1_var347 > tr1_var349;
                            if (tr1_var350) {
                                tr1_var127 = tr1_var106;
                                tr1_var29 = tr1_var95;
                                tr1_var30 = tr1_var126;
                                tr1_var31 = tr1_var115;
                            }
                            if (tr1_var30 < tr1_var127) {
                                var tr1_var351: Int = tr1_var127;
                                tr1_var127 = tr1_var30;
                                tr1_var30 = tr1_var351;
                                var tr1_var352: Int = tr1_var29;
                                tr1_var29 = tr1_var31;
                                tr1_var31 = tr1_var352;
                            }
                            var tr1_var353: Int = tr1_var30 - tr1_var127;
                            var tr1_var354: Int;
                            var tr1_var354: Int = tr1_var31 - tr1_var29;
                            var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                            var tr1_var356: Int = Math.floor(tr1_var356T);
                            var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                            var tr1_var49: Int = tr1_var29;
                            var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                            var tr1_var361: Bool = true;
                            if (tr1_var350) {
                                for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                    var tr1_var364: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var364 = null;
                                    } else {
                                        tr1_var364 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var58: Bool;
                                    if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var tr1_var397: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var397 = null;
                                            } else {
                                                tr1_var397 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                    if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                        var tr1_rtIndex = tr1_var362 - 1;
                                                        tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var58 = true;
                                                    }
                                                } else {
                                                    tr1_var58 = false;
                                                }
                                            } else {
                                                tr1_var58 = false;
                                            }
                                        } else {
                                            tr1_var58 = false;
                                        }
                                    } else {
                                        tr1_var58 = true;
                                    }
                                    var tr1_var60: Bool;
                                    if (!tr1_var58) {
                                        var tr1_var451: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var451 = null;
                                        } else {
                                            tr1_var451 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                        if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                            tr1_var60 = false;
                                        } else {
                                            var tr1_var461: level.LevelTypes.SpotFlags = tr1_var451.fastSpots[tr1_var456];
                                            if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                        }
                                    } else {
                                        tr1_var60 = true;
                                    }
                                    if (!tr1_var60) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var471: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var471;
                                    if (tr1_var471 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            } else {
                                for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                    var tr1_var480: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var480 = null;
                                    } else {
                                        tr1_var480 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var571: Bool;
                                    if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var tr1_var516: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var516 = null;
                                            } else {
                                                tr1_var516 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                    if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                        var tr1_rtIndex = tr1_var49 - 1;
                                                        tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var571 = true;
                                                    }
                                                } else {
                                                    tr1_var571 = false;
                                                }
                                            } else {
                                                tr1_var571 = false;
                                            }
                                        } else {
                                            tr1_var571 = false;
                                        }
                                    } else {
                                        tr1_var571 = true;
                                    }
                                    var tr1_var581: Bool;
                                    if (!tr1_var571) {
                                        var tr1_var573: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var573 = null;
                                        } else {
                                            tr1_var573 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                        if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                            tr1_var581 = false;
                                        } else {
                                            var tr1_var584: level.LevelTypes.SpotFlags = tr1_var573.fastSpots[tr1_var578];
                                            if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                        }
                                    } else {
                                        tr1_var581 = true;
                                    }
                                    if (!tr1_var581) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var594: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var594;
                                    if (tr1_var594 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            }
                            tr1_var361_2 = tr1_var361;
                        }
                    } else {
                        var tr1_var598: Int = tr1_var95;
                        var tr1_var599: Int = tr1_var106;
                        var tr1_var600: Int = tr1_var115;
                        var tr1_var601: Int = tr1_var126;
                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                            tr1_var361_2 = false;
                        } else {
                            var tr1_var605: Int = tr1_var126 - tr1_var106;
                            var tr1_var606: Int = tr1_var115 - tr1_var95;
                            var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                            var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                            var tr1_var611: Bool = tr1_var608 > tr1_var610;
                            if (tr1_var611) {
                                tr1_var598 = tr1_var106;
                                tr1_var599 = tr1_var95;
                                tr1_var600 = tr1_var126;
                                tr1_var601 = tr1_var115;
                            }
                            if (tr1_var600 < tr1_var598) {
                                var tr1_var612: Int = tr1_var598;
                                tr1_var598 = tr1_var600;
                                tr1_var600 = tr1_var612;
                                var tr1_var613: Int = tr1_var599;
                                tr1_var599 = tr1_var601;
                                tr1_var601 = tr1_var613;
                            }
                            var tr1_var614: Int = tr1_var600 - tr1_var598;
                            var tr1_var615: Int;
                            var tr1_var615: Int = tr1_var601 - tr1_var599;
                            var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                            var tr1_var619: Int = Math.floor(tr1_var619T);
                            var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                            var tr1_var624: Int = tr1_var599;
                            var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                            var tr1_var626: Bool = true;
                            if (tr1_var611) {
                                for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var624, tr1_var630)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var633: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var633;
                                    if (tr1_var633 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
                                    }
                                }
                            } else {
                                for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var640, tr1_var624)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var643: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var643;
                                    if (tr1_var643 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
                                    }
                                }
                            }
                            tr1_var361_2 = tr1_var626;
                        }
                    }
                }
            } else {
                tr1_var361_2 = false;
            }
            if (tr1_var361_2) {
                if (this.parent.affects[48].length <= 0) {
                    this.shoot.prepare(null);
                }
            }
        }
    }

    public override function onBeginLongPress(): Void {
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var parent3: en.Hero = (cast this.parent : en.Hero);
        this.tx = (parent2.cx + parent2.xr) * 24.0 + (cast this.parent : en.Hero).dir * 24;
        this.ty = (parent3.cy + parent3.yr) * 24.0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.Owl.__eclids;
    }
}
