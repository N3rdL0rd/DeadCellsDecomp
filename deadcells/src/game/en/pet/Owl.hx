// This file has been completely decompiled.
package en.pet;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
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
        var itemData: Rows.ItemRow2;
        super(lvl, x, y, p, i);
        super.disableAllPhysics();
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        if (this._baseInfCache == null) {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsFrict: Null<Float> = itemData.props.frict;
        this.frict = cast(propsFrict, Float);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("atkLock", 0.5 * this.cd.baseFps, false);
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
        super.initSprite(assetsGameElements, "owl", 0.5, 0.5, dpRoomMainBack, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.gameElements_n));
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
        var kindId: String;
        if (this._baseInfCache == null) {
            var item21: tool.InventItem = this.item;
            if (item21._itemData == null) {
                var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind13: tool.InventItemKind = item21.kind;
                switch (kind13) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                item21._itemData = dataItem12.byId.get(kindId);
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
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                item22._itemData = dataItem13.byId.get(kindId);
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
        var ang: Float = (target == null ? 0.0 : Math.atan2((target.cy + target.yr) * 24.0 - target.hei * 0.5 - this.get_shootY(), (target.cx + target.xr) * 24.0 - this.get_shootX()));
        shootAng = ang;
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
        if (this.cd != null && this.cd.has("buffed")) {
            if (this._buffedInfCache != null) {
                buffedInfCache = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    var item3: tool.InventItem = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind2: tool.InventItemKind = item3.kind;
                        switch (kind2) {
                            case Weapon(id):
                                itemData2 = id;
                            case Active(id):
                                itemData2 = id;
                            case Talisman(id):
                                itemData2 = id;
                            case BagItem(id):
                                itemData2 = id;
                            case __D_Passive:
                                itemData2 = null;
                            case Consumable(id):
                                itemData2 = id;
                            case PreciousLoot(id):
                                itemData2 = id;
                            case Meta(id):
                                itemData2 = id;
                            case Perk(id):
                                itemData2 = id;
                            case Skin(id):
                                itemData2 = id;
                            case Head(id):
                                itemData2 = id;
                            case Aspect(id):
                                itemData2 = id;
                            case BossRushStatueUnlock(id):
                                itemData2 = id;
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
                                case Weapon(id):
                                    itemData2 = id;
                                case Active(id):
                                    itemData2 = id;
                                case Talisman(id):
                                    itemData2 = id;
                                case BagItem(id):
                                    itemData2 = id;
                                case __D_Passive:
                                    itemData2 = null;
                                case Consumable(id):
                                    itemData2 = id;
                                case PreciousLoot(id):
                                    itemData2 = id;
                                case Meta(id):
                                    itemData2 = id;
                                case Perk(id):
                                    itemData2 = id;
                                case Skin(id):
                                    itemData2 = id;
                                case Head(id):
                                    itemData2 = id;
                                case Aspect(id):
                                    itemData2 = id;
                                case BossRushStatueUnlock(id):
                                    itemData2 = id;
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
                                case Weapon(id):
                                    itemData2 = id;
                                case Active(id):
                                    itemData2 = id;
                                case Talisman(id):
                                    itemData2 = id;
                                case BagItem(id):
                                    itemData2 = id;
                                case __D_Passive:
                                    itemData2 = null;
                                case Consumable(id):
                                    itemData2 = id;
                                case PreciousLoot(id):
                                    itemData2 = id;
                                case Meta(id):
                                    itemData2 = id;
                                case Perk(id):
                                    itemData2 = id;
                                case Skin(id):
                                    itemData2 = id;
                                case Head(id):
                                    itemData2 = id;
                                case Aspect(id):
                                    itemData2 = id;
                                case BossRushStatueUnlock(id):
                                    itemData2 = id;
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
                        case Weapon(id):
                            itemData2 = id;
                        case Active(id):
                            itemData2 = id;
                        case Talisman(id):
                            itemData2 = id;
                        case BagItem(id):
                            itemData2 = id;
                        case __D_Passive:
                            itemData2 = null;
                        case Consumable(id):
                            itemData2 = id;
                        case PreciousLoot(id):
                            itemData2 = id;
                        case Meta(id):
                            itemData2 = id;
                        case Perk(id):
                            itemData2 = id;
                        case Skin(id):
                            itemData2 = id;
                        case Head(id):
                            itemData2 = id;
                        case Aspect(id):
                            itemData2 = id;
                        case BossRushStatueUnlock(id):
                            itemData2 = id;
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
        if (this.cd != null && this.cd.has("buffed")) {
            if (this._buffedInfCache != null) {
                buffedInfCache2 = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    var item8: tool.InventItem = this.item;
                    if (item8._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind5: tool.InventItemKind = item8.kind;
                        switch (kind5) {
                            case Weapon(id):
                                itemData2 = id;
                            case Active(id):
                                itemData2 = id;
                            case Talisman(id):
                                itemData2 = id;
                            case BagItem(id):
                                itemData2 = id;
                            case __D_Passive:
                                itemData2 = null;
                            case Consumable(id):
                                itemData2 = id;
                            case PreciousLoot(id):
                                itemData2 = id;
                            case Meta(id):
                                itemData2 = id;
                            case Perk(id):
                                itemData2 = id;
                            case Skin(id):
                                itemData2 = id;
                            case Head(id):
                                itemData2 = id;
                            case Aspect(id):
                                itemData2 = id;
                            case BossRushStatueUnlock(id):
                                itemData2 = id;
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
                                case Weapon(id):
                                    itemData2 = id;
                                case Active(id):
                                    itemData2 = id;
                                case Talisman(id):
                                    itemData2 = id;
                                case BagItem(id):
                                    itemData2 = id;
                                case __D_Passive:
                                    itemData2 = null;
                                case Consumable(id):
                                    itemData2 = id;
                                case PreciousLoot(id):
                                    itemData2 = id;
                                case Meta(id):
                                    itemData2 = id;
                                case Perk(id):
                                    itemData2 = id;
                                case Skin(id):
                                    itemData2 = id;
                                case Head(id):
                                    itemData2 = id;
                                case Aspect(id):
                                    itemData2 = id;
                                case BossRushStatueUnlock(id):
                                    itemData2 = id;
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
                                case Weapon(id):
                                    itemData2 = id;
                                case Active(id):
                                    itemData2 = id;
                                case Talisman(id):
                                    itemData2 = id;
                                case BagItem(id):
                                    itemData2 = id;
                                case __D_Passive:
                                    itemData2 = null;
                                case Consumable(id):
                                    itemData2 = id;
                                case PreciousLoot(id):
                                    itemData2 = id;
                                case Meta(id):
                                    itemData2 = id;
                                case Perk(id):
                                    itemData2 = id;
                                case Skin(id):
                                    itemData2 = id;
                                case Head(id):
                                    itemData2 = id;
                                case Aspect(id):
                                    itemData2 = id;
                                case BossRushStatueUnlock(id):
                                    itemData2 = id;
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
                        case Weapon(id):
                            itemData2 = id;
                        case Active(id):
                            itemData2 = id;
                        case Talisman(id):
                            itemData2 = id;
                        case BagItem(id):
                            itemData2 = id;
                        case __D_Passive:
                            itemData2 = null;
                        case Consumable(id):
                            itemData2 = id;
                        case PreciousLoot(id):
                            itemData2 = id;
                        case Meta(id):
                            itemData2 = id;
                        case Perk(id):
                            itemData2 = id;
                        case Skin(id):
                            itemData2 = id;
                        case Head(id):
                            itemData2 = id;
                        case Aspect(id):
                            itemData2 = id;
                        case BossRushStatueUnlock(id):
                            itemData2 = id;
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
        var n: Int = (this.cd != null && this.cd.has("buffed") ? 2 : 1);
        var dps2: Dynamic;
        var item30: tool.InventItem;
        var item31: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind16: tool.InventItemKind;
        var owl3: en.pet.Owl;
        if (this.cd != null && this.cd.has("buffed")) {
            if (this._buffedInfCache != null) {
                buffedInfCache3 = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    var item13: tool.InventItem = this.item;
                    if (item13._itemData == null) {
                        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind8: tool.InventItemKind = item13.kind;
                        switch (kind8) {
                            case Weapon(id):
                                itemData2 = id;
                            case Active(id):
                                itemData2 = id;
                            case Talisman(id):
                                itemData2 = id;
                            case BagItem(id):
                                itemData2 = id;
                            case __D_Passive:
                                itemData2 = null;
                            case Consumable(id):
                                itemData2 = id;
                            case PreciousLoot(id):
                                itemData2 = id;
                            case Meta(id):
                                itemData2 = id;
                            case Perk(id):
                                itemData2 = id;
                            case Skin(id):
                                itemData2 = id;
                            case Head(id):
                                itemData2 = id;
                            case Aspect(id):
                                itemData2 = id;
                            case BossRushStatueUnlock(id):
                                itemData2 = id;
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
                                case Weapon(id):
                                    itemData2 = id;
                                case Active(id):
                                    itemData2 = id;
                                case Talisman(id):
                                    itemData2 = id;
                                case BagItem(id):
                                    itemData2 = id;
                                case __D_Passive:
                                    itemData2 = null;
                                case Consumable(id):
                                    itemData2 = id;
                                case PreciousLoot(id):
                                    itemData2 = id;
                                case Meta(id):
                                    itemData2 = id;
                                case Perk(id):
                                    itemData2 = id;
                                case Skin(id):
                                    itemData2 = id;
                                case Head(id):
                                    itemData2 = id;
                                case Aspect(id):
                                    itemData2 = id;
                                case BossRushStatueUnlock(id):
                                    itemData2 = id;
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
                                case Weapon(id):
                                    itemData2 = id;
                                case Active(id):
                                    itemData2 = id;
                                case Talisman(id):
                                    itemData2 = id;
                                case BagItem(id):
                                    itemData2 = id;
                                case __D_Passive:
                                    itemData2 = null;
                                case Consumable(id):
                                    itemData2 = id;
                                case PreciousLoot(id):
                                    itemData2 = id;
                                case Meta(id):
                                    itemData2 = id;
                                case Perk(id):
                                    itemData2 = id;
                                case Skin(id):
                                    itemData2 = id;
                                case Head(id):
                                    itemData2 = id;
                                case Aspect(id):
                                    itemData2 = id;
                                case BossRushStatueUnlock(id):
                                    itemData2 = id;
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
                        case Weapon(id):
                            itemData2 = id;
                        case Active(id):
                            itemData2 = id;
                        case Talisman(id):
                            itemData2 = id;
                        case BagItem(id):
                            itemData2 = id;
                        case __D_Passive:
                            itemData2 = null;
                        case Consumable(id):
                            itemData2 = id;
                        case PreciousLoot(id):
                            itemData2 = id;
                        case Meta(id):
                            itemData2 = id;
                        case Perk(id):
                            itemData2 = id;
                        case Skin(id):
                            itemData2 = id;
                        case Head(id):
                            itemData2 = id;
                        case Aspect(id):
                            itemData2 = id;
                        case BossRushStatueUnlock(id):
                            itemData2 = id;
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
            var spd: Null<Float> = 0.9;
            if (spd == null) {
                spd = 1.0;
            }
            var b: en.Bullet = new en.Bullet(this.parent, atk, shootAng, spd, "smallArrow");
            b.init();
            if (n == 1) {
                var shootX: Float = this.get_shootX();
                var shootY: Float = this.get_shootY();
                b.initOrigin(shootX, shootY);
            } else {
                var x: Float = this.get_shootX() + 4 * i / (n - 1);
                var shootY2: Float = this.get_shootY();
                b.initOrigin(x, shootY2 - 4 * i / (n - 1));
                var value7: Float = 0.06 * i / (n - 1);
                b.bulletDelayF = (value7 <= 0.0 ? 0.0 : 60.0 * value7);
            }
            if (this._baseInfCache == null) {
                var item19: tool.InventItem = this.item;
                if (item19._itemData == null) {
                    var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind11: tool.InventItemKind = item19.kind;
                    switch (kind11) {
                        case Weapon(id):
                            itemData2 = id;
                        case Active(id):
                            itemData2 = id;
                        case Talisman(id):
                            itemData2 = id;
                        case BagItem(id):
                            itemData2 = id;
                        case __D_Passive:
                            itemData2 = null;
                        case Consumable(id):
                            itemData2 = id;
                        case PreciousLoot(id):
                            itemData2 = id;
                        case Meta(id):
                            itemData2 = id;
                        case Perk(id):
                            itemData2 = id;
                        case Skin(id):
                            itemData2 = id;
                        case Head(id):
                            itemData2 = id;
                        case Aspect(id):
                            itemData2 = id;
                        case BossRushStatueUnlock(id):
                            itemData2 = id;
                    }
                    item19._itemData = dataItem10.byId.get(itemData2);
                }
                baseInfCache8 = this._baseInfCache = (cast item19._itemData);
            } else {
                baseInfCache8 = this._baseInfCache;
            }
            b.maxDist = cast(baseInfCache8.props.range, Float) * 2.0 * 24.0;
            b.onScreenPadding = 150;
            if (this.cd != null && this.cd.has("buffed")) {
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
                    case Weapon(id):
                        itemData2 = id;
                    case Active(id):
                        itemData2 = id;
                    case Talisman(id):
                        itemData2 = id;
                    case BagItem(id):
                        itemData2 = id;
                    case __D_Passive:
                        itemData2 = null;
                    case Consumable(id):
                        itemData2 = id;
                    case PreciousLoot(id):
                        itemData2 = id;
                    case Meta(id):
                        itemData2 = id;
                    case Perk(id):
                        itemData2 = id;
                    case Skin(id):
                        itemData2 = id;
                    case Head(id):
                        itemData2 = id;
                    case Aspect(id):
                        itemData2 = id;
                    case BossRushStatueUnlock(id):
                        itemData2 = id;
                }
                item20._itemData = dataItem11.byId.get(itemData2);
            }
            baseInfCache9 = this._baseInfCache = (cast item20._itemData);
        } else {
            baseInfCache9 = this._baseInfCache;
        }
        cd3.setF("atkLock", cast(baseInfCache9.props.lock, Float) * cd2.baseFps, false);
        this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_owl_shot, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
        return;
    };
        this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_owl_pop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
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
        var itemData: Rows.ItemRow2;
        var item5: tool.InventItem;
        var itemData2: Rows.ItemRow2;
        var item6: tool.InventItem;
        var itemData3: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item7: Rows.ItemRow2;
        var buffedInfCache2: Rows.ItemRow2;
        var item8: tool.InventItem;
        var itemData4: Rows.ItemRow2;
        var item10: tool.InventItem;
        var itemData5: Rows.ItemRow2;
        var item11: tool.InventItem;
        var itemData6: Rows.ItemRow2;
        var commonProps5: Rows.ItemRowCommonProps;
        var item12: Rows.ItemRow2;
        var buffedInfCache3: Rows.ItemRow2;
        var item13: tool.InventItem;
        var itemData7: Rows.ItemRow2;
        var commonProps6: Rows.ItemRowCommonProps;
        var item14: Rows.ItemRow2;
        var item15: tool.InventItem;
        var itemData8: Rows.ItemRow2;
        var item16: tool.InventItem;
        var itemData9: Rows.ItemRow2;
        var commonProps7: Rows.ItemRowCommonProps;
        var item17: Rows.ItemRow2;
        var item18: tool.InventItem;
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
                itemData = (cast item3.getItemData());
                this._baseInfCache = itemData;
            } else {
                itemData = this._baseInfCache;
            }
            var commonProps2: Rows.ItemRowCommonProps = itemData.commonProps;
            var item4: Rows.ItemRow2 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
            if (item4 == null) {
                if (this._baseInfCache == null) {
                    item5 = this.item;
                    itemData2 = (cast item5.getItemData());
                    this._baseInfCache = itemData2;
                    buffedInfCache = itemData2;
                } else {
                    buffedInfCache = this._baseInfCache;
                }
            } else {
                if (this._baseInfCache == null) {
                    item6 = this.item;
                    itemData3 = (cast item6.getItemData());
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
                itemData4 = (cast item8.getItemData());
                this._baseInfCache = itemData4;
            } else {
                itemData4 = this._baseInfCache;
            }
            var commonProps4: Rows.ItemRowCommonProps = itemData4.commonProps;
            var item9: Rows.ItemRow2 = (cast ((cast commonProps4 : Data.Item_commonProps).item));
            if (item9 == null) {
                if (this._baseInfCache == null) {
                    item10 = this.item;
                    itemData5 = (cast item10.getItemData());
                    this._baseInfCache = itemData5;
                    buffedInfCache2 = itemData5;
                } else {
                    buffedInfCache2 = this._baseInfCache;
                }
            } else {
                if (this._baseInfCache == null) {
                    item11 = this.item;
                    itemData6 = (cast item11.getItemData());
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
        if (this.cd != null && this.cd.has("buffed")) {
            if (this._buffedInfCache != null) {
                buffedInfCache3 = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    item13 = this.item;
                    itemData7 = (cast item13.getItemData());
                    this._baseInfCache = itemData7;
                } else {
                    itemData7 = this._baseInfCache;
                }
                commonProps6 = itemData7.commonProps;
                item14 = (cast ((cast commonProps6 : Data.Item_commonProps).item));
                if (item14 == null) {
                    if (this._baseInfCache == null) {
                        item15 = this.item;
                        itemData8 = (cast item15.getItemData());
                        this._baseInfCache = itemData8;
                        buffedInfCache3 = itemData8;
                    } else {
                        buffedInfCache3 = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item16 = this.item;
                        itemData9 = (cast item16.getItemData());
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
                itemData10 = (cast item18.getItemData());
                this._baseInfCache = itemData10;
                buffedInfCache3 = itemData10;
            } else {
                buffedInfCache3 = this._baseInfCache;
            }
        }
        var propsFrict: Null<Float> = buffedInfCache3.props.frict;
        this.frict = cast(propsFrict, Float);
        this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_owl_use, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
    }

    public override function onDebuff(buffItem: tool.InventItem): Void {
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var buffedInfCache: Rows.ItemRow2;
        var item5: tool.InventItem;
        var itemData3: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item6: Rows.ItemRow2;
        var item7: tool.InventItem;
        var itemData4: Rows.ItemRow2;
        var item8: tool.InventItem;
        var itemData5: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item9: Rows.ItemRow2;
        var item10: tool.InventItem;
        var itemData6: Rows.ItemRow2;
        super.onDebuff(buffItem);
        var shoot: OldSkill = this.shoot;
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsEffectCharge: Null<Float> = itemData.props.effectCharge;
        if (this._baseInfCache == null) {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
            this._baseInfCache = itemData2;
        } else {
            itemData2 = this._baseInfCache;
        }
        shoot.setTimers(cast(propsEffectCharge, Float), cast(itemData2.props.effectCD, Float), null);
        this._level.fx.smallIceExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
        if (this.cd != null && this.cd.has("buffed")) {
            if (this._buffedInfCache != null) {
                buffedInfCache = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    item5 = this.item;
                    itemData3 = (cast item5.getItemData());
                    this._baseInfCache = itemData3;
                } else {
                    itemData3 = this._baseInfCache;
                }
                commonProps2 = itemData3.commonProps;
                item6 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                if (item6 == null) {
                    if (this._baseInfCache == null) {
                        item7 = this.item;
                        itemData4 = (cast item7.getItemData());
                        this._baseInfCache = itemData4;
                        buffedInfCache = itemData4;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item8 = this.item;
                        itemData5 = (cast item8.getItemData());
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
                itemData6 = (cast item10.getItemData());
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
        var toolCdInst: tool.Cooldown.ToolCdInst;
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
            var aboveCy: Int = this.cy - 1;
            if (cx3 >= 0 && cx3 < levelMap2.wid && aboveCy >= 0 && aboveCy < levelMap2.hei) {
                if (levelMap2.hasCollEq(cx3, aboveCy, 225, 1)) {
                    var flag5: Bool;
                    if (cx3 >= 0 && cx3 < levelMap2.wid && aboveCy >= 0 && aboveCy < levelMap2.hei) {
                        if (levelMap2.collisions[cx3 + aboveCy * levelMap2.wid] & 8 != 0) {
                            if (levelMap2.hasColl(cx3, aboveCy + 1)) {
                                var rpAbove2 = aboveCy - 1;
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
            var cy: Int = this.cy - 2;
            if (cx4 >= 0 && cx4 < levelMap3.wid && cy >= 0 && cy < levelMap3.hei) {
                if (levelMap3.hasCollEq(cx4, cy, 225, 1)) {
                    var flag7: Bool;
                    if (cx4 >= 0 && cx4 < levelMap3.wid && cy >= 0 && cy < levelMap3.hei) {
                        if (levelMap3.collisions[cx4 + cy * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(cx4, cy + 1)) {
                                var rpAbove3 = cy - 1;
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
            var xPx: Float = (this.cx + this.xr) * 24.0;
            var yPx: Float = (this.cy + this.yr) * 24.0;
            var tx: Float = this.tx;
            var ty: Float = this.ty;
            var speed: Float = (Math.sqrt((xPx - tx) * (xPx - tx) + (yPx - ty) * (yPx - ty)) >= 40.0 ? 0.8 : 0.25);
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
        if (this.cd != null && this.cd.has("buffed")) {
            if (!this.cd.hasSetS("mainFx", 0.03, false)) {
                this._level.fx.buffedOwl(this, 44799);
            }
            if (!this.cd.hasSetS("onion", 0.06, false)) {
                tool.OnionSkin.fromEntity(this, null, 44799, 0.4);
            }
            var ty = this.dx + this.bdx;
            var tooFar: Bool;
            if (!((ty < 0.0 ? -ty : ty) >= 0.1)) {
                var speed = this.dy + this.bdy;
                tooFar = (speed < 0.0 ? -speed : speed) >= 0.1;
            } else {
                tooFar = true;
            }
            if (tooFar) {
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
        var itemData: Rows.ItemRow2;
        var props: Rows.ItemRowProps;
        var flag: Bool;
        var flag2: Bool;
        var levelMap: LevelMap;
        var flag3: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag5: Bool;
        var levelMap4: LevelMap;
        var flag6: Bool;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag8: Bool;
        var levelMap7: LevelMap;
        var cellIdx: Int;
        var flag9: Bool;
        var fastSpot: SpotFlags;
        var flag10: Bool;
        var diff: Int;
        var diff2: Int;
        var n6: Int;
        var absDiff: Int;
        var flag11: Bool;
        var n8: Int;
        var n9: Int;
        var diff3: Int;
        var diff4: Int;
        var absDiff2: Int;
        var n13: Int;
        var n14: Int;
        var n15: Int;
        var flag12: Bool;
        var levelMap8: LevelMap;
        var levelMap9: LevelMap;
        var flag14: Bool;
        var levelMap10: LevelMap;
        var omitted2: Int;
        var cellIdx2: Int;
        var flag15: Bool;
        var fastSpot2: SpotFlags;
        var diff5: Int;
        var levelMap11: LevelMap;
        var levelMap12: LevelMap;
        var flag17: Bool;
        var levelMap13: LevelMap;
        var omitted3: Int;
        var cellIdx3: Int;
        var flag18: Bool;
        var fastSpot3: SpotFlags;
        var diff6: Int;
        var n25: Int;
        var n26: Int;
        var n27: Int;
        var n28: Int;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var diff7: Int;
        var diff8: Int;
        var absDiff3: Int;
        var absDiff4: Int;
        var flag19: Bool;
        var n33: Int;
        var n34: Int;
        var diff9: Int;
        var diff10: Int;
        var absDiff5: Int;
        var n38: Int;
        var n39: Int;
        var n40: Int;
        var flag20: Bool;
        var diff11: Int;
        var diff12: Int;
        var e1Cd4: tool.Cooldown;
        var e1Cd2: tool.Cooldown;
        var frames: Float;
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
            var e: Entity = e.next();
            if (e.life > 0 && !e.destroyed && Std.is(e, en.Mob) && e.canBeHitBy(this.parent)) {
                if (e.affects[28].length <= 0) {
                    if (e.affects[76].length <= 0) {
                        var parent3: Entity;
                        parent3 = this.parent;
                        var dist: Float;
                        if (e == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (e == null) {
                                distSq = 99999.0;
                            } else {
                                var e1Xr: Float;
                                e1Xr = e.xr;
                                var dx: Float;
                                dx = (parent3.cx + parent3.xr) - (e.cx + e.xr);
                                var parentCenterY: Float;
                                parentCenterY = (parent3.cy + parent3.yr) - 0.020833333333333332 * parent3.hei;
                                var eCenterY: Float;
                                eCenterY = (e.cy + e.yr) - 0.020833333333333332 * e.hei;
                                distSq = dx * dx + (parentCenterY - eCenterY) * (parentCenterY - eCenterY);
                            }
                            dist = Math.sqrt(distSq);
                        }
                        if (this._baseInfCache == null) {
                            var item: tool.InventItem;
                            item = this.item;
                            itemData = (cast item.getItemData());
                            this._baseInfCache = itemData;
                        } else {
                            itemData = this._baseInfCache;
                        }
                        props = itemData.props;
                        flag = dist <= cast(itemData.props.range, Float);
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
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    flag2 = false;
                } else {
                    if (parent4._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = parent4._level.map;
                    }
                    var e1Cx3: Int = e.cx;
                    var e1Cy3: Int = e.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy3 >= 0 && e1Cy3 < levelMap.hei) {
                        flag2 = levelMap.collisions[e1Cx3 + e1Cy3 * levelMap.wid] & 1 != 0;
                    } else {
                        flag2 = true;
                    }
                }
                if (flag2) {
                    flag3 = parent4.sightCheckCase((e.cx - 1), e.cy, (null : Null<Int>)) || parent4.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var parentCx: Int = Std.int((parent4.cx + parent4.xr) * 24.0 / 24.0);
                    var parentCenterCy: Int = Std.int((((parent4.cy + parent4.yr) * 24.0) - parent4.hei * 0.5) / 24.0);
                    var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var eCenterCy: Int = Std.int((((e.cy + e.yr) * 24.0) - e.hei * 0.5) / 24.0);
                    if (omitted != null) {
                        var n50: Int = parentCx;
                        var n51: Int = parentCenterCy;
                        var n52: Int = eCx;
                        var n17: Int = eCenterCy;
                        if (parent4._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = parent4._level.map;
                        }
                        if (!(parentCx >= 0 && parentCx < levelMap2.wid && parentCenterCy >= 0 && parentCenterCy < levelMap2.hei) || (parentCx >= 0 && parentCx < levelMap2.wid && parentCenterCy >= 0 && parentCenterCy < levelMap2.hei ? levelMap2.collisions[parentCx + parentCenterCy * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[parentCx + parentCenterCy * levelMap2.wid] & 4 == 0) {
                            if (probeFlag) {
                                if (parent4._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = parent4._level.map;
                                }
                                if (parentCx >= 0 && parentCx < levelMap3.wid && parentCenterCy >= 0 && parentCenterCy < levelMap3.hei) {
                                    if (levelMap3.collisions[parentCx + parentCenterCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(parentCx, parentCenterCy + 1)) {
                                            var rtIndex = parentCenterCy - 1;
                                            flag5 = parentCx >= 0 && parentCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[parentCx + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                            var cellIdx: Int = parentCx + parentCenterCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot4: SpotFlags = levelMap4.fastSpots[cellIdx];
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
                            if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || (eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei ? levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                                if (probeFlag) {
                                    if (parent4._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = parent4._level.map;
                                    }
                                    if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                                var rtIndex = eCenterCy - 1;
                                                flag8 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                                cellIdx = eCx + eCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag9 = false;
                                } else {
                                    fastSpot = levelMap7.fastSpots[cellIdx];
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
                            diff = eCenterCy - parentCenterCy;
                            diff2 = eCx - parentCx;
                            if (diff < 0) {
                                n6 = -diff;
                            } else {
                                n6 = diff;
                            }
                            absDiff = (diff2 < 0 ? -diff2 : diff2);
                            flag11 = n6 > absDiff;
                            if (flag11) {
                                n50 = parentCenterCy;
                                n51 = parentCx;
                                n52 = eCenterCy;
                                n17 = eCx;
                            }
                            if (n52 < n50) {
                                n8 = n50;
                                n50 = n52;
                                n52 = n8;
                                n9 = n51;
                                n51 = n17;
                                n17 = n9;
                            }
                            diff3 = n52 - n50;
                            diff4 = n17 - n51;
                            absDiff2 = Math.floor(cast((diff4 < 0 ? -diff4 : diff4), Int));
                            n13 = Math.floor(diff3 / 2.0);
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
                                        cellIdx2 = n14 + i * levelMap10.wid;
                                        if (cellIdx2 >= levelMap10.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            fastSpot2 = levelMap10.fastSpots[cellIdx2];
                                            if (fastSpot2 != null && (omitted2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << omitted2 != 0) { flag15 = true; } else { flag15 = false; }
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag12 = false;
                                        break;
                                    }
                                    diff5 = n13 - absDiff2;
                                    n13 = diff5;
                                    if (diff5 < 0) {
                                        n14 += n15;
                                        n13 += diff3;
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
                                        cellIdx3 = i2 + n14 * levelMap13.wid;
                                        if (cellIdx3 >= levelMap13.fastSpots.length) {
                                            flag18 = false;
                                        } else {
                                            fastSpot3 = levelMap13.fastSpots[cellIdx3];
                                            if (fastSpot3 != null && (omitted3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << omitted3 != 0) { flag18 = true; } else { flag18 = false; }
                                        }
                                    } else {
                                        flag18 = true;
                                    }
                                    if (!flag18) {
                                        flag12 = false;
                                        break;
                                    }
                                    diff6 = n13 - absDiff2;
                                    n13 = diff6;
                                    if (diff6 < 0) {
                                        n14 += n15;
                                        n13 += diff3;
                                    }
                                }
                            }
                            flag3 = flag12;
                        }
                    } else {
                        n25 = parentCx;
                        n26 = parentCenterCy;
                        n27 = eCx;
                        n28 = eCenterCy;
                        if (probeFlag) {
                            isPositionEmptyWithoutOneWay = parent4.isPositionEmptyWithoutOneWay;
                        } else {
                            isPositionEmptyWithoutOneWay = parent4.isPositionEmpty;
                        }
                        if (!(isPositionEmptyWithoutOneWay(parentCx, parentCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                            flag3 = false;
                        } else {
                            diff7 = eCenterCy - parentCenterCy;
                            diff8 = eCx - parentCx;
                            absDiff3 = (diff7 < 0 ? -diff7 : diff7);
                            absDiff4 = (diff8 < 0 ? -diff8 : diff8);
                            flag19 = absDiff3 > absDiff4;
                            if (flag19) {
                                n25 = parentCenterCy;
                                n26 = parentCx;
                                n27 = eCenterCy;
                                n28 = eCx;
                            }
                            if (n27 < n25) {
                                n33 = n25;
                                n25 = n27;
                                n27 = n33;
                                n34 = n26;
                                n26 = n28;
                                n28 = n34;
                            }
                            diff9 = n27 - n25;
                            diff10 = n28 - n26;
                            absDiff5 = Math.floor(cast((diff10 < 0 ? -diff10 : diff10), Int));
                            n38 = Math.floor(diff9 / 2.0);
                            n39 = n26;
                            n40 = (n26 < n28 ? 1 : -1);
                            flag20 = true;
                            if (flag19) {
                                for (i3 in n25...(n27 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(n39, i3)) {
                                        flag20 = false;
                                        break;
                                    }
                                    diff11 = n38 - absDiff5;
                                    n38 = diff11;
                                    if (diff11 < 0) {
                                        n39 += n40;
                                        n38 += diff9;
                                    }
                                }
                            } else {
                                for (i4 in n25...(n27 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n39)) {
                                        flag20 = false;
                                        break;
                                    }
                                    diff12 = n38 - absDiff5;
                                    n38 = diff12;
                                    if (diff12 < 0) {
                                        n39 += n40;
                                        n38 += diff9;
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
                if (e.cd.has("owlTarget") && !e.cd.has("owlTargetId" + this.__uid)) {
                    secondChoice = e;
                } else {
                    this.target = e;
                    e1Cd4 = e.cd;
                    e1Cd2 = e.cd;
                    frames = 0.8 * e.cd.baseFps;
                    fastCheck = e1Cd4.fastCheck;
                    if (e1Cd4.has("owlTarget")) {
                        flag21 = true;
                    } else {
                        e1Cd4.setF("owlTarget", frames, false);
                        flag21 = false;
                    }
                    if (!flag21) {
                        e1Cd5 = e.cd;
                        uid = this.__uid;
                        n45 = -1906311168 | (this.__uid & 2097151);
                        e1Cd3 = e.cd;
                        e1Cd5._setF(n45, 0.8 * e.cd.baseFps, false);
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
        super.fixedUpdate();
        var flag37: Bool;
        if (this.target != null) {
            var flag38: Bool;
            if (!this._level.game.hasCinematic()) {
                var parent2: Entity = this.parent;
                var target2: Entity = this.target;
                var dist: Float;
                if (target2 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (target2 == null) {
                        distSq = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var dx: Float = parent2.cx + parent2.xr - (target2.cx + target2.xr);
                        var parentCenterY: Float = parent2.cy + parent2.yr - ctlHalf * parent2.hei - (target2.cy + target2.yr - ctlHalf * target2.hei);
                        distSq = dx * dx + parentCenterY * parentCenterY;
                    }
                    dist = Math.sqrt(distSq);
                }
                if (this._baseInfCache == null) {
                    var item3: tool.InventItem = this.item;
                    itemData = (cast item3.getItemData());
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                flag38 = dist > cast(itemData.props.range, Float) * 1.33;
            } else {
                flag38 = true;
            }
            if (!flag38) {
                var parent3: Entity = this.parent;
                var target3: Entity = this.target;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = parent3;
                var hasColl: Bool;
                if (Std.is(target3, en.inter.Door) || Std.is(target3, en.active.EtheralDoorSocle)) {
                    var levelMap: level.LevelMap;
                    if (parent3._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = parent3._level.map;
                    }
                    var tr0_eCx: Int = target3.cx;
                    var tr0_eCy: Int = target3.cy;
                    hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    hasColl = false;
                }
                var tr0_var361_2: Bool;
                if (hasColl) {
                    tr0_var361_2 = parent3.sightCheckCase(target3.cx - 1, target3.cy, (null : Null<Int>)) || parent3.sightCheckCase(target3.cx + 1, target3.cy, (null : Null<Int>));
                } else {
                    var parentCx: Int = Std.int((parent3.cx + parent3.xr) * 24.0 / 24.0);
                    var parentCenterCy: Int = Std.int(((parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5) / 24.0);
                    var targetCx: Int = Std.int((target3.cx + target3.xr) * 24.0 / 24.0);
                    var targetCenterCy: Int = Std.int(((target3.cy + target3.yr) * 24.0 - target3.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = parentCx;
                        var tr0_var29: Int = parentCenterCy;
                        var tr0_var30: Int = targetCx;
                        var tr0_var31: Int = targetCenterCy;
                        var levelMap: level.LevelMap;
                        if ((parent3 : Entity)._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = (parent3 : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(parentCx >= 0 && parentCx < levelMap.wid && parentCenterCy >= 0 && parentCenterCy < levelMap.hei) || levelMap.hasColl(parentCx, parentCenterCy) && levelMap.collisions[parentCx + parentCenterCy * levelMap.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var levelMap: level.LevelMap;
                                if ((parent3 : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (parent3 : Entity)._level.map;
                                }
                                if (parentCx >= 0 && parentCx < levelMap.wid && parentCenterCy >= 0 && parentCenterCy < levelMap.hei) {
                                    if (levelMap.collisions[parentCx + parentCenterCy * levelMap.wid] & 8 != 0) {
                                        if (levelMap.hasColl(parentCx, parentCenterCy + 1)) {
                                            var tr0_rtIndex = parentCenterCy - 1;
                                            tr0_var37 = parentCx >= 0 && parentCx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[parentCx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                            var levelMap: level.LevelMap;
                            if ((parent3 : Entity)._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = (parent3 : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var cellIdx: Int = parentCx + parentCenterCy * levelMap.wid;
                            if (cellIdx >= levelMap.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            var levelMap: level.LevelMap;
                            if ((parent3 : Entity)._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = (parent3 : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(targetCx >= 0 && targetCx < levelMap.wid && targetCenterCy >= 0 && targetCenterCy < levelMap.hei) || levelMap.hasColl(targetCx, targetCenterCy) && levelMap.collisions[targetCx + targetCenterCy * levelMap.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var levelMap: level.LevelMap;
                                    if ((parent3 : Entity)._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = (parent3 : Entity)._level.map;
                                    }
                                    if (targetCx >= 0 && targetCx < levelMap.wid && targetCenterCy >= 0 && targetCenterCy < levelMap.hei) {
                                        if (levelMap.collisions[targetCx + targetCenterCy * levelMap.wid] & 8 != 0) {
                                            if (levelMap.hasColl(targetCx, targetCenterCy + 1)) {
                                                var tr0_rtIndex = targetCenterCy - 1;
                                                tr0_var44 = targetCx >= 0 && targetCx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[targetCx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                var levelMap: level.LevelMap;
                                if ((parent3 : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (parent3 : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = targetCx + targetCenterCy * levelMap.wid;
                                if (cellIdx >= levelMap.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                    if (fastSpot != null && (tr0_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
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
                            var diff: Int = targetCenterCy - parentCenterCy;
                            var diff2: Int = targetCx - parentCx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var350: Bool = absDiff > absDiff2;
                            if (tr0_var350) {
                                tr0_var127 = parentCenterCy;
                                tr0_var29 = parentCx;
                                tr0_var30 = targetCenterCy;
                                tr0_var31 = targetCx;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var diff3: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int;
                            var diff4: Int = tr0_var31 - tr0_var29;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var360: Int = Math.floor(diff3 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    var levelMap: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr0_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr0_var49 + i * levelMap.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var levelMap: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                                if (levelMap.collisions[tr0_var49 + i * levelMap.wid] & 8 != 0) {
                                                    if (levelMap.hasColl(tr0_var49, i + 1)) {
                                                        var tr0_rtIndex = i - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[tr0_var49 + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = tr0_var49 + i * levelMap.wid;
                                        if (cellIdx >= levelMap.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                            if (fastSpot != null && (tr0_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    var levelMap: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei ? levelMap.collisions[i + tr0_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr0_var49 * levelMap.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var levelMap: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr0_rtOwner0._level.map;
                                            }
                                            if (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) {
                                                if (levelMap.collisions[i + tr0_var49 * levelMap.wid] & 8 != 0) {
                                                    if (levelMap.hasColl(i, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = i >= 0 && i < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[i + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = i + tr0_var49 * levelMap.wid;
                                        if (cellIdx >= levelMap.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                            if (fastSpot != null && (tr0_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = parentCx;
                        var tr0_var599: Int = parentCenterCy;
                        var tr0_var600: Int = targetCx;
                        var tr0_var601: Int = targetCenterCy;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? parent3.isPositionEmptyWithoutOneWay : parent3.isPositionEmpty);
                        if (!(tr0_var61(parentCx, parentCenterCy) && tr0_var61(targetCx, targetCenterCy))) {
                            tr0_var361_2 = false;
                        } else {
                            var diff: Int = targetCenterCy - parentCenterCy;
                            var diff2: Int = targetCx - parentCx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var611: Bool = absDiff > absDiff2;
                            if (tr0_var611) {
                                tr0_var598 = parentCenterCy;
                                tr0_var599 = parentCx;
                                tr0_var600 = targetCenterCy;
                                tr0_var601 = targetCx;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var diff3: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int;
                            var diff4: Int = tr0_var601 - tr0_var599;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var623: Int = Math.floor(diff3 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, i)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(i, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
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
        if (this.target != null && this.target.cd.has("owlTarget") && !this.target.cd.has("owlTargetId" + this.__uid) && !this.cd.hasSetS("avoidSameTarget", 0.3, false)) {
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
                var parentY: Float = (parent6.cy + parent6.yr) * 24.0;
                if (this._baseInfCache == null) {
                    var item4: tool.InventItem = this.item;
                    itemData2 = (cast item4.getItemData());
                    this._baseInfCache = itemData2;
                } else {
                    itemData2 = this._baseInfCache;
                }
                var value6: Float = parentY - cast(itemData2.props.distance, Float) * 24.0;
                var value7: Float = Math.random() * 20.0;
                this.tx = tx;
                this.ty = value6 - value7 + (this.petIdx : Int) % 2 * -24;
            }
            var xPx: Float = (this.cx + this.xr) * 24.0;
            var yPx: Float = (this.cy + this.yr) * 24.0;
            var tx2: Float = this.tx;
            var ty2: Float = this.ty;
            var d: Float = Math.sqrt((xPx - tx2) * (xPx - tx2) + (yPx - ty2) * (yPx - ty2));
            if (d > 5.0) {
                var farDist: Int = 240;
                var a: Float = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                var dx2: Float = (this : Owl).dx;
                var cosVal: Float = Math.cos(a);
                if (this.cd != null && this.cd.has("buffed")) {
                    if (this._buffedInfCache != null) {
                        buffedInfCache = this._buffedInfCache;
                    } else {
                        if (this._baseInfCache == null) {
                            var item5: tool.InventItem = this.item;
                            itemData3 = (cast item5.getItemData());
                            this._baseInfCache = itemData3;
                        } else {
                            itemData3 = this._baseInfCache;
                        }
                        commonProps2 = itemData3.commonProps;
                        item6 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                        if (item6 == null) {
                            if (this._baseInfCache == null) {
                                var item7: tool.InventItem = this.item;
                                itemData4 = (cast item7.getItemData());
                                this._baseInfCache = itemData4;
                                buffedInfCache = itemData4;
                            } else {
                                buffedInfCache = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                var item8: tool.InventItem = this.item;
                                itemData5 = (cast item8.getItemData());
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
                        itemData6 = (cast item10.getItemData());
                        this._baseInfCache = itemData6;
                        buffedInfCache = itemData6;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                }
                var value11: Float = cosVal * cast(buffedInfCache.props.speed, Float);
                if (this._baseInfCache == null) {
                    var item11: tool.InventItem = this.item;
                    itemData7 = (cast item11.getItemData());
                    this._baseInfCache = itemData7;
                } else {
                    itemData7 = this._baseInfCache;
                }
                var value12: Float = d / farDist;
                (this : Owl).dx = dx2 + value11 * (1.0 + cast(itemData7.props.bonus, Float) * (value12 < 0.0 ? 0.0 : (value12 > 1.0 ? 1.0 : value12)));
                var dy2: Float = (this : Owl).dy;
                var sinVal: Float = Math.sin(a);
                if (this.cd != null && this.cd.has("buffed")) {
                    if (this._buffedInfCache != null) {
                        buffedInfCache2 = this._buffedInfCache;
                    } else {
                        if (this._baseInfCache == null) {
                            var item12: tool.InventItem = this.item;
                            itemData8 = (cast item12.getItemData());
                            this._baseInfCache = itemData8;
                        } else {
                            itemData8 = this._baseInfCache;
                        }
                        commonProps4 = itemData8.commonProps;
                        item13 = (cast ((cast commonProps4 : Data.Item_commonProps).item));
                        if (item13 == null) {
                            if (this._baseInfCache == null) {
                                var item14: tool.InventItem = this.item;
                                itemData9 = (cast item14.getItemData());
                                this._baseInfCache = itemData9;
                                buffedInfCache2 = itemData9;
                            } else {
                                buffedInfCache2 = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                var item15: tool.InventItem = this.item;
                                itemData10 = (cast item15.getItemData());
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
                        itemData11 = (cast item17.getItemData());
                        this._baseInfCache = itemData11;
                        buffedInfCache2 = itemData11;
                    } else {
                        buffedInfCache2 = this._baseInfCache;
                    }
                }
                var value14: Float = sinVal * cast(buffedInfCache2.props.speed, Float);
                if (this._baseInfCache == null) {
                    var item18: tool.InventItem = this.item;
                    itemData12 = (cast item18.getItemData());
                    this._baseInfCache = itemData12;
                } else {
                    itemData12 = this._baseInfCache;
                }
                var value15: Float = d / farDist;
                (this : Owl).dy = dy2 + value14 * (1.0 + cast(itemData12.props.bonus, Float) * (value15 < 0.0 ? 0.0 : (value15 > 1.0 ? 1.0 : value15)));
            }
            if (d <= 30.0) {
                if (this.cd != null && this.cd.has("buffed")) {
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
            if (!this._level.game.hasCinematic() && !this.cd.has("atkLock") && this.target != null && this.shoot.isReady()) {
                var target8: Entity = this.target;
                var tr1_rtFlag0:Bool = false;
                var tr1_rtLimit0:Null<Int> = null;
                var tr1_rtOwner0:Entity = this;
                var hasColl: Bool;
                if (Std.is(target8, en.inter.Door) || Std.is(target8, en.active.EtheralDoorSocle)) {
                    var levelMap: level.LevelMap;
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    var tr1_eCx: Int = target8.cx;
                    var tr1_eCy: Int = target8.cy;
                    hasColl = levelMap.hasColl(tr1_eCx, tr1_eCy);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    tr1_var361_2 = super.sightCheckCase(target8.cx - 1, target8.cy, (null : Null<Int>)) || super.sightCheckCase(target8.cx + 1, target8.cy, (null : Null<Int>));
                } else {
                    var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var targetCx: Int = Std.int((target8.cx + target8.xr) * 24.0 / 24.0);
                    var targetCenterCy: Int = Std.int(((target8.cy + target8.yr) * 24.0 - target8.hei * 0.5) / 24.0);
                    if (tr1_rtLimit0 != null) {
                        var tr1_var127: Int = cx;
                        var tr1_var29: Int = centerCy;
                        var tr1_var30: Int = targetCx;
                        var tr1_var31: Int = targetCenterCy;
                        var levelMap: level.LevelMap;
                        if ((this : Entity)._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = (this : Entity)._level.map;
                        }
                        var tr1_var37: Bool;
                        if (!(cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) || levelMap.hasColl(cx, centerCy) && levelMap.collisions[cx + centerCy * levelMap.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                var levelMap: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (this : Entity)._level.map;
                                }
                                if (cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) {
                                    if (levelMap.collisions[cx + centerCy * levelMap.wid] & 8 != 0) {
                                        if (levelMap.hasColl(cx, centerCy + 1)) {
                                            var tr1_rtIndex = centerCy - 1;
                                            tr1_var37 = cx >= 0 && cx < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[cx + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                            var levelMap: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = (this : Entity)._level.map;
                            }
                            var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                            var cellIdx: Int = cx + centerCy * levelMap.wid;
                            if (cellIdx >= levelMap.fastSpots.length) {
                                tr1_var40 = false;
                            } else {
                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                if (fastSpot != null && (tr1_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                            }
                        } else {
                            tr1_var40 = true;
                        }
                        var tr1_var341: Bool;
                        if (tr1_var40) {
                            var levelMap: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = (this : Entity)._level.map;
                            }
                            var tr1_var44: Bool;
                            if (!(targetCx >= 0 && targetCx < levelMap.wid && targetCenterCy >= 0 && targetCenterCy < levelMap.hei) || levelMap.hasColl(targetCx, targetCenterCy) && levelMap.collisions[targetCx + targetCenterCy * levelMap.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    var levelMap: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = (this : Entity)._level.map;
                                    }
                                    if (targetCx >= 0 && targetCx < levelMap.wid && targetCenterCy >= 0 && targetCenterCy < levelMap.hei) {
                                        if (levelMap.collisions[targetCx + targetCenterCy * levelMap.wid] & 8 != 0) {
                                            if (levelMap.hasColl(targetCx, targetCenterCy + 1)) {
                                                var tr1_rtIndex = targetCenterCy - 1;
                                                tr1_var44 = targetCx >= 0 && targetCx < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[targetCx + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                var levelMap: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (this : Entity)._level.map;
                                }
                                var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                var cellIdx: Int = targetCx + targetCenterCy * levelMap.wid;
                                if (cellIdx >= levelMap.fastSpots.length) {
                                    tr1_var45 = false;
                                } else {
                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                    if (fastSpot != null && (tr1_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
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
                            var diff: Int = targetCenterCy - centerCy;
                            var diff2: Int = targetCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr1_var350: Bool = absDiff > absDiff2;
                            if (tr1_var350) {
                                tr1_var127 = centerCy;
                                tr1_var29 = cx;
                                tr1_var30 = targetCenterCy;
                                tr1_var31 = targetCx;
                            }
                            if (tr1_var30 < tr1_var127) {
                                var tr1_var351: Int = tr1_var127;
                                tr1_var127 = tr1_var30;
                                tr1_var30 = tr1_var351;
                                var tr1_var352: Int = tr1_var29;
                                tr1_var29 = tr1_var31;
                                tr1_var31 = tr1_var352;
                            }
                            var diff3: Int = tr1_var30 - tr1_var127;
                            var tr1_var354: Int;
                            var diff4: Int = tr1_var31 - tr1_var29;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr1_var360: Int = Math.floor(diff3 / 2.0);
                            var tr1_var49: Int = tr1_var29;
                            var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                            var tr1_var361: Bool = true;
                            if (tr1_var350) {
                                for (i in tr1_var127...(tr1_var30 + 1)) {
                                    var levelMap: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var58: Bool;
                                    if (!(tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr1_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr1_var49 + i * levelMap.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var levelMap: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                                if (levelMap.collisions[tr1_var49 + i * levelMap.wid] & 8 != 0) {
                                                    if (levelMap.hasColl(tr1_var49, i + 1)) {
                                                        var tr1_rtIndex = i - 1;
                                                        tr1_var58 = tr1_var49 >= 0 && tr1_var49 < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[tr1_var49 + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                        var levelMap: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                        var cellIdx: Int = tr1_var49 + i * levelMap.wid;
                                        if (cellIdx >= levelMap.fastSpots.length) {
                                            tr1_var60 = false;
                                        } else {
                                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                            if (fastSpot != null && (tr1_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                        }
                                    } else {
                                        tr1_var60 = true;
                                    }
                                    if (!tr1_var60) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr1_var360 - absDiff4;
                                    tr1_var360 = diff;
                                    if (diff < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr1_var127...(tr1_var30 + 1)) {
                                    var levelMap: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var571: Bool;
                                    if (!(i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei ? levelMap.collisions[i + tr1_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr1_var49 * levelMap.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var levelMap: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr1_rtOwner0._level.map;
                                            }
                                            if (i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei) {
                                                if (levelMap.collisions[i + tr1_var49 * levelMap.wid] & 8 != 0) {
                                                    if (levelMap.hasColl(i, tr1_var49 + 1)) {
                                                        var tr1_rtIndex = tr1_var49 - 1;
                                                        tr1_var571 = i >= 0 && i < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[i + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                        var levelMap: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                        var cellIdx: Int = i + tr1_var49 * levelMap.wid;
                                        if (cellIdx >= levelMap.fastSpots.length) {
                                            tr1_var581 = false;
                                        } else {
                                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                            if (fastSpot != null && (tr1_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                        }
                                    } else {
                                        tr1_var581 = true;
                                    }
                                    if (!tr1_var581) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr1_var360 - absDiff4;
                                    tr1_var360 = diff;
                                    if (diff < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += diff3;
                                    }
                                }
                            }
                            tr1_var361_2 = tr1_var361;
                        }
                    } else {
                        var tr1_var598: Int = cx;
                        var tr1_var599: Int = centerCy;
                        var tr1_var600: Int = targetCx;
                        var tr1_var601: Int = targetCenterCy;
                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr1_var61(cx, centerCy) && tr1_var61(targetCx, targetCenterCy))) {
                            tr1_var361_2 = false;
                        } else {
                            var diff: Int = targetCenterCy - centerCy;
                            var diff2: Int = targetCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr1_var611: Bool = absDiff > absDiff2;
                            if (tr1_var611) {
                                tr1_var598 = centerCy;
                                tr1_var599 = cx;
                                tr1_var600 = targetCenterCy;
                                tr1_var601 = targetCx;
                            }
                            if (tr1_var600 < tr1_var598) {
                                var tr1_var612: Int = tr1_var598;
                                tr1_var598 = tr1_var600;
                                tr1_var600 = tr1_var612;
                                var tr1_var613: Int = tr1_var599;
                                tr1_var599 = tr1_var601;
                                tr1_var601 = tr1_var613;
                            }
                            var diff3: Int = tr1_var600 - tr1_var598;
                            var tr1_var615: Int;
                            var diff4: Int = tr1_var601 - tr1_var599;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr1_var623: Int = Math.floor(diff3 / 2.0);
                            var tr1_var624: Int = tr1_var599;
                            var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                            var tr1_var626: Bool = true;
                            if (tr1_var611) {
                                for (i in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var624, i)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr1_var623 - absDiff4;
                                    tr1_var623 = diff;
                                    if (diff < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(i, tr1_var624)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr1_var623 - absDiff4;
                                    tr1_var623 = diff;
                                    if (diff < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += diff3;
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
