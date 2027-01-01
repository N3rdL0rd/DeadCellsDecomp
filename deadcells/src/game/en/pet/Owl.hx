// This file has been completely decompiled.
package en.pet;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Weapon;
import en.Active;

class Owl extends en.Pet {
    public static var __eclids: Array<Int> = [43822, 48197, 38538];

    @:s public var color: Int = 2415519;
    @:s public var tx: Float;
    @:s public var ty: Float;
    public var shoot: OldSkill;
    public var onFront: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, p: Entity, i: tool.InventItem) {
        var itemData: Data.Item;
        super(lvl, x, y, p, i);
        super.disableAllPhysics();
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        if (this._baseInfCache == null) {
            var item: tool.InventItem = this.item;
            itemData = (item.getItemData());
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
        var itemData: Data.Item;
        var itemData2: Data.Item;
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
            itemData = (item21._itemData);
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
            itemData2 = (item22._itemData);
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
        var buffedInfCache: Data.Item;
        var itemData2: String;
        var baseInfCache: Data.Item;
        var commonProps2: Data.Item_commonProps;
        var item4: Data.Item;
        var item: Data.Item;
        var baseInfCache2: Data.Item;
        var item2: Data.Item;
        var buffedInfCache2: Data.Item;
        var baseInfCache3: Data.Item;
        var commonProps4: Data.Item_commonProps;
        var item9: Data.Item;
        var item23: Data.Item;
        var baseInfCache4: Data.Item;
        var item24: Data.Item;
        var buffedInfCache3: Data.Item;
        var baseInfCache5: Data.Item;
        var commonProps6: Data.Item_commonProps;
        var item14: Data.Item;
        var item25: Data.Item;
        var baseInfCache6: Data.Item;
        var baseInfCache7: Data.Item;
        var baseInfCache8: Data.Item;
        var baseInfCache9: Data.Item;
        this.cancelVelocities();
        (cast this.parent : en.Hero).onInvisibilityBreakingAction();
        var item26: tool.InventItem;
        var item27: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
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
                    baseInfCache = this._baseInfCache = (item3._itemData);
                } else {
                    baseInfCache = this._baseInfCache;
                }
                commonProps2 = baseInfCache.commonProps;
                item4 = (cast (commonProps2.item));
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
                        item = this._baseInfCache = (item5._itemData);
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
                        baseInfCache2 = this._baseInfCache = (item6._itemData);
                    } else {
                        baseInfCache2 = this._baseInfCache;
                    }
                    buffedInfCache = this._buffedInfCache = (cast (baseInfCache2.commonProps.item));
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
                item2 = this._baseInfCache = (item26._itemData);
                buffedInfCache = item2;
            } else {
                buffedInfCache = this._baseInfCache;
            }
        }
        var propsEffectCharge: Null<Float> = buffedInfCache.props.effectCharge;
        var item28: tool.InventItem;
        var item29: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind15: tool.InventItemKind;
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
                    baseInfCache3 = this._baseInfCache = (item8._itemData);
                } else {
                    baseInfCache3 = this._baseInfCache;
                }
                commonProps4 = baseInfCache3.commonProps;
                item9 = (cast (commonProps4.item));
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
                        item23 = this._baseInfCache = (item10._itemData);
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
                        baseInfCache4 = this._baseInfCache = (item11._itemData);
                    } else {
                        baseInfCache4 = this._baseInfCache;
                    }
                    buffedInfCache2 = this._buffedInfCache = (cast (baseInfCache4.commonProps.item));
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
                item24 = this._baseInfCache = (item28._itemData);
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
                    baseInfCache5 = this._baseInfCache = (item13._itemData);
                } else {
                    baseInfCache5 = this._baseInfCache;
                }
                commonProps6 = baseInfCache5.commonProps;
                item14 = (cast (commonProps6.item));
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
                        item25 = this._baseInfCache = (item15._itemData);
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
                        baseInfCache6 = this._baseInfCache = (item16._itemData);
                    } else {
                        baseInfCache6 = this._baseInfCache;
                    }
                    buffedInfCache3 = this._buffedInfCache = (cast (baseInfCache6.commonProps.item));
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
                baseInfCache7 = this._baseInfCache = (item30._itemData);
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
            var b: en.Bullet = en.Bullet.shoot(this.parent, atk, shootAng, 0.9, "smallArrow");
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
                baseInfCache8 = this._baseInfCache = (item19._itemData);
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
            baseInfCache9 = this._baseInfCache = (item20._itemData);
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
        var buffedInfCache: Data.Item;
        var item3: tool.InventItem;
        var itemData: Data.Item;
        var item5: tool.InventItem;
        var itemData2: Data.Item;
        var item6: tool.InventItem;
        var itemData3: Data.Item;
        var commonProps3: Data.Item_commonProps;
        var item7: Data.Item;
        var buffedInfCache2: Data.Item;
        var item8: tool.InventItem;
        var itemData4: Data.Item;
        var item10: tool.InventItem;
        var itemData5: Data.Item;
        var item11: tool.InventItem;
        var itemData6: Data.Item;
        var commonProps5: Data.Item_commonProps;
        var item12: Data.Item;
        var buffedInfCache3: Data.Item;
        var item13: tool.InventItem;
        var itemData7: Data.Item;
        var commonProps6: Data.Item_commonProps;
        var item14: Data.Item;
        var item15: tool.InventItem;
        var itemData8: Data.Item;
        var item16: tool.InventItem;
        var itemData9: Data.Item;
        var commonProps7: Data.Item_commonProps;
        var item17: Data.Item;
        var item18: tool.InventItem;
        var itemData10: Data.Item;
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
                itemData = (item3.getItemData());
                this._baseInfCache = itemData;
            } else {
                itemData = this._baseInfCache;
            }
            var commonProps2: Data.Item_commonProps = itemData.commonProps;
            var item4: Data.Item = (cast (commonProps2.item));
            if (item4 == null) {
                if (this._baseInfCache == null) {
                    item5 = this.item;
                    itemData2 = (item5.getItemData());
                    this._baseInfCache = itemData2;
                    buffedInfCache = itemData2;
                } else {
                    buffedInfCache = this._baseInfCache;
                }
            } else {
                if (this._baseInfCache == null) {
                    item6 = this.item;
                    itemData3 = (item6.getItemData());
                    this._baseInfCache = itemData3;
                } else {
                    itemData3 = this._baseInfCache;
                }
                commonProps3 = itemData3.commonProps;
                item7 = (cast (commonProps3.item));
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
                itemData4 = (item8.getItemData());
                this._baseInfCache = itemData4;
            } else {
                itemData4 = this._baseInfCache;
            }
            var commonProps4: Data.Item_commonProps = itemData4.commonProps;
            var item9: Data.Item = (cast (commonProps4.item));
            if (item9 == null) {
                if (this._baseInfCache == null) {
                    item10 = this.item;
                    itemData5 = (item10.getItemData());
                    this._baseInfCache = itemData5;
                    buffedInfCache2 = itemData5;
                } else {
                    buffedInfCache2 = this._baseInfCache;
                }
            } else {
                if (this._baseInfCache == null) {
                    item11 = this.item;
                    itemData6 = (item11.getItemData());
                    this._baseInfCache = itemData6;
                } else {
                    itemData6 = this._baseInfCache;
                }
                commonProps5 = itemData6.commonProps;
                item12 = (cast (commonProps5.item));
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
                    itemData7 = (item13.getItemData());
                    this._baseInfCache = itemData7;
                } else {
                    itemData7 = this._baseInfCache;
                }
                commonProps6 = itemData7.commonProps;
                item14 = (cast (commonProps6.item));
                if (item14 == null) {
                    if (this._baseInfCache == null) {
                        item15 = this.item;
                        itemData8 = (item15.getItemData());
                        this._baseInfCache = itemData8;
                        buffedInfCache3 = itemData8;
                    } else {
                        buffedInfCache3 = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item16 = this.item;
                        itemData9 = (item16.getItemData());
                        this._baseInfCache = itemData9;
                    } else {
                        itemData9 = this._baseInfCache;
                    }
                    commonProps7 = itemData9.commonProps;
                    item17 = (cast (commonProps7.item));
                    this._buffedInfCache = item17;
                    buffedInfCache3 = item17;
                }
            }
        } else {
            if (this._baseInfCache == null) {
                item18 = this.item;
                itemData10 = (item18.getItemData());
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
        var itemData: Data.Item;
        var itemData2: Data.Item;
        var buffedInfCache: Data.Item;
        var item5: tool.InventItem;
        var itemData3: Data.Item;
        var commonProps2: Data.Item_commonProps;
        var item6: Data.Item;
        var item7: tool.InventItem;
        var itemData4: Data.Item;
        var item8: tool.InventItem;
        var itemData5: Data.Item;
        var commonProps3: Data.Item_commonProps;
        var item9: Data.Item;
        var item10: tool.InventItem;
        var itemData6: Data.Item;
        super.onDebuff(buffItem);
        var shoot: OldSkill = this.shoot;
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            itemData = (item3.getItemData());
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsEffectCharge: Null<Float> = itemData.props.effectCharge;
        if (this._baseInfCache == null) {
            var item4: tool.InventItem = this.item;
            itemData2 = (item4.getItemData());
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
                    itemData3 = (item5.getItemData());
                    this._baseInfCache = itemData3;
                } else {
                    itemData3 = this._baseInfCache;
                }
                commonProps2 = itemData3.commonProps;
                item6 = (cast (commonProps2.item));
                if (item6 == null) {
                    if (this._baseInfCache == null) {
                        item7 = this.item;
                        itemData4 = (item7.getItemData());
                        this._baseInfCache = itemData4;
                        buffedInfCache = itemData4;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item8 = this.item;
                        itemData5 = (item8.getItemData());
                        this._baseInfCache = itemData5;
                    } else {
                        itemData5 = this._baseInfCache;
                    }
                    commonProps3 = itemData5.commonProps;
                    item9 = (cast (commonProps3.item));
                    this._buffedInfCache = item9;
                    buffedInfCache = item9;
                }
            }
        } else {
            if (this._baseInfCache == null) {
                item10 = this.item;
                itemData6 = (item10.getItemData());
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
        super.postUpdate();
        var levelMap: LevelMap = this.getLevelMap();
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
            var levelMap2: LevelMap = this.getLevelMap();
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
            var levelMap3: LevelMap = this.getLevelMap();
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
        var itemData: Data.Item;
        var props: Data.Item_props;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var e1Cd4: tool.Cooldown;
        var e1Cd2: tool.Cooldown;
        var frames: Float;
        var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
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
            var flag: Bool;
            if (e.life > 0 && !e.destroyed && Std.is(e, en.Mob) && e.canBeHitBy(this.parent)) {
                if (e.affects[28].length <= 0) {
                    if (e.affects[76].length <= 0) {
                        var parent3: Entity = this.parent;
                        var dist: Float;
                        if (e == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (e == null) {
                                distSq = 99999.0;
                            } else {
                                var e1Xr: Float = e.xr;
                                var dx: Float = (parent3.cx + parent3.xr) - (e.cx + e.xr);
                                var parentCenterY: Float = (parent3.cy + parent3.yr) - 0.020833333333333332 * parent3.hei;
                                var eCenterY: Float = (e.cy + e.yr) - 0.020833333333333332 * e.hei;
                                distSq = dx * dx + (parentCenterY - eCenterY) * (parentCenterY - eCenterY);
                            }
                            dist = Math.sqrt(distSq);
                        }
                        if (this._baseInfCache == null) {
                            var item: tool.InventItem;
                            item = this.item;
                            itemData = (item.getItemData());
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
            var flag3: Bool;
            if (flag) {
                flag3 = this.parent.sightCheck(e, probeFlag);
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
                    var flag21: Bool;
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
        var itemData: Data.Item;
        var itemData2: Data.Item;
        var buffedInfCache: Data.Item;
        var itemData3: Data.Item;
        var commonProps2: Data.Item_commonProps;
        var item6: Data.Item;
        var itemData4: Data.Item;
        var itemData5: Data.Item;
        var commonProps3: Data.Item_commonProps;
        var item9: Data.Item;
        var itemData6: Data.Item;
        var itemData7: Data.Item;
        var buffedInfCache2: Data.Item;
        var itemData8: Data.Item;
        var commonProps4: Data.Item_commonProps;
        var item13: Data.Item;
        var itemData9: Data.Item;
        var itemData10: Data.Item;
        var commonProps5: Data.Item_commonProps;
        var item16: Data.Item;
        var itemData11: Data.Item;
        var itemData12: Data.Item;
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
                    itemData = (item3.getItemData());
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                flag38 = dist > cast(itemData.props.range, Float) * 1.33;
            } else {
                flag38 = true;
            }
            if (!flag38) {
                var target3: Entity = this.target;
                var tr0_var361_2: Bool;
                tr0_var361_2 = this.parent.sightCheck(target3);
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
                    itemData2 = (item4.getItemData());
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
                            itemData3 = (item5.getItemData());
                            this._baseInfCache = itemData3;
                        } else {
                            itemData3 = this._baseInfCache;
                        }
                        commonProps2 = itemData3.commonProps;
                        item6 = (cast (commonProps2.item));
                        if (item6 == null) {
                            if (this._baseInfCache == null) {
                                var item7: tool.InventItem = this.item;
                                itemData4 = (item7.getItemData());
                                this._baseInfCache = itemData4;
                                buffedInfCache = itemData4;
                            } else {
                                buffedInfCache = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                var item8: tool.InventItem = this.item;
                                itemData5 = (item8.getItemData());
                                this._baseInfCache = itemData5;
                            } else {
                                itemData5 = this._baseInfCache;
                            }
                            commonProps3 = itemData5.commonProps;
                            item9 = (cast (commonProps3.item));
                            this._buffedInfCache = item9;
                            buffedInfCache = item9;
                        }
                    }
                } else {
                    if (this._baseInfCache == null) {
                        var item10: tool.InventItem = this.item;
                        itemData6 = (item10.getItemData());
                        this._baseInfCache = itemData6;
                        buffedInfCache = itemData6;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                }
                var value11: Float = cosVal * cast(buffedInfCache.props.speed, Float);
                if (this._baseInfCache == null) {
                    var item11: tool.InventItem = this.item;
                    itemData7 = (item11.getItemData());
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
                            itemData8 = (item12.getItemData());
                            this._baseInfCache = itemData8;
                        } else {
                            itemData8 = this._baseInfCache;
                        }
                        commonProps4 = itemData8.commonProps;
                        item13 = (cast (commonProps4.item));
                        if (item13 == null) {
                            if (this._baseInfCache == null) {
                                var item14: tool.InventItem = this.item;
                                itemData9 = (item14.getItemData());
                                this._baseInfCache = itemData9;
                                buffedInfCache2 = itemData9;
                            } else {
                                buffedInfCache2 = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                var item15: tool.InventItem = this.item;
                                itemData10 = (item15.getItemData());
                                this._baseInfCache = itemData10;
                            } else {
                                itemData10 = this._baseInfCache;
                            }
                            commonProps5 = itemData10.commonProps;
                            item16 = (cast (commonProps5.item));
                            this._buffedInfCache = item16;
                            buffedInfCache2 = item16;
                        }
                    }
                } else {
                    if (this._baseInfCache == null) {
                        var item17: tool.InventItem = this.item;
                        itemData11 = (item17.getItemData());
                        this._baseInfCache = itemData11;
                        buffedInfCache2 = itemData11;
                    } else {
                        buffedInfCache2 = this._baseInfCache;
                    }
                }
                var value14: Float = sinVal * cast(buffedInfCache2.props.speed, Float);
                if (this._baseInfCache == null) {
                    var item18: tool.InventItem = this.item;
                    itemData12 = (item18.getItemData());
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
                    this.dir = 1;
                } else {
                    if (this.tx <= (this.cx + this.xr) * 24.0 - 30.0) {
                        this.dir = -1;
                    }
                }
            }
            var tr1_var361_2: Bool;
            if (!this._level.game.hasCinematic() && !this.cd.has("atkLock") && this.target != null && this.shoot.isReady()) {
                var target8: Entity = this.target;
                tr1_var361_2 = this.sightCheck(target8);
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
