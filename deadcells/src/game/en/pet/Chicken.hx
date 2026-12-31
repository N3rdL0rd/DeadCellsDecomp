// This file has been completely decompiled.
package en.pet;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import tool.Cooldown.Weapon;
import en.Active;

class Chicken extends en.Pet {
    public static var __eclids: Array<Int> = [23224, 48197, 38538];

    @:s public var color: Int = 2415519;
    @:s public var tx: Float;
    @:s public var ty: Float;
    @:s public var delayedDirVal: Int = 0;
    public var shoot: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, p: Entity, i: tool.InventItem) {
        super(lvl, x, y, p, i);
        super.disableAllPhysics();
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("atkLock", 0.5 * this.cd.baseFps, false);
        this.stopFlight();
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, null, null, null, null, null, null, null);
        this.spr.get_anim().registerStateAnim("chickenFlyFront", 4, null, function(): Bool {
        var flag: Bool;
        var levelMap: LevelMap;
        var cx: Int;
        var cy: Int;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = (this._level == null ? null : this._level.map);
                    cx = this.cx;
                    cy = this.cy;
                    flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        return !flag && this.delayedDirVal != 0;
    });
        this.spr.get_anim().registerStateAnim("chickenFlySide", 3, null, function(): Bool {
        var flag: Bool;
        var levelMap: LevelMap;
        var cx: Int;
        var cy: Int;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = (this._level == null ? null : this._level.map);
                    cx = this.cx;
                    cy = this.cy;
                    flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        return !flag;
    });
        this.spr.get_anim().registerStateAnim("chickenPick", 2, null, () -> this.cd.has("picking"));
        this.spr.get_anim().registerStateAnim("chickenIdleFront", 1, null, () -> this.delayedDirVal != 0);
        this.spr.get_anim().registerStateAnim("chickenIdleSide", 0, null, null);
        this.sprScaleX = this.sprScaleY = 1.5;
        super.set_easeSpritePos(true);
    }

    public override function init(): Void {
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        super.init();
        this.shoot = new OldSkill("shoot", this, null);
        var shoot: OldSkill = this.shoot;
        var kindId: String;
        if (this._baseInfCache == null) {
            var item20: tool.InventItem = this.item;
            if (item20._itemData == null) {
                var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind12: tool.InventItemKind = item20.kind;
                switch (kind12) {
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
                item20._itemData = dataItem11.byId.get(kindId);
            }
            itemData = (cast item20._itemData);
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsEffectCharge2: Null<Float> = itemData.props.effectCharge;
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
            itemData2 = (cast item21._itemData);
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
        var enumParam2: String;
        var baseInfCache: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item5: Rows.ItemRow2;
        var item: Rows.ItemRow2;
        var baseInfCache2: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item8: Rows.ItemRow2;
        var item2: Rows.ItemRow2;
        var buffedInfCache2: Rows.ItemRow2;
        var baseInfCache3: Rows.ItemRow2;
        var commonProps4: Rows.ItemRowCommonProps;
        var item10: Rows.ItemRow2;
        var item22: Rows.ItemRow2;
        var baseInfCache4: Rows.ItemRow2;
        var commonProps5: Rows.ItemRowCommonProps;
        var item13: Rows.ItemRow2;
        var item23: Rows.ItemRow2;
        var buffedInfCache3: Rows.ItemRow2;
        var baseInfCache5: Rows.ItemRow2;
        var commonProps6: Rows.ItemRowCommonProps;
        var item15: Rows.ItemRow2;
        var item24: Rows.ItemRow2;
        var baseInfCache6: Rows.ItemRow2;
        var commonProps7: Rows.ItemRowCommonProps;
        var item18: Rows.ItemRow2;
        var item25: Rows.ItemRow2;
        var baseInfCache7: Rows.ItemRow2;
        this.cancelVelocities();
        var item26: tool.InventItem;
        var item27: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var chicken: en.pet.Chicken;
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
                                enumParam2 = id;
                            case Active(id):
                                enumParam2 = id;
                            case Talisman(id):
                                enumParam2 = id;
                            case BagItem(id):
                                enumParam2 = id;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(id):
                                enumParam2 = id;
                            case PreciousLoot(id):
                                enumParam2 = id;
                            case Meta(id):
                                enumParam2 = id;
                            case Perk(id):
                                enumParam2 = id;
                            case Skin(id):
                                enumParam2 = id;
                            case Head(id):
                                enumParam2 = id;
                            case Aspect(id):
                                enumParam2 = id;
                            case BossRushStatueUnlock(id):
                                enumParam2 = id;
                        }
                        item3._itemData = dataItem.byId.get(enumParam2);
                    }
                    baseInfCache = this._baseInfCache = (cast item3._itemData);
                } else {
                    baseInfCache = this._baseInfCache;
                }
                commonProps2 = baseInfCache.commonProps;
                item5 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                if (item5 == null) {
                    if (this._baseInfCache == null) {
                        var item6: tool.InventItem = this.item;
                        if (item6._itemData == null) {
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind3: tool.InventItemKind = item6.kind;
                            switch (kind3) {
                                case Weapon(id):
                                    enumParam2 = id;
                                case Active(id):
                                    enumParam2 = id;
                                case Talisman(id):
                                    enumParam2 = id;
                                case BagItem(id):
                                    enumParam2 = id;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(id):
                                    enumParam2 = id;
                                case PreciousLoot(id):
                                    enumParam2 = id;
                                case Meta(id):
                                    enumParam2 = id;
                                case Perk(id):
                                    enumParam2 = id;
                                case Skin(id):
                                    enumParam2 = id;
                                case Head(id):
                                    enumParam2 = id;
                                case Aspect(id):
                                    enumParam2 = id;
                                case BossRushStatueUnlock(id):
                                    enumParam2 = id;
                            }
                            item6._itemData = dataItem2.byId.get(enumParam2);
                        }
                        item = this._baseInfCache = (cast item6._itemData);
                        buffedInfCache = item;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        var item7: tool.InventItem = this.item;
                        if (item7._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind4: tool.InventItemKind = item7.kind;
                            switch (kind4) {
                                case Weapon(id):
                                    enumParam2 = id;
                                case Active(id):
                                    enumParam2 = id;
                                case Talisman(id):
                                    enumParam2 = id;
                                case BagItem(id):
                                    enumParam2 = id;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(id):
                                    enumParam2 = id;
                                case PreciousLoot(id):
                                    enumParam2 = id;
                                case Meta(id):
                                    enumParam2 = id;
                                case Perk(id):
                                    enumParam2 = id;
                                case Skin(id):
                                    enumParam2 = id;
                                case Head(id):
                                    enumParam2 = id;
                                case Aspect(id):
                                    enumParam2 = id;
                                case BossRushStatueUnlock(id):
                                    enumParam2 = id;
                            }
                            item7._itemData = dataItem3.byId.get(enumParam2);
                        }
                        baseInfCache2 = this._baseInfCache = (cast item7._itemData);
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
                            enumParam2 = id;
                        case Active(id):
                            enumParam2 = id;
                        case Talisman(id):
                            enumParam2 = id;
                        case BagItem(id):
                            enumParam2 = id;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(id):
                            enumParam2 = id;
                        case PreciousLoot(id):
                            enumParam2 = id;
                        case Meta(id):
                            enumParam2 = id;
                        case Perk(id):
                            enumParam2 = id;
                        case Skin(id):
                            enumParam2 = id;
                        case Head(id):
                            enumParam2 = id;
                        case Aspect(id):
                            enumParam2 = id;
                        case BossRushStatueUnlock(id):
                            enumParam2 = id;
                    }
                    item26._itemData = item27.byId.get(enumParam2);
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
        var kind14: tool.InventItemKind;
        var chicken2: en.pet.Chicken;
        if (this.cd != null && this.cd.has("buffed")) {
            if (this._buffedInfCache != null) {
                buffedInfCache2 = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    var item9: tool.InventItem = this.item;
                    if (item9._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind5: tool.InventItemKind = item9.kind;
                        switch (kind5) {
                            case Weapon(id):
                                enumParam2 = id;
                            case Active(id):
                                enumParam2 = id;
                            case Talisman(id):
                                enumParam2 = id;
                            case BagItem(id):
                                enumParam2 = id;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(id):
                                enumParam2 = id;
                            case PreciousLoot(id):
                                enumParam2 = id;
                            case Meta(id):
                                enumParam2 = id;
                            case Perk(id):
                                enumParam2 = id;
                            case Skin(id):
                                enumParam2 = id;
                            case Head(id):
                                enumParam2 = id;
                            case Aspect(id):
                                enumParam2 = id;
                            case BossRushStatueUnlock(id):
                                enumParam2 = id;
                        }
                        item9._itemData = dataItem4.byId.get(enumParam2);
                    }
                    baseInfCache3 = this._baseInfCache = (cast item9._itemData);
                } else {
                    baseInfCache3 = this._baseInfCache;
                }
                commonProps4 = baseInfCache3.commonProps;
                item10 = (cast ((cast commonProps4 : Data.Item_commonProps).item));
                if (item10 == null) {
                    if (this._baseInfCache == null) {
                        var item11: tool.InventItem = this.item;
                        if (item11._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind6: tool.InventItemKind = item11.kind;
                            switch (kind6) {
                                case Weapon(id):
                                    enumParam2 = id;
                                case Active(id):
                                    enumParam2 = id;
                                case Talisman(id):
                                    enumParam2 = id;
                                case BagItem(id):
                                    enumParam2 = id;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(id):
                                    enumParam2 = id;
                                case PreciousLoot(id):
                                    enumParam2 = id;
                                case Meta(id):
                                    enumParam2 = id;
                                case Perk(id):
                                    enumParam2 = id;
                                case Skin(id):
                                    enumParam2 = id;
                                case Head(id):
                                    enumParam2 = id;
                                case Aspect(id):
                                    enumParam2 = id;
                                case BossRushStatueUnlock(id):
                                    enumParam2 = id;
                            }
                            item11._itemData = dataItem5.byId.get(enumParam2);
                        }
                        item22 = this._baseInfCache = (cast item11._itemData);
                        buffedInfCache2 = item22;
                    } else {
                        buffedInfCache2 = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        var item12: tool.InventItem = this.item;
                        if (item12._itemData == null) {
                            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind7: tool.InventItemKind = item12.kind;
                            switch (kind7) {
                                case Weapon(id):
                                    enumParam2 = id;
                                case Active(id):
                                    enumParam2 = id;
                                case Talisman(id):
                                    enumParam2 = id;
                                case BagItem(id):
                                    enumParam2 = id;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(id):
                                    enumParam2 = id;
                                case PreciousLoot(id):
                                    enumParam2 = id;
                                case Meta(id):
                                    enumParam2 = id;
                                case Perk(id):
                                    enumParam2 = id;
                                case Skin(id):
                                    enumParam2 = id;
                                case Head(id):
                                    enumParam2 = id;
                                case Aspect(id):
                                    enumParam2 = id;
                                case BossRushStatueUnlock(id):
                                    enumParam2 = id;
                            }
                            item12._itemData = dataItem6.byId.get(enumParam2);
                        }
                        baseInfCache4 = this._baseInfCache = (cast item12._itemData);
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
                    kind14 = item28.kind;
                    switch (kind14) {
                        case Weapon(id):
                            enumParam2 = id;
                        case Active(id):
                            enumParam2 = id;
                        case Talisman(id):
                            enumParam2 = id;
                        case BagItem(id):
                            enumParam2 = id;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(id):
                            enumParam2 = id;
                        case PreciousLoot(id):
                            enumParam2 = id;
                        case Meta(id):
                            enumParam2 = id;
                        case Perk(id):
                            enumParam2 = id;
                        case Skin(id):
                            enumParam2 = id;
                        case Head(id):
                            enumParam2 = id;
                        case Aspect(id):
                            enumParam2 = id;
                        case BossRushStatueUnlock(id):
                            enumParam2 = id;
                    }
                    item28._itemData = item29.byId.get(enumParam2);
                }
                item23 = this._baseInfCache = (cast item28._itemData);
                buffedInfCache2 = item23;
            } else {
                buffedInfCache2 = this._baseInfCache;
            }
        }
        var t: Float = cast(propsEffectCharge, Float) + cast(buffedInfCache2.props.effectCD, Float);
        var parent: Entity = this.parent;
        var item14: tool.InventItem = this.item;
        var item30: tool.InventItem;
        var item31: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind15: tool.InventItemKind;
        var chicken3: en.pet.Chicken;
        if (this.cd != null && this.cd.has("buffed")) {
            if (this._buffedInfCache != null) {
                buffedInfCache3 = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    var item4: tool.InventItem = this.item;
                    if (item4._itemData == null) {
                        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind8: tool.InventItemKind = item4.kind;
                        switch (kind8) {
                            case Weapon(id):
                                enumParam2 = id;
                            case Active(id):
                                enumParam2 = id;
                            case Talisman(id):
                                enumParam2 = id;
                            case BagItem(id):
                                enumParam2 = id;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(id):
                                enumParam2 = id;
                            case PreciousLoot(id):
                                enumParam2 = id;
                            case Meta(id):
                                enumParam2 = id;
                            case Perk(id):
                                enumParam2 = id;
                            case Skin(id):
                                enumParam2 = id;
                            case Head(id):
                                enumParam2 = id;
                            case Aspect(id):
                                enumParam2 = id;
                            case BossRushStatueUnlock(id):
                                enumParam2 = id;
                        }
                        item4._itemData = dataItem7.byId.get(enumParam2);
                    }
                    baseInfCache5 = this._baseInfCache = (cast item4._itemData);
                } else {
                    baseInfCache5 = this._baseInfCache;
                }
                commonProps6 = baseInfCache5.commonProps;
                item15 = (cast ((cast commonProps6 : Data.Item_commonProps).item));
                if (item15 == null) {
                    if (this._baseInfCache == null) {
                        var item16: tool.InventItem = this.item;
                        if (item16._itemData == null) {
                            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind9: tool.InventItemKind = item16.kind;
                            switch (kind9) {
                                case Weapon(id):
                                    enumParam2 = id;
                                case Active(id):
                                    enumParam2 = id;
                                case Talisman(id):
                                    enumParam2 = id;
                                case BagItem(id):
                                    enumParam2 = id;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(id):
                                    enumParam2 = id;
                                case PreciousLoot(id):
                                    enumParam2 = id;
                                case Meta(id):
                                    enumParam2 = id;
                                case Perk(id):
                                    enumParam2 = id;
                                case Skin(id):
                                    enumParam2 = id;
                                case Head(id):
                                    enumParam2 = id;
                                case Aspect(id):
                                    enumParam2 = id;
                                case BossRushStatueUnlock(id):
                                    enumParam2 = id;
                            }
                            item16._itemData = dataItem8.byId.get(enumParam2);
                        }
                        item24 = this._baseInfCache = (cast item16._itemData);
                        buffedInfCache3 = item24;
                    } else {
                        buffedInfCache3 = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        var item17: tool.InventItem = this.item;
                        if (item17._itemData == null) {
                            var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind10: tool.InventItemKind = item17.kind;
                            switch (kind10) {
                                case Weapon(id):
                                    enumParam2 = id;
                                case Active(id):
                                    enumParam2 = id;
                                case Talisman(id):
                                    enumParam2 = id;
                                case BagItem(id):
                                    enumParam2 = id;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(id):
                                    enumParam2 = id;
                                case PreciousLoot(id):
                                    enumParam2 = id;
                                case Meta(id):
                                    enumParam2 = id;
                                case Perk(id):
                                    enumParam2 = id;
                                case Skin(id):
                                    enumParam2 = id;
                                case Head(id):
                                    enumParam2 = id;
                                case Aspect(id):
                                    enumParam2 = id;
                                case BossRushStatueUnlock(id):
                                    enumParam2 = id;
                            }
                            item17._itemData = dataItem9.byId.get(enumParam2);
                        }
                        baseInfCache6 = this._baseInfCache = (cast item17._itemData);
                    } else {
                        baseInfCache6 = this._baseInfCache;
                    }
                    buffedInfCache3 = this._buffedInfCache = (cast ((cast baseInfCache6.commonProps : Data.Item_commonProps).item));
                }
            }
        } else {
            if (this._baseInfCache == null) {
                item30 = this.item;
                if (item30._itemData == null) {
                    item31 = Data.item;
                    kind15 = item30.kind;
                    switch (kind15) {
                        case Weapon(id):
                            enumParam2 = id;
                        case Active(id):
                            enumParam2 = id;
                        case Talisman(id):
                            enumParam2 = id;
                        case BagItem(id):
                            enumParam2 = id;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(id):
                            enumParam2 = id;
                        case PreciousLoot(id):
                            enumParam2 = id;
                        case Meta(id):
                            enumParam2 = id;
                        case Perk(id):
                            enumParam2 = id;
                        case Skin(id):
                            enumParam2 = id;
                        case Head(id):
                            enumParam2 = id;
                        case Aspect(id):
                            enumParam2 = id;
                        case BossRushStatueUnlock(id):
                            enumParam2 = id;
                    }
                    item30._itemData = item31.byId.get(enumParam2);
                }
                item25 = this._baseInfCache = (cast item30._itemData);
                buffedInfCache3 = item25;
            } else {
                buffedInfCache3 = this._baseInfCache;
            }
        }
        var propsDps: Dynamic = buffedInfCache3.props.dps;
        var rpRng: libs.Rand = null;
        var rpMode: Bool = false;
        var propsDps3: Float;
        if (propsDps == null) {
            propsDps3 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(propsDps);
            switch (typeof) {
                case TInt, TFloat:
                    propsDps3 = cast(propsDps, Float);
                case TBool:
                    propsDps3 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(var38):
                    if (var38 == hl.types.ArrayBase) {
                        var propsDps2: Array<Float> = propsDps;
                        if (propsDps2.length == 1) {
                            if (!rpMode && !Cdb.NO_RANDOM) {
                                var propsDp: Float = propsDps2[0];
                                var value2: Float;
                                if (rpRng == null) {
                                    value2 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rpRng.seed * 16807.0) % 2147483647.0;
                                    rpRng.seed = seed;
                                    value2 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value3: Float = propsDp * value2;
                                var value4: Float;
                                if (Type.typeof(propsDps2[0]) == Type.ValueType.TInt) {
                                    value4 = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0)));
                                } else {
                                    value4 = value3;
                                }
                                propsDps3 = value4;
                            } else {
                                propsDps3 = propsDps2[0];
                            }
                        } else {
                            if (rpMode) {
                                propsDps3 = (propsDps2[0] + propsDps2[1]) * 0.5;
                            } else {
                                if (rpRng == null) {
                                    var propsDp2: Float = propsDps2[0];
                                    var rpHigh: Float = propsDps2[1];
                                    propsDps3 = propsDp2 + Math.random() * (rpHigh - propsDp2);
                                } else {
                                    var propsDp3: Float = propsDps2[0];
                                    var seed2: Float = (rpRng.seed * 16807.0) % 2147483647.0;
                                    rpRng.seed = seed2;
                                    propsDps3 = propsDp3 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsDps2[1] - propsDp3);
                                }
                            }
                        }
                    } else if (var38 == String) {
                        var propsDps4: String;
                        if (propsDps == null) {
                            propsDps4 = null;
                        } else {
                            propsDps4 = Std.string(propsDps);
                        }
                        enumParam2 = propsDps4.substr(1, 999);
                        propsDps3 = cast(Std.parseInt("0x" + enumParam2), Int);
                    } else {
                        propsDps3 = 0.0;
                    }
                default:
                    propsDps3 = 0.0;
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(parent, item14, propsDps3 * t * (1.0 + this.item.getDamageBonus()));
        var spd: Null<Float> = 0.8;
        if (spd == null) {
            spd = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.parent, atk, shootAng, spd, "smallArrow");
        b.init();
        var shootX: Float = this.get_shootX();
        var shootY: Float = this.get_shootY();
        b.initOrigin(shootX, shootY);
        if (this._baseInfCache == null) {
            var item19: tool.InventItem = this.item;
            if (item19._itemData == null) {
                var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind11: tool.InventItemKind = item19.kind;
                switch (kind11) {
                    case Weapon(id):
                        enumParam2 = id;
                    case Active(id):
                        enumParam2 = id;
                    case Talisman(id):
                        enumParam2 = id;
                    case BagItem(id):
                        enumParam2 = id;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(id):
                        enumParam2 = id;
                    case PreciousLoot(id):
                        enumParam2 = id;
                    case Meta(id):
                        enumParam2 = id;
                    case Perk(id):
                        enumParam2 = id;
                    case Skin(id):
                        enumParam2 = id;
                    case Head(id):
                        enumParam2 = id;
                    case Aspect(id):
                        enumParam2 = id;
                    case BossRushStatueUnlock(id):
                        enumParam2 = id;
                }
                item19._itemData = dataItem10.byId.get(enumParam2);
            }
            baseInfCache7 = this._baseInfCache = (cast item19._itemData);
        } else {
            baseInfCache7 = this._baseInfCache;
        }
        b.maxDist = cast(baseInfCache7.props.distance, Float) * 2.0 * 24.0;
        b.onScreenPadding = 150;
        if (this.cd != null && this.cd.has("buffed")) {
            b.tail = en.BulletTail.Line(16728064, 1.0, cast 2);
        }
        return;
    };
    }

    public function startFlight(): Void {
        var itemData: Rows.ItemRow2;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("flying", 99999.0 * this.cd.baseFps, false);
        this.hasGravity = false;
        this.collisionMode = CollisionMode.None;
        if (this._baseInfCache == null) {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsFrict: Null<Float> = itemData.props.frict;
        this.frict = cast(propsFrict, Float);
        this.dx *= 0.3;
        this.dy *= 0.3;
        super.setDepth(Const.DP_FOREGROUND);
    }

    public function stopFlight(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("flying");
        this.hasGravity = true;
        this.collisionMode = CollisionMode.Normal;
        this.frict = 0.3;
        if (this.spr != null) {
            super.setDepth(Const.DP_ROOM_MAIN);
        }
    }

    public function getBeneathPf(): Platform {
        var levelMap: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            levelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap2.hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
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
            return super.get_pf();
        }
        if (super.distToGroundCase() <= 3.0) {
            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
            var cx3: Int = this.cx;
            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
            var groundY: Int = levelMap5.getGroundY(this.cx, this.cy);
            return levelMap4.platformGrid[cx3 + groundY * levelMap4.wid];
        }
        return null;
    }

    public function delayedDir(d: Int): Void {
        if (this.dir == d || d == this.delayedDirVal || d == 0) {
            return;
        }
        this.delayedDirVal = d;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("delayedDir", 0.1 * this.cd.baseFps, false);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "delayedDir") {
            var dir: Int = (this.delayedDirVal >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
            this.delayedDirVal = 0;
        }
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
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("charging", 99999.0 * this.cd.baseFps, false);
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var item3: tool.InventItem = this.item;
        if (this._baseInfCache == null) {
            var item4: tool.InventItem = this.item;
            itemData = (cast item4.getItemData());
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        parent2.startCooldownForItem(item3, itemData.props.lock);
        this.startFlight();
        super.disableAllPhysics();
        if (this.target == null) {
            var parent3: Entity = this.parent;
            this.tx = (parent3.cx + parent3.xr) * 24.0 + this.parent.dir * 24 * 5;
            var parent4: Entity = this.parent;
            this.ty = (parent4.cy + parent4.yr) * 24.0;
        } else {
            var target2: Entity = this.target;
            this.tx = (target2.cx + target2.xr) * 24.0;
            var target3: Entity = this.target;
            this.ty = (target3.cy + target3.yr) * 24.0 - target3.hei * 0.5;
        }
        var a: Float = 3.14 + Math.atan2(this.ty - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), this.tx - (this.cx + this.xr) * 24.0);
        super.bump(Math.cos(a) * 0.4, Math.sin(a) * 0.4 - 0.3, null);
        var fx2: Fx = this._level.fx;
        var tx2: Float = this.tx;
        var ty2: Float = this.ty;
        if (this._baseInfCache == null) {
            var item5: tool.InventItem = this.item;
            itemData2 = (cast item5.getItemData());
            this._baseInfCache = itemData2;
        } else {
            itemData2 = this._baseInfCache;
        }
        fx2.chargeCircleS(tx2, ty2, cast(itemData2.props.range, Float) * 24.0, 0.5, null);
    }

    public function goto(x: Float, y: Float): Void {
        this.tx = x;
        this.ty = y;
    }

    public override function onHeroTeleport(): Void {
        super.onHeroTeleport();
        this.goto((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
    }

    public override function initTarget(): Void {
        var kindId: String;
        var byId: haxe.ds.StringMap<Dynamic>;
        var itemData: Rows.ItemRow2;
        var flag: Bool;
        var ray0Var397_2: Bool;
        var flag2: Bool;
        super.initTarget();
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
            if (e.life > 0 && !e.destroyed && e.canBeHitBy(this.parent) && Std.is(e, en.Mob)) {
                var parent3: Entity = this.parent;
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = parent3.cx;
                        var cx2: Float;
                        cx2 = parent3.cx;
                        var xr2: Float;
                        xr2 = parent3.xr;
                        var value3: Float;
                        value3 = cx2 + parent3.xr;
                        var e1Cx: Int;
                        e1Cx = e.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e.cx;
                        var e1Xr: Float;
                        e1Xr = e.xr;
                        var value4: Float;
                        value4 = value3 - (e1Cx2 + e.xr);
                        var cy2: Int;
                        cy2 = parent3.cy;
                        var cy3: Float;
                        cy3 = parent3.cy;
                        var yr2: Float;
                        yr2 = parent3.yr;
                        var value5: Float;
                        value5 = cy3 + parent3.yr;
                        var hei: Float;
                        hei = parent3.hei;
                        var value6: Float;
                        value6 = value5 - 0.020833333333333332 * parent3.hei;
                        var e1Cy: Int;
                        e1Cy = e.cy;
                        var e1Cy2: Float;
                        e1Cy2 = e.cy;
                        var e1Yr: Float;
                        e1Yr = e.yr;
                        var value7: Float;
                        value7 = e1Cy2 + e.yr;
                        var e1Hei: Float;
                        e1Hei = e.hei;
                        var value8: Float;
                        value8 = value6 - (value7 - 0.020833333333333332 * e.hei);
                        distSq = value4 * value4 + value8 * value8;
                    }
                    dist = Math.sqrt(distSq);
                }
                if (this._baseInfCache == null) {
                    var item: tool.InventItem;
                    item = this.item;
                    if (item._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        kindId = item.getKindId();
                        byId = dataItem.byId;
                        item._itemData = dataItem.byId.get(kindId);
                    }
                    itemData = (cast item._itemData);
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                var props: Rows.ItemRowProps = itemData.props;
                flag = dist > cast(itemData.props.distance, Float);
            } else {
                flag = true;
            }
            if (!flag) {
                var parent4: Entity = this.parent;
                var ray0Var165: LevelMap;
                var ray0Var27: LevelMap;
                var ray0Var251: LevelMap;
                var ray0Var267: LevelMap;
                var ray0Var40: LevelMap;
                var ray0Var358: LevelMap;
                var ray0Var390: Int;
                var ray0Var651: Int;
                var ray0RtFlag0:Bool = false;
                var ray0RtLimit0:Null<Int> = null;
                var ray0RtOwner0:Entity = parent4;
                var ray0Var24: Bool;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var ray0Var22: LevelMap = (parent4._level == null ? null : parent4._level.map);
                    var ray0HCx: Int = e.cx;
                    var ray0HCy: Int = e.cy;
                    ray0Var24 = ray0Var22.hasColl(ray0HCx, ray0HCy);
                } else {
                    ray0Var24 = false;
                }
                if (ray0Var24) {
                    ray0Var397_2 = (cast parent4 : Entity).sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || (cast parent4 : Entity).sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var ray0Var132: Int = Std.int((parent4.cx + parent4.xr) * 24.0 / 24.0);
                    var ray0Var140: Int = Std.int(((parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5) / 24.0);
                    var ray0Var149: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var ray0Var162: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (ray0RtLimit0 != null) {
                        var ray0Var163: Int = ray0Var132;
                        var ray0Var34: Int = ray0Var140;
                        var ray0Var35: Int = ray0Var149;
                        var ray0Var36: Int = ray0Var162;
                        if ((parent4 : Entity)._level == null) {
                            ray0Var165 = null;
                        } else {
                            ray0Var165 = (parent4 : Entity)._level.map;
                        }
                        var ray0Var42: Bool;
                        if (!(ray0Var132 >= 0 && ray0Var132 < ray0Var165.wid && ray0Var140 >= 0 && ray0Var140 < ray0Var165.hei) || ray0Var165.hasColl(ray0Var132, ray0Var140) && ray0Var165.collisions[ray0Var132 + ray0Var140 * ray0Var165.wid] & 4 == 0) {
                            if (ray0RtFlag0) {
                                if ((parent4 : Entity)._level == null) {
                                    ray0Var27 = null;
                                } else {
                                    ray0Var27 = (parent4 : Entity)._level.map;
                                }
                                if (ray0Var132 >= 0 && ray0Var132 < ray0Var27.wid && ray0Var140 >= 0 && ray0Var140 < ray0Var27.hei) {
                                    if (ray0Var27.collisions[ray0Var132 + ray0Var140 * ray0Var27.wid] & 8 != 0) {
                                        if (ray0Var27.hasColl(ray0Var132, ray0Var140 + 1)) {
                                            var ray0RtIndex = ray0Var140 - 1;
                                            ray0Var42 = ray0Var132 >= 0 && ray0Var132 < ray0Var27.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var27.hei && ray0Var27.collisions[ray0Var132 + (ray0RtIndex) * ray0Var27.wid] & 512 != 0;
                                        } else {
                                            ray0Var42 = true;
                                        }
                                    } else {
                                        ray0Var42 = false;
                                    }
                                } else {
                                    ray0Var42 = false;
                                }
                            } else {
                                ray0Var42 = false;
                            }
                        } else {
                            ray0Var42 = true;
                        }
                        var ray0Var45: Bool;
                        if (!ray0Var42) {
                            if ((parent4 : Entity)._level == null) {
                                ray0Var251 = null;
                            } else {
                                ray0Var251 = (parent4 : Entity)._level.map;
                            }
                            var ray0Var253: Int = cast(ray0RtLimit0, Int);
                            var ray0Var256: Int = ray0Var132 + ray0Var140 * ray0Var251.wid;
                            if (ray0Var256 >= ray0Var251.fastSpots.length) {
                                ray0Var45 = false;
                            } else {
                                var ray0Var46: SpotFlags = ray0Var251.fastSpots[ray0Var256];
                                if (ray0Var46 != null && (ray0Var253 > 31 ? ray0Var46.high : ray0Var46.low) & 1 << ray0Var253 != 0) { ray0Var45 = true; } else { ray0Var45 = false; }
                            }
                        } else {
                            ray0Var45 = true;
                        }
                        var ray0Var377: Bool;
                        if (ray0Var45) {
                            if ((parent4 : Entity)._level == null) {
                                ray0Var267 = null;
                            } else {
                                ray0Var267 = (parent4 : Entity)._level.map;
                            }
                            var ray0Var49: Bool;
                            if (!(ray0Var149 >= 0 && ray0Var149 < ray0Var267.wid && ray0Var162 >= 0 && ray0Var162 < ray0Var267.hei) || ray0Var267.hasColl(ray0Var149, ray0Var162) && ray0Var267.collisions[ray0Var149 + ray0Var162 * ray0Var267.wid] & 4 == 0) {
                                if (ray0RtFlag0) {
                                    if ((parent4 : Entity)._level == null) {
                                        ray0Var40 = null;
                                    } else {
                                        ray0Var40 = (parent4 : Entity)._level.map;
                                    }
                                    if (ray0Var149 >= 0 && ray0Var149 < ray0Var40.wid && ray0Var162 >= 0 && ray0Var162 < ray0Var40.hei) {
                                        if (ray0Var40.collisions[ray0Var149 + ray0Var162 * ray0Var40.wid] & 8 != 0) {
                                            if (ray0Var40.hasColl(ray0Var149, ray0Var162 + 1)) {
                                                var ray0RtIndex = ray0Var162 - 1;
                                                ray0Var49 = ray0Var149 >= 0 && ray0Var149 < ray0Var40.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var40.hei && ray0Var40.collisions[ray0Var149 + (ray0RtIndex) * ray0Var40.wid] & 512 != 0;
                                            } else {
                                                ray0Var49 = true;
                                            }
                                        } else {
                                            ray0Var49 = false;
                                        }
                                    } else {
                                        ray0Var49 = false;
                                    }
                                } else {
                                    ray0Var49 = false;
                                }
                            } else {
                                ray0Var49 = true;
                            }
                            var ray0Var50: Bool;
                            if (!ray0Var49) {
                                if ((parent4 : Entity)._level == null) {
                                    ray0Var358 = null;
                                } else {
                                    ray0Var358 = (parent4 : Entity)._level.map;
                                }
                                var ray0Var360: Int = cast(ray0RtLimit0, Int);
                                var ray0Var363: Int = ray0Var149 + ray0Var162 * ray0Var358.wid;
                                if (ray0Var363 >= ray0Var358.fastSpots.length) {
                                    ray0Var50 = false;
                                } else {
                                    var ray0Var368: SpotFlags = ray0Var358.fastSpots[ray0Var363];
                                    if (ray0Var368 != null && (ray0Var360 > 31 ? ray0Var368.high : ray0Var368.low) & 1 << ray0Var360 != 0) { ray0Var50 = true; } else { ray0Var50 = false; }
                                }
                            } else {
                                ray0Var50 = true;
                            }
                            ray0Var377 = !ray0Var50;
                        } else {
                            ray0Var377 = true;
                        }
                        if (ray0Var377) {
                            ray0Var397_2 = false;
                        } else {
                            var ray0Var380: Int = ray0Var162 - ray0Var140;
                            var ray0Var381: Int = ray0Var149 - ray0Var132;
                            var ray0Var383: Int = (ray0Var380 < 0 ? -ray0Var380 : ray0Var380);
                            var ray0Var385: Int = (ray0Var381 < 0 ? -ray0Var381 : ray0Var381);
                            var ray0Var386: Bool = ray0Var383 > ray0Var385;
                            if (ray0Var386) {
                                ray0Var163 = ray0Var140;
                                ray0Var34 = ray0Var132;
                                ray0Var35 = ray0Var162;
                                ray0Var36 = ray0Var149;
                            }
                            if (ray0Var35 < ray0Var163) {
                                var ray0Var387: Int = ray0Var163;
                                ray0Var163 = ray0Var35;
                                ray0Var35 = ray0Var387;
                                var ray0Var388: Int = ray0Var34;
                                ray0Var34 = ray0Var36;
                                ray0Var36 = ray0Var388;
                            }
                            var ray0Var389: Int = ray0Var35 - ray0Var163;
                            var ray0Var390: Int = ray0Var36 - ray0Var34;
                            var ray0Var392T: Int = (ray0Var390 < 0 ? -ray0Var390 : ray0Var390);
                            var ray0Var392: Int = Math.floor(ray0Var392T);
                            var ray0Var396: Int = Math.floor(ray0Var389 / 2.0);
                            var ray0Var54: Int = ray0Var34;
                            var ray0Var55: Int = (ray0Var34 < ray0Var36 ? 1 : -1);
                            var ray0Var397: Bool = true;
                            if (ray0Var386) {
                                for (ray0Var398 in ray0Var163...(ray0Var35 + 1)) {
                                    var ray0Var400: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                    var ray0Var63: Bool;
                                    if (!(ray0Var54 >= 0 && ray0Var54 < ray0Var400.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var400.hei) || (ray0Var54 >= 0 && ray0Var54 < ray0Var400.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var400.hei ? ray0Var400.collisions[ray0Var54 + ray0Var398 * ray0Var400.wid] & 1 != 0 : true) && ray0Var400.collisions[ray0Var54 + ray0Var398 * ray0Var400.wid] & 4 == 0) {
                                        if (ray0RtFlag0) {
                                            var ray0Var433: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                            if (ray0Var54 >= 0 && ray0Var54 < ray0Var433.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var433.hei) {
                                                if (ray0Var433.collisions[ray0Var54 + ray0Var398 * ray0Var433.wid] & 8 != 0) {
                                                    if (ray0Var433.hasColl(ray0Var54, ray0Var398 + 1)) {
                                                        var ray0RtIndex = ray0Var398 - 1;
                                                        ray0Var63 = ray0Var54 >= 0 && ray0Var54 < ray0Var433.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var433.hei && ray0Var433.collisions[ray0Var54 + (ray0RtIndex) * ray0Var433.wid] & 512 != 0;
                                                    } else {
                                                        ray0Var63 = true;
                                                    }
                                                } else {
                                                    ray0Var63 = false;
                                                }
                                            } else {
                                                ray0Var63 = false;
                                            }
                                        } else {
                                            ray0Var63 = false;
                                        }
                                    } else {
                                        ray0Var63 = true;
                                    }
                                    var ray0Var65: Bool;
                                    if (!ray0Var63) {
                                        var ray0Var487: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                        var ray0Var489: Int = cast(ray0RtLimit0, Int);
                                        var ray0Var492: Int = ray0Var54 + ray0Var398 * ray0Var487.wid;
                                        if (ray0Var492 >= ray0Var487.fastSpots.length) {
                                            ray0Var65 = false;
                                        } else {
                                            var ray0Var497: SpotFlags = ray0Var487.fastSpots[ray0Var492];
                                            if (ray0Var497 != null && (ray0Var489 > 31 ? ray0Var497.high : ray0Var497.low) & 1 << ray0Var489 != 0) { ray0Var65 = true; } else { ray0Var65 = false; }
                                        }
                                    } else {
                                        ray0Var65 = true;
                                    }
                                    if (!ray0Var65) {
                                        ray0Var397 = false;
                                        break;
                                    }
                                    ray0Var396 -= ray0Var392;
                                    if (ray0Var396 < 0) {
                                        ray0Var54 += ray0Var55;
                                        ray0Var396 += ray0Var389;
                                    }
                                }
                            } else {
                                for (ray0Var514 in ray0Var163...(ray0Var35 + 1)) {
                                    var ray0Var516: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                    var ray0Var607: Bool;
                                    if (!(ray0Var514 >= 0 && ray0Var514 < ray0Var516.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var516.hei) || (ray0Var514 >= 0 && ray0Var514 < ray0Var516.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var516.hei ? ray0Var516.collisions[ray0Var514 + ray0Var54 * ray0Var516.wid] & 1 != 0 : true) && ray0Var516.collisions[ray0Var514 + ray0Var54 * ray0Var516.wid] & 4 == 0) {
                                        if (ray0RtFlag0) {
                                            var ray0Var552: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                            if (ray0Var514 >= 0 && ray0Var514 < ray0Var552.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var552.hei) {
                                                if (ray0Var552.collisions[ray0Var514 + ray0Var54 * ray0Var552.wid] & 8 != 0) {
                                                    if (ray0Var552.hasColl(ray0Var514, ray0Var54 + 1)) {
                                                        var ray0RtIndex = ray0Var54 - 1;
                                                        ray0Var607 = ray0Var514 >= 0 && ray0Var514 < ray0Var552.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var552.hei && ray0Var552.collisions[ray0Var514 + (ray0RtIndex) * ray0Var552.wid] & 512 != 0;
                                                    } else {
                                                        ray0Var607 = true;
                                                    }
                                                } else {
                                                    ray0Var607 = false;
                                                }
                                            } else {
                                                ray0Var607 = false;
                                            }
                                        } else {
                                            ray0Var607 = false;
                                        }
                                    } else {
                                        ray0Var607 = true;
                                    }
                                    var ray0Var617: Bool;
                                    if (!ray0Var607) {
                                        var ray0Var609: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                        var ray0Var611: Int = cast(ray0RtLimit0, Int);
                                        var ray0Var614: Int = ray0Var514 + ray0Var54 * ray0Var609.wid;
                                        if (ray0Var614 >= ray0Var609.fastSpots.length) {
                                            ray0Var617 = false;
                                        } else {
                                            var ray0Var620: SpotFlags = ray0Var609.fastSpots[ray0Var614];
                                            if (ray0Var620 != null && (ray0Var611 > 31 ? ray0Var620.high : ray0Var620.low) & 1 << ray0Var611 != 0) { ray0Var617 = true; } else { ray0Var617 = false; }
                                        }
                                    } else {
                                        ray0Var617 = true;
                                    }
                                    if (!ray0Var617) {
                                        ray0Var397 = false;
                                        break;
                                    }
                                    ray0Var396 -= ray0Var392;
                                    if (ray0Var396 < 0) {
                                        ray0Var54 += ray0Var55;
                                        ray0Var396 += ray0Var389;
                                    }
                                }
                            }
                            ray0Var397_2 = ray0Var397;
                        }
                    } else {
                        var ray0Var634: Int = ray0Var132;
                        var ray0Var635: Int = ray0Var140;
                        var ray0Var636: Int = ray0Var149;
                        var ray0Var637: Int = ray0Var162;
                        var ray0Var66: ((Int, Int) -> Bool) = (ray0RtFlag0 ? parent4.isPositionEmptyWithoutOneWay : parent4.isPositionEmpty);
                        if (!(ray0Var66(ray0Var132, ray0Var140) && ray0Var66(ray0Var149, ray0Var162))) {
                            ray0Var397_2 = false;
                        } else {
                            var ray0Var641: Int = ray0Var162 - ray0Var140;
                            var ray0Var642: Int = ray0Var149 - ray0Var132;
                            var ray0Var644: Int = (ray0Var641 < 0 ? -ray0Var641 : ray0Var641);
                            var ray0Var646: Int = (ray0Var642 < 0 ? -ray0Var642 : ray0Var642);
                            var ray0Var647: Bool = ray0Var644 > ray0Var646;
                            if (ray0Var647) {
                                ray0Var634 = ray0Var140;
                                ray0Var635 = ray0Var132;
                                ray0Var636 = ray0Var162;
                                ray0Var637 = ray0Var149;
                            }
                            if (ray0Var636 < ray0Var634) {
                                var ray0Var648: Int = ray0Var634;
                                ray0Var634 = ray0Var636;
                                ray0Var636 = ray0Var648;
                                var ray0Var649: Int = ray0Var635;
                                ray0Var635 = ray0Var637;
                                ray0Var637 = ray0Var649;
                            }
                            var ray0Var650: Int = ray0Var636 - ray0Var634;
                            var ray0Var651: Int = ray0Var637 - ray0Var635;
                            var ray0Var655T: Int = (ray0Var651 < 0 ? -ray0Var651 : ray0Var651);
                            var ray0Var655: Int = Math.floor(ray0Var655T);
                            var ray0Var659: Int = Math.floor(ray0Var650 / 2.0);
                            var ray0Var660: Int = ray0Var635;
                            var ray0Var661: Int = (ray0Var635 < ray0Var637 ? 1 : -1);
                            var ray0Var662: Bool = true;
                            if (ray0Var647) {
                                for (ray0Var666 in ray0Var634...(ray0Var636 + 1)) {
                                    if (!ray0Var66(ray0Var660, ray0Var666)) {
                                        ray0Var662 = false;
                                        break;
                                    }
                                    ray0Var659 -= ray0Var655;
                                    if (ray0Var659 < 0) {
                                        ray0Var660 += ray0Var661;
                                        ray0Var659 += ray0Var650;
                                    }
                                }
                            } else {
                                for (ray0Var676 in ray0Var634...(ray0Var636 + 1)) {
                                    if (!ray0Var66(ray0Var676, ray0Var660)) {
                                        ray0Var662 = false;
                                        break;
                                    }
                                    ray0Var659 -= ray0Var655;
                                    if (ray0Var659 < 0) {
                                        ray0Var660 += ray0Var661;
                                        ray0Var659 += ray0Var650;
                                    }
                                }
                            }
                            ray0Var397_2 = ray0Var662;
                        }
                    }
                }
                flag2 = !ray0Var397_2;
            } else {
                flag2 = true;
            }
            if (flag2) {
                continue;
            }
            this.target = e;
        }
    }

    public override function fixedUpdate(): Void {
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var props: Rows.ItemRowProps;
        var itemData3: Rows.ItemRow2;
        var itemData4: Rows.ItemRow2;
        var itemData5: Rows.ItemRow2;
        var flag: Bool;
        var levelMap: LevelMap;
        var cx4: Int;
        var cy4: Int;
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
        var buffedInfCache: Rows.ItemRow2;
        var itemData6: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item10: Rows.ItemRow2;
        var itemData7: Rows.ItemRow2;
        var itemData8: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item13: Rows.ItemRow2;
        var itemData9: Rows.ItemRow2;
        var buffedInfCache2: Rows.ItemRow2;
        var itemData10: Rows.ItemRow2;
        var commonProps4: Rows.ItemRowCommonProps;
        var item16: Rows.ItemRow2;
        var itemData11: Rows.ItemRow2;
        var itemData12: Rows.ItemRow2;
        var commonProps5: Rows.ItemRowCommonProps;
        var item19: Rows.ItemRow2;
        var itemData13: Rows.ItemRow2;
        var levelMap14: LevelMap;
        var levelMap15: LevelMap;
        var cx6: Int;
        var n63: Int;
        var yr3: Float;
        var levelMap16: LevelMap;
        var levelMap17: LevelMap;
        var n64: Int;
        var n65: Int;
        var buffedInfCache3: Rows.ItemRow2;
        var itemData14: Rows.ItemRow2;
        var commonProps6: Rows.ItemRowCommonProps;
        var item22: Rows.ItemRow2;
        var itemData15: Rows.ItemRow2;
        var itemData16: Rows.ItemRow2;
        var commonProps7: Rows.ItemRowCommonProps;
        var item25: Rows.ItemRow2;
        var itemData17: Rows.ItemRow2;
        var flag19: Bool;
        var levelMap18: LevelMap;
        var cx7: Int;
        var cy6: Int;
        var n66: Int;
        var n67: Int;
        var n68: Int;
        var n69: Int;
        var n70: Int;
        var n71: Int;
        var n72: Int;
        var n73: Int;
        var levelMap19: LevelMap;
        var levelMap20: LevelMap;
        var flag20: Bool;
        var levelMap21: LevelMap;
        var n74: Int;
        var n75: Int;
        var flag21: Bool;
        var spotFlags5: SpotFlags;
        var n76: Int;
        var levelMap22: LevelMap;
        var levelMap23: LevelMap;
        var flag22: Bool;
        var levelMap24: LevelMap;
        var n77: Int;
        var n78: Int;
        var flag23: Bool;
        var spotFlags6: SpotFlags;
        var n79: Int;
        var flag24: Bool;
        var n80: Int;
        var n81: Int;
        var n82: Int;
        var n83: Int;
        var flag25: Bool;
        var n84: Int;
        var n85: Int;
        var n86: Int;
        var n87: Int;
        var n88: Int;
        var n89: Int;
        var n90: Int;
        var n91: Int;
        var flag26: Bool;
        var n92: Int;
        var levelMap25: LevelMap;
        var wid8: Int;
        var flag27: Bool;
        var wid9: Int;
        var levelMap26: LevelMap;
        var list3: Array<Int>;
        var n93: Int;
        var n94: Int;
        var n95: Int;
        var flag28: Bool;
        var levelMap27: LevelMap;
        var n96: Int;
        var wid10: Int;
        var n97: Int;
        var flag29: Bool;
        var fastSpots4: Array<SpotFlags>;
        var spotFlags7: SpotFlags;
        var n98: Int;
        var n99: Int;
        var n100: Int;
        var levelMap28: LevelMap;
        var wid11: Int;
        var flag30: Bool;
        var wid12: Int;
        var levelMap29: LevelMap;
        var list4: Array<Int>;
        var n101: Int;
        var n102: Int;
        var n103: Int;
        var flag31: Bool;
        var levelMap30: LevelMap;
        var n104: Int;
        var wid13: Int;
        var n105: Int;
        var flag32: Bool;
        var fastSpots5: Array<SpotFlags>;
        var spotFlags8: SpotFlags;
        var n106: Int;
        var n107: Int;
        var n108: Int;
        var n109: Int;
        var n110: Int;
        var n111: Int;
        var fn2: ((Int, Int) -> Bool);
        var n112: Int;
        var n113: Int;
        var n114: Int;
        var n115: Int;
        var flag33: Bool;
        var n116: Int;
        var n117: Int;
        var n118: Int;
        var n119: Int;
        var n120: Int;
        var n121: Int;
        var n122: Int;
        var n123: Int;
        var flag34: Bool;
        var n124: Int;
        var flag35: Bool;
        var n125: Int;
        var n126: Int;
        var flag36: Bool;
        var n127: Int;
        super.fixedUpdate();
        var kindId: String;
        var a1: Float;
        if (this.cd.has("charging")) {
            var tx2: Float = this.tx;
            var ty: Float = this.ty;
            var xPx: Float = (this.cx + this.xr) * 24.0;
            var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((xPx - tx2) * (xPx - tx2) + (centerY - ty) * (centerY - ty)) <= 30.0) {
                if (this._baseInfCache == null) {
                    var item3: tool.InventItem = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind2: tool.InventItemKind = item3.kind;
                        switch (kind2) {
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
                        item3._itemData = dataItem.byId.get(kindId);
                    }
                    itemData = (cast item3._itemData);
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                var r: Null<Float> = itemData.props.range;
                this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * cast(r, Float), 16777088, 16016139);
                var value: Null<Float> = 0.2;
                var value9: Null<Float> = 0.4;
                if (value9 == null) {
                    value9 = 0.1;
                }
                if (value == null) {
                    value = 0.35;
                }
                this._level.fx.customMask(2451930, cast(value, Float), 0.04, cast(value9, Float), cast(value9, Float) * 1.5, null);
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
                    var flag37: Bool;
                    if (e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                        var dist: Float;
                        if (e == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (e == null) {
                                distSq = 99999.0;
                            } else {
                                var cx2: Int = this.cx;
                                var cx3: Float = cx2;
                                var xr2: Float = this.xr;
                                var value4: Float = cx3 + xr2;
                                var e1Cx: Int = e.cx;
                                var e1Cx2: Float = e1Cx;
                                var e1Xr: Float = e.xr;
                                var value11: Float = value4 - (e1Cx2 + e1Xr);
                                var cy2: Int = this.cy;
                                var cy3: Float = cy2;
                                var yr2: Float = this.yr;
                                var value5: Float = cy3 + yr2;
                                var hei: Float = this.hei;
                                var value6: Float = value5 - 0.020833333333333332 * hei;
                                var e1Cy: Int = e.cy;
                                var e1Cy2: Float = e1Cy;
                                var e1Yr: Float = e.yr;
                                var value7: Float = e1Cy2 + e1Yr;
                                var e1Hei: Float = e.hei;
                                var value12: Float = value7 - 0.020833333333333332 * e1Hei;
                                distSq = value11 * value11 + (value6 - value12) * (value6 - value12);
                            }
                            dist = Math.sqrt(distSq);
                        }
                        flag37 = dist <= cast(r, Float);
                    } else {
                        flag37 = false;
                    }
                    if (flag37) {
                        var parent3: Entity = this.parent;
                        var item5: tool.InventItem = this.item;
                        if (this._baseInfCache == null) {
                            var item4: tool.InventItem = this.item;
                            if (item4._itemData == null) {
                                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind3: tool.InventItemKind = item4.kind;
                                switch (kind3) {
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
                                var byId: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                                item4._itemData = dataItem2.byId.get(kindId);
                            }
                            itemData2 = (cast item4._itemData);
                            this._baseInfCache = itemData2;
                        } else {
                            itemData2 = this._baseInfCache;
                        }
                        props = itemData2.props;
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(parent3, item5, itemData2.props.power);
                        a.addTag(7);
                        tool.atk.AttackUtils.hit(a, e);
                    }
                }
                this._level.viewport.shakeS(0.4, 0.4, 1.0);
                super.destroy();
            }
            a1 = Math.atan2(this.ty - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), this.tx - (this.cx + this.xr) * 24.0);
            var dx2: Float = (this : Chicken).dx;
            var cosVal: Float = Math.cos(a1);
            if (this._baseInfCache == null) {
                var item6: tool.InventItem = this.item;
                if (item6._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind4: tool.InventItemKind = item6.kind;
                    switch (kind4) {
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
                    item6._itemData = dataItem3.byId.get(kindId);
                }
                itemData3 = (cast item6._itemData);
                this._baseInfCache = itemData3;
            } else {
                itemData3 = this._baseInfCache;
            }
            (this : Chicken).dx = dx2 + cosVal * cast(itemData3.props.speed2, Float);
            var dy2: Float = (this : Chicken).dy;
            var sinVal: Float = Math.sin(a1);
            if (this._baseInfCache == null) {
                var item7: tool.InventItem = this.item;
                if (item7._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind5: tool.InventItemKind = item7.kind;
                    switch (kind5) {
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
                    item7._itemData = dataItem4.byId.get(kindId);
                }
                itemData4 = (cast item7._itemData);
                this._baseInfCache = itemData4;
            } else {
                itemData4 = this._baseInfCache;
            }
            (this : Chicken).dy = dy2 + sinVal * cast(itemData4.props.speed2, Float);
            tool.OnionSkin.fromEntity(this, null, 8601536, false);
            return;
        }
        var flag38: Bool;
        if (this.target != null) {
            var parent4: Entity = this.parent;
            var target2: Entity = this.target;
            var ty: Float;
            var value15: Float;
            if (target2 == null) {
                value15 = 99999.0;
            } else {
                if (target2 == null) {
                    ty = 99999.0;
                } else {
                    var ctlHalf = 0.020833333333333332;
                    var dx: Float = parent4.cx + parent4.xr - (target2.cx + target2.xr);
                    var parentCenterY: Float = parent4.cy + parent4.yr - ctlHalf * parent4.hei - (target2.cy + target2.yr - ctlHalf * target2.hei);
                    ty = dx * dx + parentCenterY * parentCenterY;
                }
                value15 = Math.sqrt(ty);
            }
            if (this._baseInfCache == null) {
                var item8: tool.InventItem = this.item;
                if (item8._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind6: tool.InventItemKind = item8.kind;
                    switch (kind6) {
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
                    item8._itemData = dataItem5.byId.get(kindId);
                }
                itemData5 = (cast item8._itemData);
                this._baseInfCache = itemData5;
            } else {
                itemData5 = this._baseInfCache;
            }
            var value2: Float = cast(itemData5.props.distance, Float) * 1.33;
            if (!(value2 < value15)) {
                var parent5: Entity = this.parent;
                var target3: Entity = this.target;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = parent5;
                var hasColl: Bool;
                if (Std.is(target3, en.inter.Door) || Std.is(target3, en.active.EtheralDoorSocle)) {
                    var levelMap: level.LevelMap;
                    if (parent5._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = parent5._level.map;
                    }
                    var tr0_eCx: Int = target3.cx;
                    var tr0_eCy: Int = target3.cy;
                    hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    hasColl = false;
                }
                var tr0_var361_2: Bool;
                if (hasColl) {
                    tr0_var361_2 = parent5.sightCheckCase(target3.cx - 1, target3.cy, (null : Null<Int>)) || parent5.sightCheckCase(target3.cx + 1, target3.cy, (null : Null<Int>));
                } else {
                    var parentCx: Int = Std.int((parent5.cx + parent5.xr) * 24.0 / 24.0);
                    var parentCenterCy: Int = Std.int(((parent5.cy + parent5.yr) * 24.0 - parent5.hei * 0.5) / 24.0);
                    var targetCx: Int = Std.int((target3.cx + target3.xr) * 24.0 / 24.0);
                    var targetCenterCy: Int = Std.int(((target3.cy + target3.yr) * 24.0 - target3.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = parentCx;
                        var tr0_var29: Int = parentCenterCy;
                        var tr0_var30: Int = targetCx;
                        var tr0_var31: Int = targetCenterCy;
                        var levelMap: level.LevelMap;
                        if ((parent5 : Entity)._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = (parent5 : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(parentCx >= 0 && parentCx < levelMap.wid && parentCenterCy >= 0 && parentCenterCy < levelMap.hei) || levelMap.hasColl(parentCx, parentCenterCy) && levelMap.collisions[parentCx + parentCenterCy * levelMap.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var levelMap: level.LevelMap;
                                if ((parent5 : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (parent5 : Entity)._level.map;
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
                            if ((parent5 : Entity)._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = (parent5 : Entity)._level.map;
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
                            if ((parent5 : Entity)._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = (parent5 : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(targetCx >= 0 && targetCx < levelMap.wid && targetCenterCy >= 0 && targetCenterCy < levelMap.hei) || levelMap.hasColl(targetCx, targetCenterCy) && levelMap.collisions[targetCx + targetCenterCy * levelMap.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var levelMap: level.LevelMap;
                                    if ((parent5 : Entity)._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = (parent5 : Entity)._level.map;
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
                                if ((parent5 : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (parent5 : Entity)._level.map;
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
                            var tr0_var50: Int = (tr0_var49 < tr0_var31 ? 1 : -1);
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
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? parent5.isPositionEmptyWithoutOneWay : parent5.isPositionEmpty);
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
                            var tr0_var625: Int = (tr0_var624 < tr0_var601 ? 1 : -1);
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
                flag38 = !tr0_var361_2;
            } else {
                flag38 = true;
            }
        } else {
            flag38 = false;
        }
        if (flag38) {
            this.target = null;
        }
        if (!super.aiLocked()) {
            if (this.cd.has("flying")) {
                if (this.target != null) {
                    var parent6: Entity = this.parent;
                    var target4: Entity = this.target;
                    var value18: Float = (parent6.cx + parent6.xr) * 24.0 + (target4.cx + target4.xr) * 24.0;
                    var ty: Float = 0.4 + Math.random() * 0.19999999999999996;
                    var target5: Entity = this.target;
                    this.goto(value18 * ty, (target5.cy + target5.yr) * 24.0 - (2.5 + Math.random() * 0.5) * 24.0);
                } else {
                    var bpf: Platform = this.getBeneathPf();
                    var parent7: Entity = this.parent;
                    var value19: Float;
                    if (parent7 == null) {
                        value19 = 99999.0;
                    } else {
                        var ty: Float;
                        if (parent7 == null) {
                            ty = 99999.0;
                        } else {
                            var ctlHalf = 0.020833333333333332;
                            var dx: Float = this.cx + this.xr - (parent7.cx + parent7.xr);
                            var centerY: Float = this.cy + this.yr - ctlHalf * this.hei - (parent7.cy + parent7.yr - ctlHalf * parent7.hei);
                            ty = dx * dx + centerY * centerY;
                        }
                        value19 = Math.sqrt(ty);
                    }
                    var noColl: Bool;
                    if (value19 <= 7.0 && bpf != null && bpf == this.parent.get_pf()) {
                        var levelMap31: LevelMap = (this._level == null ? null : this._level.map);
                        var cx5: Int = this.cx;
                        var cy5: Int = this.cy;
                        noColl = !(levelMap31.hasColl(cx5, cy5));
                    } else {
                        noColl = false;
                    }
                    if (noColl) {
                        this.stopFlight();
                    } else {
                        var cd2: tool.Cooldown = this.cd;
                        var ty: Float = 0.3 * this.cd.baseFps;
                        var flag40: Bool;
                        if (cd2.has("trackParent")) {
                            flag40 = true;
                        } else {
                            cd2.setF("trackParent", ty, false);
                            flag40 = false;
                        }
                        if (!flag40) {
                            this.dx *= 0.3;
                            this.dy *= 0.3;
                            if ((this.cy + this.yr) * 24.0 < this.ty) {
                                super.bump(0.0, -(0.06 + Math.random() * 0.06), null);
                            } else {
                                super.bump(0.0, 0.06 + Math.random() * 0.06, null);
                            }
                            var parent8: Entity = this.parent;
                            var x: Float = (parent8.cx + parent8.xr) * 24.0 + Math.random() * 15.0 * (Std.random(2) * 2 - 1);
                            var parent9: Entity = this.parent;
                            this.goto(x, (parent9.cy + parent9.yr) * 24.0 - 48.0);
                        }
                    }
                }
                var xPx: Float = (this.cx + this.xr) * 24.0;
                var ty: Float = (this.cy + this.yr) * 24.0;
                var tx: Float = this.tx;
                var ty2: Float = this.ty;
                var d: Float = Math.sqrt((xPx - tx) * (xPx - tx) + (ty - ty2) * (ty - ty2));
                if (d > 5.0) {
                    a1 = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                    var dx3: Float = (this : Chicken).dx;
                    var cosVal: Float = Math.cos(a1);
                    if (this.cd != null && this.cd.has("buffed")) {
                        if (this._buffedInfCache != null) {
                            buffedInfCache = this._buffedInfCache;
                        } else {
                            if (this._baseInfCache == null) {
                                var item9: tool.InventItem = this.item;
                                if (item9._itemData == null) {
                                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind7: tool.InventItemKind = item9.kind;
                                    switch (kind7) {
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
                                    item9._itemData = dataItem6.byId.get(kindId);
                                }
                                itemData6 = (cast item9._itemData);
                                this._baseInfCache = itemData6;
                            } else {
                                itemData6 = this._baseInfCache;
                            }
                            commonProps2 = itemData6.commonProps;
                            item10 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                            if (item10 == null) {
                                if (this._baseInfCache == null) {
                                    var item11: tool.InventItem = this.item;
                                    if (item11._itemData == null) {
                                        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var kind8: tool.InventItemKind = item11.kind;
                                        switch (kind8) {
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
                                        item11._itemData = dataItem7.byId.get(kindId);
                                    }
                                    itemData7 = (cast item11._itemData);
                                    this._baseInfCache = itemData7;
                                    buffedInfCache = itemData7;
                                } else {
                                    buffedInfCache = this._baseInfCache;
                                }
                            } else {
                                if (this._baseInfCache == null) {
                                    var item12: tool.InventItem = this.item;
                                    if (item12._itemData == null) {
                                        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var kind9: tool.InventItemKind = item12.kind;
                                        switch (kind9) {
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
                                        item12._itemData = dataItem8.byId.get(kindId);
                                    }
                                    itemData8 = (cast item12._itemData);
                                    this._baseInfCache = itemData8;
                                } else {
                                    itemData8 = this._baseInfCache;
                                }
                                commonProps3 = itemData8.commonProps;
                                item13 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
                                this._buffedInfCache = item13;
                                buffedInfCache = item13;
                            }
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            var item14: tool.InventItem = this.item;
                            if (item14._itemData == null) {
                                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind10: tool.InventItemKind = item14.kind;
                                switch (kind10) {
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
                                item14._itemData = dataItem9.byId.get(kindId);
                            }
                            itemData9 = (cast item14._itemData);
                            this._baseInfCache = itemData9;
                            buffedInfCache = itemData9;
                        } else {
                            buffedInfCache = this._baseInfCache;
                        }
                    }
                    (this : Chicken).dx = dx3 + cosVal * cast(buffedInfCache.props.speed, Float);
                    var dy3: Float = (this : Chicken).dy;
                    var sinVal: Float = Math.sin(a1);
                    if (this.cd != null && this.cd.has("buffed")) {
                        if (this._buffedInfCache != null) {
                            buffedInfCache2 = this._buffedInfCache;
                        } else {
                            if (this._baseInfCache == null) {
                                var item15: tool.InventItem = this.item;
                                if (item15._itemData == null) {
                                    var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind11: tool.InventItemKind = item15.kind;
                                    switch (kind11) {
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
                                    item15._itemData = dataItem10.byId.get(kindId);
                                }
                                itemData10 = (cast item15._itemData);
                                this._baseInfCache = itemData10;
                            } else {
                                itemData10 = this._baseInfCache;
                            }
                            commonProps4 = itemData10.commonProps;
                            item16 = (cast ((cast commonProps4 : Data.Item_commonProps).item));
                            if (item16 == null) {
                                if (this._baseInfCache == null) {
                                    var item17: tool.InventItem = this.item;
                                    if (item17._itemData == null) {
                                        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var kind12: tool.InventItemKind = item17.kind;
                                        switch (kind12) {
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
                                        item17._itemData = dataItem11.byId.get(kindId);
                                    }
                                    itemData11 = (cast item17._itemData);
                                    this._baseInfCache = itemData11;
                                    buffedInfCache2 = itemData11;
                                } else {
                                    buffedInfCache2 = this._baseInfCache;
                                }
                            } else {
                                if (this._baseInfCache == null) {
                                    var item18: tool.InventItem = this.item;
                                    if (item18._itemData == null) {
                                        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var kind13: tool.InventItemKind = item18.kind;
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
                                        item18._itemData = dataItem12.byId.get(kindId);
                                    }
                                    itemData12 = (cast item18._itemData);
                                    this._baseInfCache = itemData12;
                                } else {
                                    itemData12 = this._baseInfCache;
                                }
                                commonProps5 = itemData12.commonProps;
                                item19 = (cast ((cast commonProps5 : Data.Item_commonProps).item));
                                this._buffedInfCache = item19;
                                buffedInfCache2 = item19;
                            }
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            var item20: tool.InventItem = this.item;
                            if (item20._itemData == null) {
                                var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind14: tool.InventItemKind = item20.kind;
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
                                item20._itemData = dataItem13.byId.get(kindId);
                            }
                            itemData13 = (cast item20._itemData);
                            this._baseInfCache = itemData13;
                            buffedInfCache2 = itemData13;
                        } else {
                            buffedInfCache2 = this._baseInfCache;
                        }
                    }
                    (this : Chicken).dy = dy3 + sinVal * cast(buffedInfCache2.props.speed, Float);
                }
                if (d <= 20.0) {
                    this.dx *= 0.75;
                    this.dy *= 0.75;
                }
            } else {
                if (this.target == null) {
                    var parent10: Entity = this.parent;
                    this.tx = (parent10.cx + parent10.xr) * 24.0;
                } else {
                    if (this.target.get_pf() == this.getBeneathPf()) {
                        var target6: Entity = this.target;
                        var ty: Float;
                        var value25: Float;
                        if (target6 == null) {
                            value25 = 99999.0;
                        } else {
                            if (target6 == null) {
                                ty = 99999.0;
                            } else {
                                var ctlHalf = 0.020833333333333332;
                                var dx: Float = this.cx + this.xr - (target6.cx + target6.xr);
                                var centerY: Float = this.cy + this.yr - ctlHalf * this.hei - (target6.cy + target6.yr - ctlHalf * target6.hei);
                                ty = dx * dx + centerY * centerY;
                            }
                            value25 = Math.sqrt(ty);
                        }
                        if (value25 <= 5.0) {
                            this.startFlight();
                        } else {
                            var target7: Entity = this.target;
                            this.tx = (target7.cx + target7.xr) * 24.0;
                        }
                    } else {
                        this.startFlight();
                    }
                }
                if (this.getBeneathPf() != this.parent.get_pf()) {
                    this.startFlight();
                }
                var flag41: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (flag41) {
                    var value28: Float = this.tx - (this.cx + this.xr) * 24.0;
                    if ((value28 < 0.0 ? -value28 : value28) > 66.0) {
                        if (this.cd != null && this.cd.has("buffed")) {
                            if (this._buffedInfCache != null) {
                                buffedInfCache3 = this._buffedInfCache;
                            } else {
                                if (this._baseInfCache == null) {
                                    var item21: tool.InventItem = this.item;
                                    if (item21._itemData == null) {
                                        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var kind15: tool.InventItemKind = item21.kind;
                                        switch (kind15) {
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
                                        item21._itemData = dataItem14.byId.get(kindId);
                                    }
                                    itemData14 = (cast item21._itemData);
                                    this._baseInfCache = itemData14;
                                } else {
                                    itemData14 = this._baseInfCache;
                                }
                                commonProps6 = itemData14.commonProps;
                                item22 = (cast ((cast commonProps6 : Data.Item_commonProps).item));
                                if (item22 == null) {
                                    if (this._baseInfCache == null) {
                                        var item23: tool.InventItem = this.item;
                                        if (item23._itemData == null) {
                                            var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind16: tool.InventItemKind = item23.kind;
                                            switch (kind16) {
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
                                            item23._itemData = dataItem15.byId.get(kindId);
                                        }
                                        itemData15 = (cast item23._itemData);
                                        this._baseInfCache = itemData15;
                                        buffedInfCache3 = itemData15;
                                    } else {
                                        buffedInfCache3 = this._baseInfCache;
                                    }
                                } else {
                                    if (this._baseInfCache == null) {
                                        var item24: tool.InventItem = this.item;
                                        if (item24._itemData == null) {
                                            var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var kind17: tool.InventItemKind = item24.kind;
                                            switch (kind17) {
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
                                            item24._itemData = dataItem16.byId.get(kindId);
                                        }
                                        itemData16 = (cast item24._itemData);
                                        this._baseInfCache = itemData16;
                                    } else {
                                        itemData16 = this._baseInfCache;
                                    }
                                    commonProps7 = itemData16.commonProps;
                                    item25 = (cast ((cast commonProps7 : Data.Item_commonProps).item));
                                    this._buffedInfCache = item25;
                                    buffedInfCache3 = item25;
                                }
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                var item26: tool.InventItem = this.item;
                                if (item26._itemData == null) {
                                    var dataItem17: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind18: tool.InventItemKind = item26.kind;
                                    switch (kind18) {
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
                                    item26._itemData = dataItem17.byId.get(kindId);
                                }
                                itemData17 = (cast item26._itemData);
                                this._baseInfCache = itemData17;
                                buffedInfCache3 = itemData17;
                            } else {
                                buffedInfCache3 = this._baseInfCache;
                            }
                        }
                        super.bump(cast(buffedInfCache3.props.bump, Float) * (0.9 + Math.random() * 0.20000000000000007) * ((this.cx + this.xr) * 24.0 < this.tx ? 1 : -1), -(0.1 + Math.random() * 0.19999999999999998), null);
                    } else {
                        this.dx *= 0.6;
                    }
                }
            }
            var dir: Int;
            if (this.target != null) {
                var target8: Entity = this.target;
                if (target8 == null) {
                    dir = this.dir;
                } else {
                    dir = ((target8.cx + target8.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
            } else {
                dir = ((this.cx + this.xr) * 24.0 + 5.0 < this.tx ? 1 : (this.tx < (this.cx + this.xr) * 24.0 - 5.0 ? -1 : 0));
            }
            this.delayedDir(dir);
            var tr1_var361_2: Bool;
            if (!this.cd.has("atkLock") && this.target != null && this.shoot.isReady()) {
                var target9: Entity = this.target;
                var tr1_rtFlag0:Bool = false;
                var tr1_rtLimit0:Null<Int> = null;
                var tr1_rtOwner0:Entity = this;
                var hasColl: Bool;
                if (Std.is(target9, en.inter.Door) || Std.is(target9, en.active.EtheralDoorSocle)) {
                    var levelMap: level.LevelMap;
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    var tr1_eCx: Int = target9.cx;
                    var tr1_eCy: Int = target9.cy;
                    hasColl = levelMap.hasColl(tr1_eCx, tr1_eCy);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    tr1_var361_2 = super.sightCheckCase(target9.cx - 1, target9.cy, (null : Null<Int>)) || super.sightCheckCase(target9.cx + 1, target9.cy, (null : Null<Int>));
                } else {
                    var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var targetCx: Int = Std.int((target9.cx + target9.xr) * 24.0 / 24.0);
                    var targetCenterCy: Int = Std.int(((target9.cy + target9.yr) * 24.0 - target9.hei * 0.5) / 24.0);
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
                            var tr1_var50: Int = (tr1_var49 < tr1_var31 ? 1 : -1);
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
                            var tr1_var625: Int = (tr1_var624 < tr1_var601 ? 1 : -1);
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
                this.shoot.prepare(null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.Chicken.__eclids;
    }
}
