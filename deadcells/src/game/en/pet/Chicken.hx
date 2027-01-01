// This file has been completely decompiled.
package en.pet;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import tool.Weapon;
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
        var levelMap: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag: Bool;
        if (this._level != null) {
            if (this.getLevelMap() != null) {
                if (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = this.getLevelMap();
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
        var levelMap: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag: Bool;
        if (this._level != null) {
            if (this.getLevelMap() != null) {
                if (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = this.getLevelMap();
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
        var itemData: Data.Item;
        var itemData2: Data.Item;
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
            itemData = (item20._itemData);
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
            itemData2 = (item21._itemData);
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
        var enumParam2: String;
        var baseInfCache: Data.Item;
        var commonProps2: Data.Item_commonProps;
        var item5: Data.Item;
        var item: Data.Item;
        var baseInfCache2: Data.Item;
        var item2: Data.Item;
        var buffedInfCache2: Data.Item;
        var baseInfCache3: Data.Item;
        var commonProps4: Data.Item_commonProps;
        var item10: Data.Item;
        var item22: Data.Item;
        var baseInfCache4: Data.Item;
        var item23: Data.Item;
        var buffedInfCache3: Data.Item;
        var baseInfCache5: Data.Item;
        var commonProps6: Data.Item_commonProps;
        var item15: Data.Item;
        var item24: Data.Item;
        var baseInfCache6: Data.Item;
        var item25: Data.Item;
        var baseInfCache7: Data.Item;
        this.cancelVelocities();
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
                    baseInfCache = this._baseInfCache = (item3._itemData);
                } else {
                    baseInfCache = this._baseInfCache;
                }
                commonProps2 = baseInfCache.commonProps;
                item5 = (cast (commonProps2.item));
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
                        item = this._baseInfCache = (item6._itemData);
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
                        baseInfCache2 = this._baseInfCache = (item7._itemData);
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
                item2 = this._baseInfCache = (item26._itemData);
                buffedInfCache = item2;
            } else {
                buffedInfCache = this._baseInfCache;
            }
        }
        var propsEffectCharge: Null<Float> = buffedInfCache.props.effectCharge;
        var item28: tool.InventItem;
        var item29: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind14: tool.InventItemKind;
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
                    baseInfCache3 = this._baseInfCache = (item9._itemData);
                } else {
                    baseInfCache3 = this._baseInfCache;
                }
                commonProps4 = baseInfCache3.commonProps;
                item10 = (cast (commonProps4.item));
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
                        item22 = this._baseInfCache = (item11._itemData);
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
                        baseInfCache4 = this._baseInfCache = (item12._itemData);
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
                item23 = this._baseInfCache = (item28._itemData);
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
                    baseInfCache5 = this._baseInfCache = (item4._itemData);
                } else {
                    baseInfCache5 = this._baseInfCache;
                }
                commonProps6 = baseInfCache5.commonProps;
                item15 = (cast (commonProps6.item));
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
                        item24 = this._baseInfCache = (item16._itemData);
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
                        baseInfCache6 = this._baseInfCache = (item17._itemData);
                    } else {
                        baseInfCache6 = this._baseInfCache;
                    }
                    buffedInfCache3 = this._buffedInfCache = (cast (baseInfCache6.commonProps.item));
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
                item25 = this._baseInfCache = (item30._itemData);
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
        var b: en.Bullet = en.Bullet.shoot(this.parent, atk, shootAng, 0.8, "smallArrow");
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
            baseInfCache7 = this._baseInfCache = (item19._itemData);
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
        var itemData: Data.Item;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("flying", 99999.0 * this.cd.baseFps, false);
        this.hasGravity = false;
        this.collisionMode = CollisionMode.None;
        if (this._baseInfCache == null) {
            var item: tool.InventItem = this.item;
            itemData = (item.getItemData());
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
        this.frict = Const.value0("EntityFriction");
        if (this.spr != null) {
            super.setDepth(Const.DP_ROOM_MAIN);
        }
    }

    public function getBeneathPf(): Platform {
        var levelMap: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            levelMap = this.getLevelMap();
            if (levelMap != null) {
                var levelMap2: LevelMap = this.getLevelMap();
                if (levelMap2.hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap3: LevelMap = this.getLevelMap();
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
            var levelMap4: LevelMap = this.getLevelMap();
            var cx3: Int = this.cx;
            var levelMap5: LevelMap = this.getLevelMap();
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
            this.dir = this.delayedDirVal;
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
        var itemData: Data.Item;
        var itemData2: Data.Item;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("charging", 99999.0 * this.cd.baseFps, false);
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var item3: tool.InventItem = this.item;
        if (this._baseInfCache == null) {
            var item4: tool.InventItem = this.item;
            itemData = (item4.getItemData());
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
            itemData2 = (item5.getItemData());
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
        var itemData: Data.Item;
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
            var flag: Bool;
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
                        var cx3: Int = parent3.cx;
                        var cx2: Float = parent3.cx;
                        var xr2: Float = parent3.xr;
                        var value3: Float = cx2 + parent3.xr;
                        var e1Cx: Int = e.cx;
                        var e1Cx2: Float = e.cx;
                        var e1Xr: Float = e.xr;
                        var value4: Float = value3 - (e1Cx2 + e.xr);
                        var cy2: Int = parent3.cy;
                        var cy3: Float = parent3.cy;
                        var yr2: Float = parent3.yr;
                        var value5: Float = cy3 + parent3.yr;
                        var hei: Float;
                        hei = parent3.hei;
                        var value6: Float = value5 - 0.020833333333333332 * parent3.hei;
                        var e1Cy: Int = e.cy;
                        var e1Cy2: Float = e.cy;
                        var e1Yr: Float = e.yr;
                        var value7: Float = e1Cy2 + e.yr;
                        var e1Hei: Float = e.hei;
                        var value8: Float = value6 - (value7 - 0.020833333333333332 * e.hei);
                        distSq = value4 * value4 + value8 * value8;
                    }
                    dist = Math.sqrt(distSq);
                }
                if (this._baseInfCache == null) {
                    var item: tool.InventItem;
                    item = this.item;
                    if (item._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        kindId = item.getKindId();
                        byId = dataItem.byId;
                        item._itemData = dataItem.byId.get(kindId);
                    }
                    itemData = (item._itemData);
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                var props: Data.Item_props = itemData.props;
                flag = dist > cast(itemData.props.distance, Float);
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (!flag) {
                var ray0Var397_2: Bool;
                ray0Var397_2 = this.parent.sightCheck(e);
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
        var itemData: Data.Item;
        var itemData2: Data.Item;
        var props: Data.Item_props;
        var itemData3: Data.Item;
        var itemData4: Data.Item;
        var itemData5: Data.Item;
        var fn: ((Int, Int) -> Bool);
        var buffedInfCache: Data.Item;
        var itemData6: Data.Item;
        var commonProps2: Data.Item_commonProps;
        var item10: Data.Item;
        var itemData7: Data.Item;
        var itemData8: Data.Item;
        var commonProps3: Data.Item_commonProps;
        var item13: Data.Item;
        var itemData9: Data.Item;
        var buffedInfCache2: Data.Item;
        var itemData10: Data.Item;
        var commonProps4: Data.Item_commonProps;
        var item16: Data.Item;
        var itemData11: Data.Item;
        var itemData12: Data.Item;
        var commonProps5: Data.Item_commonProps;
        var item19: Data.Item;
        var itemData13: Data.Item;
        var buffedInfCache3: Data.Item;
        var itemData14: Data.Item;
        var commonProps6: Data.Item_commonProps;
        var item22: Data.Item;
        var itemData15: Data.Item;
        var itemData16: Data.Item;
        var commonProps7: Data.Item_commonProps;
        var item25: Data.Item;
        var itemData17: Data.Item;
        var fn2: ((Int, Int) -> Bool);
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
                    itemData = (item3._itemData);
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
                            itemData2 = (item4._itemData);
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
                itemData3 = (item6._itemData);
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
                itemData4 = (item7._itemData);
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
                itemData5 = (item8._itemData);
                this._baseInfCache = itemData5;
            } else {
                itemData5 = this._baseInfCache;
            }
            var value2: Float = cast(itemData5.props.distance, Float) * 1.33;
            if (!(value2 < value15)) {
                var target3: Entity = this.target;
                var tr0_var361_2: Bool;
                tr0_var361_2 = this.parent.sightCheck(target3);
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
                    var noColl: Bool = value19 <= 7.0
                        && bpf != null
                        && bpf == this.parent.get_pf()
                        && !(this.getLevelMap().hasColl(this.cx, this.cy));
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
                                itemData6 = (item9._itemData);
                                this._baseInfCache = itemData6;
                            } else {
                                itemData6 = this._baseInfCache;
                            }
                            commonProps2 = itemData6.commonProps;
                            item10 = (cast (commonProps2.item));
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
                                    itemData7 = (item11._itemData);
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
                                    itemData8 = (item12._itemData);
                                    this._baseInfCache = itemData8;
                                } else {
                                    itemData8 = this._baseInfCache;
                                }
                                commonProps3 = itemData8.commonProps;
                                item13 = (cast (commonProps3.item));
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
                            itemData9 = (item14._itemData);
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
                                itemData10 = (item15._itemData);
                                this._baseInfCache = itemData10;
                            } else {
                                itemData10 = this._baseInfCache;
                            }
                            commonProps4 = itemData10.commonProps;
                            item16 = (cast (commonProps4.item));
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
                                    itemData11 = (item17._itemData);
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
                                    itemData12 = (item18._itemData);
                                    this._baseInfCache = itemData12;
                                } else {
                                    itemData12 = this._baseInfCache;
                                }
                                commonProps5 = itemData12.commonProps;
                                item19 = (cast (commonProps5.item));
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
                            itemData13 = (item20._itemData);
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
                var flag41: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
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
                                    itemData14 = (item21._itemData);
                                    this._baseInfCache = itemData14;
                                } else {
                                    itemData14 = this._baseInfCache;
                                }
                                commonProps6 = itemData14.commonProps;
                                item22 = (cast (commonProps6.item));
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
                                        itemData15 = (item23._itemData);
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
                                        itemData16 = (item24._itemData);
                                        this._baseInfCache = itemData16;
                                    } else {
                                        itemData16 = this._baseInfCache;
                                    }
                                    commonProps7 = itemData16.commonProps;
                                    item25 = (cast (commonProps7.item));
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
                                itemData17 = (item26._itemData);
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
                tr1_var361_2 = this.sightCheck(target9);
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
