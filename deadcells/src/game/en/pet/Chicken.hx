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
        cd2._setF(689963008, 0.5 * this.cd.baseFps, false);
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
        this.spr.get_anim().registerStateAnim("chickenPick", 2, null, () -> this.cd.fastCheck.exists(-1902116864));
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
        var enumParam: String;
        if (this._baseInfCache == null) {
            var item20: tool.InventItem = this.item;
            if (item20._itemData == null) {
                var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind12: tool.InventItemKind = item20.kind;
                switch (kind12) {
                    case Weapon(enumParam78):
                        enumParam = enumParam78;
                    case Active(enumParam79):
                        enumParam = enumParam79;
                    case Talisman(enumParam80):
                        enumParam = enumParam80;
                    case BagItem(enumParam81):
                        enumParam = enumParam81;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam82):
                        enumParam = enumParam82;
                    case PreciousLoot(enumParam83):
                        enumParam = enumParam83;
                    case Meta(enumParam84):
                        enumParam = enumParam84;
                    case Perk(enumParam85):
                        enumParam = enumParam85;
                    case Skin(enumParam86):
                        enumParam = enumParam86;
                    case Head(enumParam87):
                        enumParam = enumParam87;
                    case Aspect(enumParam88):
                        enumParam = enumParam88;
                    case BossRushStatueUnlock(enumParam89):
                        enumParam = enumParam89;
                }
                item20._itemData = dataItem11.byId.get(enumParam);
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
                    case Weapon(enumParam90):
                        enumParam = enumParam90;
                    case Active(enumParam91):
                        enumParam = enumParam91;
                    case Talisman(enumParam92):
                        enumParam = enumParam92;
                    case BagItem(enumParam93):
                        enumParam = enumParam93;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam94):
                        enumParam = enumParam94;
                    case PreciousLoot(enumParam95):
                        enumParam = enumParam95;
                    case Meta(enumParam96):
                        enumParam = enumParam96;
                    case Perk(enumParam97):
                        enumParam = enumParam97;
                    case Skin(enumParam98):
                        enumParam = enumParam98;
                    case Head(enumParam99):
                        enumParam = enumParam99;
                    case Aspect(enumParam100):
                        enumParam = enumParam100;
                    case BossRushStatueUnlock(enumParam101):
                        enumParam = enumParam101;
                }
                item21._itemData = dataItem12.byId.get(enumParam);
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
        var value: Float = (target == null ? 0.0 : Math.atan2((target.cy + target.yr) * 24.0 - target.hei * 0.5 - this.get_shootY(), (target.cx + target.xr) * 24.0 - this.get_shootX()));
        shootAng = value;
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
                            case Weapon(enumParam629):
                                enumParam2 = enumParam629;
                            case Active(enumParam630):
                                enumParam2 = enumParam630;
                            case Talisman(enumParam631):
                                enumParam2 = enumParam631;
                            case BagItem(enumParam632):
                                enumParam2 = enumParam632;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(enumParam633):
                                enumParam2 = enumParam633;
                            case PreciousLoot(enumParam634):
                                enumParam2 = enumParam634;
                            case Meta(enumParam635):
                                enumParam2 = enumParam635;
                            case Perk(enumParam636):
                                enumParam2 = enumParam636;
                            case Skin(enumParam637):
                                enumParam2 = enumParam637;
                            case Head(enumParam638):
                                enumParam2 = enumParam638;
                            case Aspect(enumParam639):
                                enumParam2 = enumParam639;
                            case BossRushStatueUnlock(enumParam640):
                                enumParam2 = enumParam640;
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
                                case Weapon(enumParam641):
                                    enumParam2 = enumParam641;
                                case Active(enumParam642):
                                    enumParam2 = enumParam642;
                                case Talisman(enumParam643):
                                    enumParam2 = enumParam643;
                                case BagItem(enumParam644):
                                    enumParam2 = enumParam644;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(enumParam645):
                                    enumParam2 = enumParam645;
                                case PreciousLoot(enumParam646):
                                    enumParam2 = enumParam646;
                                case Meta(enumParam647):
                                    enumParam2 = enumParam647;
                                case Perk(enumParam648):
                                    enumParam2 = enumParam648;
                                case Skin(enumParam649):
                                    enumParam2 = enumParam649;
                                case Head(enumParam650):
                                    enumParam2 = enumParam650;
                                case Aspect(enumParam651):
                                    enumParam2 = enumParam651;
                                case BossRushStatueUnlock(enumParam652):
                                    enumParam2 = enumParam652;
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
                                case Weapon(enumParam653):
                                    enumParam2 = enumParam653;
                                case Active(enumParam654):
                                    enumParam2 = enumParam654;
                                case Talisman(enumParam655):
                                    enumParam2 = enumParam655;
                                case BagItem(enumParam656):
                                    enumParam2 = enumParam656;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(enumParam657):
                                    enumParam2 = enumParam657;
                                case PreciousLoot(enumParam658):
                                    enumParam2 = enumParam658;
                                case Meta(enumParam659):
                                    enumParam2 = enumParam659;
                                case Perk(enumParam660):
                                    enumParam2 = enumParam660;
                                case Skin(enumParam661):
                                    enumParam2 = enumParam661;
                                case Head(enumParam662):
                                    enumParam2 = enumParam662;
                                case Aspect(enumParam663):
                                    enumParam2 = enumParam663;
                                case BossRushStatueUnlock(enumParam664):
                                    enumParam2 = enumParam664;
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
                        case Weapon(enumParam677):
                            enumParam2 = enumParam677;
                        case Active(enumParam678):
                            enumParam2 = enumParam678;
                        case Talisman(enumParam679):
                            enumParam2 = enumParam679;
                        case BagItem(enumParam680):
                            enumParam2 = enumParam680;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam681):
                            enumParam2 = enumParam681;
                        case PreciousLoot(enumParam682):
                            enumParam2 = enumParam682;
                        case Meta(enumParam683):
                            enumParam2 = enumParam683;
                        case Perk(enumParam684):
                            enumParam2 = enumParam684;
                        case Skin(enumParam685):
                            enumParam2 = enumParam685;
                        case Head(enumParam686):
                            enumParam2 = enumParam686;
                        case Aspect(enumParam687):
                            enumParam2 = enumParam687;
                        case BossRushStatueUnlock(enumParam688):
                            enumParam2 = enumParam688;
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
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            if (this._buffedInfCache != null) {
                buffedInfCache2 = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    var item9: tool.InventItem = this.item;
                    if (item9._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind5: tool.InventItemKind = item9.kind;
                        switch (kind5) {
                            case Weapon(enumParam689):
                                enumParam2 = enumParam689;
                            case Active(enumParam690):
                                enumParam2 = enumParam690;
                            case Talisman(enumParam691):
                                enumParam2 = enumParam691;
                            case BagItem(enumParam692):
                                enumParam2 = enumParam692;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(enumParam693):
                                enumParam2 = enumParam693;
                            case PreciousLoot(enumParam694):
                                enumParam2 = enumParam694;
                            case Meta(enumParam695):
                                enumParam2 = enumParam695;
                            case Perk(enumParam696):
                                enumParam2 = enumParam696;
                            case Skin(enumParam697):
                                enumParam2 = enumParam697;
                            case Head(enumParam698):
                                enumParam2 = enumParam698;
                            case Aspect(enumParam699):
                                enumParam2 = enumParam699;
                            case BossRushStatueUnlock(enumParam700):
                                enumParam2 = enumParam700;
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
                                case Weapon(enumParam701):
                                    enumParam2 = enumParam701;
                                case Active(enumParam702):
                                    enumParam2 = enumParam702;
                                case Talisman(enumParam703):
                                    enumParam2 = enumParam703;
                                case BagItem(enumParam704):
                                    enumParam2 = enumParam704;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(enumParam705):
                                    enumParam2 = enumParam705;
                                case PreciousLoot(enumParam706):
                                    enumParam2 = enumParam706;
                                case Meta(enumParam707):
                                    enumParam2 = enumParam707;
                                case Perk(enumParam708):
                                    enumParam2 = enumParam708;
                                case Skin(enumParam709):
                                    enumParam2 = enumParam709;
                                case Head(enumParam710):
                                    enumParam2 = enumParam710;
                                case Aspect(enumParam711):
                                    enumParam2 = enumParam711;
                                case BossRushStatueUnlock(enumParam712):
                                    enumParam2 = enumParam712;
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
                                case Weapon(enumParam713):
                                    enumParam2 = enumParam713;
                                case Active(enumParam714):
                                    enumParam2 = enumParam714;
                                case Talisman(enumParam715):
                                    enumParam2 = enumParam715;
                                case BagItem(enumParam716):
                                    enumParam2 = enumParam716;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(enumParam717):
                                    enumParam2 = enumParam717;
                                case PreciousLoot(enumParam718):
                                    enumParam2 = enumParam718;
                                case Meta(enumParam719):
                                    enumParam2 = enumParam719;
                                case Perk(enumParam720):
                                    enumParam2 = enumParam720;
                                case Skin(enumParam721):
                                    enumParam2 = enumParam721;
                                case Head(enumParam722):
                                    enumParam2 = enumParam722;
                                case Aspect(enumParam723):
                                    enumParam2 = enumParam723;
                                case BossRushStatueUnlock(enumParam724):
                                    enumParam2 = enumParam724;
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
                        case Weapon(enumParam737):
                            enumParam2 = enumParam737;
                        case Active(enumParam738):
                            enumParam2 = enumParam738;
                        case Talisman(enumParam739):
                            enumParam2 = enumParam739;
                        case BagItem(enumParam740):
                            enumParam2 = enumParam740;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam741):
                            enumParam2 = enumParam741;
                        case PreciousLoot(enumParam742):
                            enumParam2 = enumParam742;
                        case Meta(enumParam743):
                            enumParam2 = enumParam743;
                        case Perk(enumParam744):
                            enumParam2 = enumParam744;
                        case Skin(enumParam745):
                            enumParam2 = enumParam745;
                        case Head(enumParam746):
                            enumParam2 = enumParam746;
                        case Aspect(enumParam747):
                            enumParam2 = enumParam747;
                        case BossRushStatueUnlock(enumParam748):
                            enumParam2 = enumParam748;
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
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            if (this._buffedInfCache != null) {
                buffedInfCache3 = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    var item4: tool.InventItem = this.item;
                    if (item4._itemData == null) {
                        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind8: tool.InventItemKind = item4.kind;
                        switch (kind8) {
                            case Weapon(enumParam749):
                                enumParam2 = enumParam749;
                            case Active(enumParam750):
                                enumParam2 = enumParam750;
                            case Talisman(enumParam751):
                                enumParam2 = enumParam751;
                            case BagItem(enumParam752):
                                enumParam2 = enumParam752;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(enumParam753):
                                enumParam2 = enumParam753;
                            case PreciousLoot(enumParam754):
                                enumParam2 = enumParam754;
                            case Meta(enumParam755):
                                enumParam2 = enumParam755;
                            case Perk(enumParam756):
                                enumParam2 = enumParam756;
                            case Skin(enumParam757):
                                enumParam2 = enumParam757;
                            case Head(enumParam758):
                                enumParam2 = enumParam758;
                            case Aspect(enumParam759):
                                enumParam2 = enumParam759;
                            case BossRushStatueUnlock(enumParam760):
                                enumParam2 = enumParam760;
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
                                case Weapon(enumParam761):
                                    enumParam2 = enumParam761;
                                case Active(enumParam762):
                                    enumParam2 = enumParam762;
                                case Talisman(enumParam763):
                                    enumParam2 = enumParam763;
                                case BagItem(enumParam764):
                                    enumParam2 = enumParam764;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(enumParam765):
                                    enumParam2 = enumParam765;
                                case PreciousLoot(enumParam766):
                                    enumParam2 = enumParam766;
                                case Meta(enumParam767):
                                    enumParam2 = enumParam767;
                                case Perk(enumParam768):
                                    enumParam2 = enumParam768;
                                case Skin(enumParam769):
                                    enumParam2 = enumParam769;
                                case Head(enumParam770):
                                    enumParam2 = enumParam770;
                                case Aspect(enumParam771):
                                    enumParam2 = enumParam771;
                                case BossRushStatueUnlock(enumParam772):
                                    enumParam2 = enumParam772;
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
                                case Weapon(enumParam773):
                                    enumParam2 = enumParam773;
                                case Active(enumParam774):
                                    enumParam2 = enumParam774;
                                case Talisman(enumParam775):
                                    enumParam2 = enumParam775;
                                case BagItem(enumParam776):
                                    enumParam2 = enumParam776;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(enumParam777):
                                    enumParam2 = enumParam777;
                                case PreciousLoot(enumParam778):
                                    enumParam2 = enumParam778;
                                case Meta(enumParam779):
                                    enumParam2 = enumParam779;
                                case Perk(enumParam780):
                                    enumParam2 = enumParam780;
                                case Skin(enumParam781):
                                    enumParam2 = enumParam781;
                                case Head(enumParam782):
                                    enumParam2 = enumParam782;
                                case Aspect(enumParam783):
                                    enumParam2 = enumParam783;
                                case BossRushStatueUnlock(enumParam784):
                                    enumParam2 = enumParam784;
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
                        case Weapon(enumParam797):
                            enumParam2 = enumParam797;
                        case Active(enumParam798):
                            enumParam2 = enumParam798;
                        case Talisman(enumParam799):
                            enumParam2 = enumParam799;
                        case BagItem(enumParam800):
                            enumParam2 = enumParam800;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam801):
                            enumParam2 = enumParam801;
                        case PreciousLoot(enumParam802):
                            enumParam2 = enumParam802;
                        case Meta(enumParam803):
                            enumParam2 = enumParam803;
                        case Perk(enumParam804):
                            enumParam2 = enumParam804;
                        case Skin(enumParam805):
                            enumParam2 = enumParam805;
                        case Head(enumParam806):
                            enumParam2 = enumParam806;
                        case Aspect(enumParam807):
                            enumParam2 = enumParam807;
                        case BossRushStatueUnlock(enumParam808):
                            enumParam2 = enumParam808;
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
        var value5: Null<Float> = 0.8;
        if (value5 == null) {
            value5 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.parent, atk, shootAng, value5, "smallArrow");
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
                    case Weapon(enumParam809):
                        enumParam2 = enumParam809;
                    case Active(enumParam810):
                        enumParam2 = enumParam810;
                    case Talisman(enumParam811):
                        enumParam2 = enumParam811;
                    case BagItem(enumParam812):
                        enumParam2 = enumParam812;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam813):
                        enumParam2 = enumParam813;
                    case PreciousLoot(enumParam814):
                        enumParam2 = enumParam814;
                    case Meta(enumParam815):
                        enumParam2 = enumParam815;
                    case Perk(enumParam816):
                        enumParam2 = enumParam816;
                    case Skin(enumParam817):
                        enumParam2 = enumParam817;
                    case Head(enumParam818):
                        enumParam2 = enumParam818;
                    case Aspect(enumParam819):
                        enumParam2 = enumParam819;
                    case BossRushStatueUnlock(enumParam820):
                        enumParam2 = enumParam820;
                }
                item19._itemData = dataItem10.byId.get(enumParam2);
            }
            baseInfCache7 = this._baseInfCache = (cast item19._itemData);
        } else {
            baseInfCache7 = this._baseInfCache;
        }
        b.maxDist = cast(baseInfCache7.props.distance, Float) * 2.0 * 24.0;
        b.onScreenPadding = 150;
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            b.tail = en.BulletTail.Line(16728064, 1.0, cast 2);
        }
        return;
    };
    }

    public function startFlight(): Void {
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(838860800, 99999.0 * this.cd.baseFps, false);
        this.hasGravity = false;
        this.collisionMode = CollisionMode.None;
        if (this._baseInfCache == null) {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind: tool.InventItemKind;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam70):
                        enumParam = enumParam70;
                    case Active(enumParam71):
                        enumParam = enumParam71;
                    case Talisman(enumParam72):
                        enumParam = enumParam72;
                    case BagItem(enumParam73):
                        enumParam = enumParam73;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam74):
                        enumParam = enumParam74;
                    case PreciousLoot(enumParam75):
                        enumParam = enumParam75;
                    case Meta(enumParam76):
                        enumParam = enumParam76;
                    case Perk(enumParam77):
                        enumParam = enumParam77;
                    case Skin(enumParam78):
                        enumParam = enumParam78;
                    case Head(enumParam79):
                        enumParam = enumParam79;
                    case Aspect(enumParam80):
                        enumParam = enumParam80;
                    case BossRushStatueUnlock(enumParam81):
                        enumParam = enumParam81;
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
        this.dx *= 0.3;
        this.dy *= 0.3;
        super.setDepth(Const.DP_FOREGROUND);
    }

    public function stopFlight(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(838860800);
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
        cd2._setF(1218445312, 0.1 * this.cd.baseFps, false);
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
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(134217728, 99999.0 * this.cd.baseFps, false);
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var item3: tool.InventItem = this.item;
        if (this._baseInfCache == null) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam172):
                        enumParam = enumParam172;
                    case Active(enumParam173):
                        enumParam = enumParam173;
                    case Talisman(enumParam174):
                        enumParam = enumParam174;
                    case BagItem(enumParam175):
                        enumParam = enumParam175;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam176):
                        enumParam = enumParam176;
                    case PreciousLoot(enumParam177):
                        enumParam = enumParam177;
                    case Meta(enumParam178):
                        enumParam = enumParam178;
                    case Perk(enumParam179):
                        enumParam = enumParam179;
                    case Skin(enumParam180):
                        enumParam = enumParam180;
                    case Head(enumParam181):
                        enumParam = enumParam181;
                    case Aspect(enumParam182):
                        enumParam = enumParam182;
                    case BossRushStatueUnlock(enumParam183):
                        enumParam = enumParam183;
                }
                item4._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item4._itemData);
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
            if (item5._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item5.kind;
                switch (kind3) {
                    case Weapon(enumParam184):
                        enumParam = enumParam184;
                    case Active(enumParam185):
                        enumParam = enumParam185;
                    case Talisman(enumParam186):
                        enumParam = enumParam186;
                    case BagItem(enumParam187):
                        enumParam = enumParam187;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam188):
                        enumParam = enumParam188;
                    case PreciousLoot(enumParam189):
                        enumParam = enumParam189;
                    case Meta(enumParam190):
                        enumParam = enumParam190;
                    case Perk(enumParam191):
                        enumParam = enumParam191;
                    case Skin(enumParam192):
                        enumParam = enumParam192;
                    case Head(enumParam193):
                        enumParam = enumParam193;
                    case Aspect(enumParam194):
                        enumParam = enumParam194;
                    case BossRushStatueUnlock(enumParam195):
                        enumParam = enumParam195;
                }
                item5._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item5._itemData);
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
        var enumParam: String;
        var byId: haxe.ds.StringMap<Dynamic>;
        var itemData: Rows.ItemRow2;
        var flag: Bool;
        var ray0Var397_2: Bool;
        var n: Int;
        var n2: Int;
        var n3: Int;
        var n4: Int;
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
            var e1: Entity = e.next();
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this.parent) && Std.is(e1, en.Mob)) {
                var parent3: Entity = this.parent;
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (e1 == null) {
                        value2 = 99999.0;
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
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var value4: Float;
                        value4 = value3 - (e1Cx2 + e1.xr);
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
                        e1Cy = e1.cy;
                        var e1Cy2: Float;
                        e1Cy2 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var value7: Float;
                        value7 = e1Cy2 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var value8: Float;
                        value8 = value6 - (value7 - 0.020833333333333332 * e1.hei);
                        value2 = value4 * value4 + value8 * value8;
                    }
                    value = Math.sqrt(value2);
                }
                if (this._baseInfCache == null) {
                    var item: tool.InventItem;
                    item = this.item;
                    if (item._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind: tool.InventItemKind;
                        kind = item.kind;
                        switch (kind) {
                            case Weapon(enumParam729):
                                enumParam = enumParam729;
                            case Active(enumParam730):
                                enumParam = enumParam730;
                            case Talisman(enumParam731):
                                enumParam = enumParam731;
                            case BagItem(enumParam732):
                                enumParam = enumParam732;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam733):
                                enumParam = enumParam733;
                            case PreciousLoot(enumParam734):
                                enumParam = enumParam734;
                            case Meta(enumParam735):
                                enumParam = enumParam735;
                            case Perk(enumParam736):
                                enumParam = enumParam736;
                            case Skin(enumParam737):
                                enumParam = enumParam737;
                            case Head(enumParam738):
                                enumParam = enumParam738;
                            case Aspect(enumParam739):
                                enumParam = enumParam739;
                            case BossRushStatueUnlock(enumParam740):
                                enumParam = enumParam740;
                        }
                        byId = dataItem.byId;
                        item._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = (cast item._itemData);
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                var props: Rows.ItemRowProps = itemData.props;
                flag = value > cast(itemData.props.distance, Float);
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
                if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                    var ray0Var22: LevelMap = (parent4._level == null ? null : parent4._level.map);
                    var ray0HCx: Int = e1.cx;
                    var ray0HCy: Int = e1.cy;
                    ray0Var24 = ray0Var22.hasColl(ray0HCx, ray0HCy);
                } else {
                    ray0Var24 = false;
                }
                if (ray0Var24) {
                    ray0Var397_2 = (cast parent4 : Entity).sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || (cast parent4 : Entity).sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var ray0Var132: Int = Std.int((parent4.cx + parent4.xr) * 24.0 / 24.0);
                    var ray0Var140: Int = Std.int(((parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5) / 24.0);
                    var ray0Var149: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                    var ray0Var162: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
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
            this.target = e1;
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
        var enumParam: String;
        var a1: Float;
        if (this.cd.fastCheck.exists(134217728)) {
            var tx2: Float = this.tx;
            var ty: Float = this.ty;
            var value2: Float = (this.cx + this.xr) * 24.0;
            var value8: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((value2 - tx2) * (value2 - tx2) + (value8 - ty) * (value8 - ty)) <= 30.0) {
                if (this._baseInfCache == null) {
                    var item3: tool.InventItem = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind2: tool.InventItemKind = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam2347):
                                enumParam = enumParam2347;
                            case Active(enumParam2348):
                                enumParam = enumParam2348;
                            case Talisman(enumParam2349):
                                enumParam = enumParam2349;
                            case BagItem(enumParam2350):
                                enumParam = enumParam2350;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam2351):
                                enumParam = enumParam2351;
                            case PreciousLoot(enumParam2352):
                                enumParam = enumParam2352;
                            case Meta(enumParam2353):
                                enumParam = enumParam2353;
                            case Perk(enumParam2354):
                                enumParam = enumParam2354;
                            case Skin(enumParam2355):
                                enumParam = enumParam2355;
                            case Head(enumParam2356):
                                enumParam = enumParam2356;
                            case Aspect(enumParam2357):
                                enumParam = enumParam2357;
                            case BossRushStatueUnlock(enumParam2358):
                                enumParam = enumParam2358;
                        }
                        item3._itemData = dataItem.byId.get(enumParam);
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
                    var e1: Entity = e.next();
                    var flag37: Bool;
                    if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                        var value10: Float;
                        if (e1 == null) {
                            value10 = 99999.0;
                        } else {
                            var value3: Float;
                            if (e1 == null) {
                                value3 = 99999.0;
                            } else {
                                var cx2: Int = this.cx;
                                var cx3: Float = cx2;
                                var xr2: Float = this.xr;
                                var value4: Float = cx3 + xr2;
                                var e1Cx: Int = e1.cx;
                                var e1Cx2: Float = e1Cx;
                                var e1Xr: Float = e1.xr;
                                var value11: Float = value4 - (e1Cx2 + e1Xr);
                                var cy2: Int = this.cy;
                                var cy3: Float = cy2;
                                var yr2: Float = this.yr;
                                var value5: Float = cy3 + yr2;
                                var hei: Float = this.hei;
                                var value6: Float = value5 - 0.020833333333333332 * hei;
                                var e1Cy: Int = e1.cy;
                                var e1Cy2: Float = e1Cy;
                                var e1Yr: Float = e1.yr;
                                var value7: Float = e1Cy2 + e1Yr;
                                var e1Hei: Float = e1.hei;
                                var value12: Float = value7 - 0.020833333333333332 * e1Hei;
                                value3 = value11 * value11 + (value6 - value12) * (value6 - value12);
                            }
                            value10 = Math.sqrt(value3);
                        }
                        flag37 = value10 <= cast(r, Float);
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
                                    case Weapon(enumParam2359):
                                        enumParam = enumParam2359;
                                    case Active(enumParam2360):
                                        enumParam = enumParam2360;
                                    case Talisman(enumParam2361):
                                        enumParam = enumParam2361;
                                    case BagItem(enumParam2362):
                                        enumParam = enumParam2362;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam2363):
                                        enumParam = enumParam2363;
                                    case PreciousLoot(enumParam2364):
                                        enumParam = enumParam2364;
                                    case Meta(enumParam2365):
                                        enumParam = enumParam2365;
                                    case Perk(enumParam2366):
                                        enumParam = enumParam2366;
                                    case Skin(enumParam2367):
                                        enumParam = enumParam2367;
                                    case Head(enumParam2368):
                                        enumParam = enumParam2368;
                                    case Aspect(enumParam2369):
                                        enumParam = enumParam2369;
                                    case BossRushStatueUnlock(enumParam2370):
                                        enumParam = enumParam2370;
                                }
                                var byId: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                                item4._itemData = dataItem2.byId.get(enumParam);
                            }
                            itemData2 = (cast item4._itemData);
                            this._baseInfCache = itemData2;
                        } else {
                            itemData2 = this._baseInfCache;
                        }
                        props = itemData2.props;
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(parent3, item5, itemData2.props.power);
                        a.addTag(7);
                        tool.atk.AttackUtils.hit(a, e1);
                    }
                }
                this._level.viewport.shakeS(0.4, 0.4, 1.0);
                super.destroy();
            }
            a1 = Math.atan2(this.ty - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), this.tx - (this.cx + this.xr) * 24.0);
            var dx2: Float = (this : Chicken).dx;
            var value13: Float = Math.cos(a1);
            if (this._baseInfCache == null) {
                var item6: tool.InventItem = this.item;
                if (item6._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind4: tool.InventItemKind = item6.kind;
                    switch (kind4) {
                        case Weapon(enumParam2371):
                            enumParam = enumParam2371;
                        case Active(enumParam2372):
                            enumParam = enumParam2372;
                        case Talisman(enumParam2373):
                            enumParam = enumParam2373;
                        case BagItem(enumParam2374):
                            enumParam = enumParam2374;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam2375):
                            enumParam = enumParam2375;
                        case PreciousLoot(enumParam2376):
                            enumParam = enumParam2376;
                        case Meta(enumParam2377):
                            enumParam = enumParam2377;
                        case Perk(enumParam2378):
                            enumParam = enumParam2378;
                        case Skin(enumParam2379):
                            enumParam = enumParam2379;
                        case Head(enumParam2380):
                            enumParam = enumParam2380;
                        case Aspect(enumParam2381):
                            enumParam = enumParam2381;
                        case BossRushStatueUnlock(enumParam2382):
                            enumParam = enumParam2382;
                    }
                    item6._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item6._itemData);
                this._baseInfCache = itemData3;
            } else {
                itemData3 = this._baseInfCache;
            }
            (this : Chicken).dx = dx2 + value13 * cast(itemData3.props.speed2, Float);
            var dy2: Float = (this : Chicken).dy;
            var value14: Float = Math.sin(a1);
            if (this._baseInfCache == null) {
                var item7: tool.InventItem = this.item;
                if (item7._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind5: tool.InventItemKind = item7.kind;
                    switch (kind5) {
                        case Weapon(enumParam2383):
                            enumParam = enumParam2383;
                        case Active(enumParam2384):
                            enumParam = enumParam2384;
                        case Talisman(enumParam2385):
                            enumParam = enumParam2385;
                        case BagItem(enumParam2386):
                            enumParam = enumParam2386;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam2387):
                            enumParam = enumParam2387;
                        case PreciousLoot(enumParam2388):
                            enumParam = enumParam2388;
                        case Meta(enumParam2389):
                            enumParam = enumParam2389;
                        case Perk(enumParam2390):
                            enumParam = enumParam2390;
                        case Skin(enumParam2391):
                            enumParam = enumParam2391;
                        case Head(enumParam2392):
                            enumParam = enumParam2392;
                        case Aspect(enumParam2393):
                            enumParam = enumParam2393;
                        case BossRushStatueUnlock(enumParam2394):
                            enumParam = enumParam2394;
                    }
                    item7._itemData = dataItem4.byId.get(enumParam);
                }
                itemData4 = (cast item7._itemData);
                this._baseInfCache = itemData4;
            } else {
                itemData4 = this._baseInfCache;
            }
            (this : Chicken).dy = dy2 + value14 * cast(itemData4.props.speed2, Float);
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
                    var value16: Float = parent4.cx + parent4.xr - (target2.cx + target2.xr);
                    var value17: Float = parent4.cy + parent4.yr - ctlHalf * parent4.hei - (target2.cy + target2.yr - ctlHalf * target2.hei);
                    ty = value16 * value16 + value17 * value17;
                }
                value15 = Math.sqrt(ty);
            }
            if (this._baseInfCache == null) {
                var item8: tool.InventItem = this.item;
                if (item8._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind6: tool.InventItemKind = item8.kind;
                    switch (kind6) {
                        case Weapon(enumParam2395):
                            enumParam = enumParam2395;
                        case Active(enumParam2396):
                            enumParam = enumParam2396;
                        case Talisman(enumParam2397):
                            enumParam = enumParam2397;
                        case BagItem(enumParam2398):
                            enumParam = enumParam2398;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam2399):
                            enumParam = enumParam2399;
                        case PreciousLoot(enumParam2400):
                            enumParam = enumParam2400;
                        case Meta(enumParam2401):
                            enumParam = enumParam2401;
                        case Perk(enumParam2402):
                            enumParam = enumParam2402;
                        case Skin(enumParam2403):
                            enumParam = enumParam2403;
                        case Head(enumParam2404):
                            enumParam = enumParam2404;
                        case Aspect(enumParam2405):
                            enumParam = enumParam2405;
                        case BossRushStatueUnlock(enumParam2406):
                            enumParam = enumParam2406;
                    }
                    item8._itemData = dataItem5.byId.get(enumParam);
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
                var tr0_var13: Bool;
                if (Std.is(target3, en.inter.Door) || Std.is(target3, en.active.EtheralDoorSocle)) {
                    var tr0_var9: level.LevelMap;
                    if (parent5._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = parent5._level.map;
                    }
                    var tr0_eCx: Int = target3.cx;
                    var tr0_eCy: Int = target3.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                var tr0_var361_2: Bool;
                if (tr0_var13) {
                    tr0_var361_2 = parent5.sightCheckCase(target3.cx - 1, target3.cy, (null : Null<Int>)) || parent5.sightCheckCase(target3.cx + 1, target3.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((parent5.cx + parent5.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((parent5.cy + parent5.yr) * 24.0 - parent5.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((target3.cx + target3.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((target3.cy + target3.yr) * 24.0 - target3.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        var tr0_var129: level.LevelMap;
                        if ((parent5 : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (parent5 : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var tr0_var16: level.LevelMap;
                                if ((parent5 : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (parent5 : Entity)._level.map;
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
                            if ((parent5 : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (parent5 : Entity)._level.map;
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
                            if ((parent5 : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (parent5 : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var tr0_var35: level.LevelMap;
                                    if ((parent5 : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (parent5 : Entity)._level.map;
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
                                if ((parent5 : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (parent5 : Entity)._level.map;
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
                            var tr0_var50: Int = (tr0_var49 < tr0_var31 ? 1 : -1);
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
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? parent5.isPositionEmptyWithoutOneWay : parent5.isPositionEmpty);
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
                            var tr0_var625: Int = (tr0_var624 < tr0_var601 ? 1 : -1);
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
            if (this.cd.fastCheck.exists(838860800)) {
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
                            var value20: Float = this.cx + this.xr - (parent7.cx + parent7.xr);
                            var value21: Float = this.cy + this.yr - ctlHalf * this.hei - (parent7.cy + parent7.yr - ctlHalf * parent7.hei);
                            ty = value20 * value20 + value21 * value21;
                        }
                        value19 = Math.sqrt(ty);
                    }
                    var flag39: Bool;
                    if (value19 <= 7.0 && bpf != null && bpf == this.parent.get_pf()) {
                        var levelMap31: LevelMap = (this._level == null ? null : this._level.map);
                        var cx5: Int = this.cx;
                        var cy5: Int = this.cy;
                        flag39 = !(levelMap31.hasColl(cx5, cy5));
                    } else {
                        flag39 = false;
                    }
                    if (flag39) {
                        this.stopFlight();
                    } else {
                        var cd2: tool.Cooldown = this.cd;
                        var ty: Float = 0.3 * this.cd.baseFps;
                        var flag40: Bool;
                        if (cd2.fastCheck.exists(694157312)) {
                            flag40 = true;
                        } else {
                            cd2._setF(694157312, ty, false);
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
                            var value2: Float = (parent8.cx + parent8.xr) * 24.0 + Math.random() * 15.0 * (Std.random(2) * 2 - 1);
                            var parent9: Entity = this.parent;
                            this.goto(value2, (parent9.cy + parent9.yr) * 24.0 - 48.0);
                        }
                    }
                }
                var value22: Float = (this.cx + this.xr) * 24.0;
                var ty: Float = (this.cy + this.yr) * 24.0;
                var value2: Float = this.tx;
                var ty2: Float = this.ty;
                var d: Float = Math.sqrt((value22 - value2) * (value22 - value2) + (ty - ty2) * (ty - ty2));
                if (d > 5.0) {
                    a1 = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                    var dx3: Float = (this : Chicken).dx;
                    var value23: Float = Math.cos(a1);
                    if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                        if (this._buffedInfCache != null) {
                            buffedInfCache = this._buffedInfCache;
                        } else {
                            if (this._baseInfCache == null) {
                                var item9: tool.InventItem = this.item;
                                if (item9._itemData == null) {
                                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind7: tool.InventItemKind = item9.kind;
                                    switch (kind7) {
                                        case Weapon(enumParam2407):
                                            enumParam = enumParam2407;
                                        case Active(enumParam2408):
                                            enumParam = enumParam2408;
                                        case Talisman(enumParam2409):
                                            enumParam = enumParam2409;
                                        case BagItem(enumParam2410):
                                            enumParam = enumParam2410;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam2411):
                                            enumParam = enumParam2411;
                                        case PreciousLoot(enumParam2412):
                                            enumParam = enumParam2412;
                                        case Meta(enumParam2413):
                                            enumParam = enumParam2413;
                                        case Perk(enumParam2414):
                                            enumParam = enumParam2414;
                                        case Skin(enumParam2415):
                                            enumParam = enumParam2415;
                                        case Head(enumParam2416):
                                            enumParam = enumParam2416;
                                        case Aspect(enumParam2417):
                                            enumParam = enumParam2417;
                                        case BossRushStatueUnlock(enumParam2418):
                                            enumParam = enumParam2418;
                                    }
                                    item9._itemData = dataItem6.byId.get(enumParam);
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
                                            case Weapon(enumParam2419):
                                                enumParam = enumParam2419;
                                            case Active(enumParam2420):
                                                enumParam = enumParam2420;
                                            case Talisman(enumParam2421):
                                                enumParam = enumParam2421;
                                            case BagItem(enumParam2422):
                                                enumParam = enumParam2422;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam2423):
                                                enumParam = enumParam2423;
                                            case PreciousLoot(enumParam2424):
                                                enumParam = enumParam2424;
                                            case Meta(enumParam2425):
                                                enumParam = enumParam2425;
                                            case Perk(enumParam2426):
                                                enumParam = enumParam2426;
                                            case Skin(enumParam2427):
                                                enumParam = enumParam2427;
                                            case Head(enumParam2428):
                                                enumParam = enumParam2428;
                                            case Aspect(enumParam2429):
                                                enumParam = enumParam2429;
                                            case BossRushStatueUnlock(enumParam2430):
                                                enumParam = enumParam2430;
                                        }
                                        item11._itemData = dataItem7.byId.get(enumParam);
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
                                            case Weapon(enumParam2431):
                                                enumParam = enumParam2431;
                                            case Active(enumParam2432):
                                                enumParam = enumParam2432;
                                            case Talisman(enumParam2433):
                                                enumParam = enumParam2433;
                                            case BagItem(enumParam2434):
                                                enumParam = enumParam2434;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam2435):
                                                enumParam = enumParam2435;
                                            case PreciousLoot(enumParam2436):
                                                enumParam = enumParam2436;
                                            case Meta(enumParam2437):
                                                enumParam = enumParam2437;
                                            case Perk(enumParam2438):
                                                enumParam = enumParam2438;
                                            case Skin(enumParam2439):
                                                enumParam = enumParam2439;
                                            case Head(enumParam2440):
                                                enumParam = enumParam2440;
                                            case Aspect(enumParam2441):
                                                enumParam = enumParam2441;
                                            case BossRushStatueUnlock(enumParam2442):
                                                enumParam = enumParam2442;
                                        }
                                        item12._itemData = dataItem8.byId.get(enumParam);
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
                                    case Weapon(enumParam2443):
                                        enumParam = enumParam2443;
                                    case Active(enumParam2444):
                                        enumParam = enumParam2444;
                                    case Talisman(enumParam2445):
                                        enumParam = enumParam2445;
                                    case BagItem(enumParam2446):
                                        enumParam = enumParam2446;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam2447):
                                        enumParam = enumParam2447;
                                    case PreciousLoot(enumParam2448):
                                        enumParam = enumParam2448;
                                    case Meta(enumParam2449):
                                        enumParam = enumParam2449;
                                    case Perk(enumParam2450):
                                        enumParam = enumParam2450;
                                    case Skin(enumParam2451):
                                        enumParam = enumParam2451;
                                    case Head(enumParam2452):
                                        enumParam = enumParam2452;
                                    case Aspect(enumParam2453):
                                        enumParam = enumParam2453;
                                    case BossRushStatueUnlock(enumParam2454):
                                        enumParam = enumParam2454;
                                }
                                item14._itemData = dataItem9.byId.get(enumParam);
                            }
                            itemData9 = (cast item14._itemData);
                            this._baseInfCache = itemData9;
                            buffedInfCache = itemData9;
                        } else {
                            buffedInfCache = this._baseInfCache;
                        }
                    }
                    (this : Chicken).dx = dx3 + value23 * cast(buffedInfCache.props.speed, Float);
                    var dy3: Float = (this : Chicken).dy;
                    var value24: Float = Math.sin(a1);
                    if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                        if (this._buffedInfCache != null) {
                            buffedInfCache2 = this._buffedInfCache;
                        } else {
                            if (this._baseInfCache == null) {
                                var item15: tool.InventItem = this.item;
                                if (item15._itemData == null) {
                                    var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind11: tool.InventItemKind = item15.kind;
                                    switch (kind11) {
                                        case Weapon(enumParam2455):
                                            enumParam = enumParam2455;
                                        case Active(enumParam2456):
                                            enumParam = enumParam2456;
                                        case Talisman(enumParam2457):
                                            enumParam = enumParam2457;
                                        case BagItem(enumParam2458):
                                            enumParam = enumParam2458;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam2459):
                                            enumParam = enumParam2459;
                                        case PreciousLoot(enumParam2460):
                                            enumParam = enumParam2460;
                                        case Meta(enumParam2461):
                                            enumParam = enumParam2461;
                                        case Perk(enumParam2462):
                                            enumParam = enumParam2462;
                                        case Skin(enumParam2463):
                                            enumParam = enumParam2463;
                                        case Head(enumParam2464):
                                            enumParam = enumParam2464;
                                        case Aspect(enumParam2465):
                                            enumParam = enumParam2465;
                                        case BossRushStatueUnlock(enumParam2466):
                                            enumParam = enumParam2466;
                                    }
                                    item15._itemData = dataItem10.byId.get(enumParam);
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
                                            case Weapon(enumParam2467):
                                                enumParam = enumParam2467;
                                            case Active(enumParam2468):
                                                enumParam = enumParam2468;
                                            case Talisman(enumParam2469):
                                                enumParam = enumParam2469;
                                            case BagItem(enumParam2470):
                                                enumParam = enumParam2470;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam2471):
                                                enumParam = enumParam2471;
                                            case PreciousLoot(enumParam2472):
                                                enumParam = enumParam2472;
                                            case Meta(enumParam2473):
                                                enumParam = enumParam2473;
                                            case Perk(enumParam2474):
                                                enumParam = enumParam2474;
                                            case Skin(enumParam2475):
                                                enumParam = enumParam2475;
                                            case Head(enumParam2476):
                                                enumParam = enumParam2476;
                                            case Aspect(enumParam2477):
                                                enumParam = enumParam2477;
                                            case BossRushStatueUnlock(enumParam2478):
                                                enumParam = enumParam2478;
                                        }
                                        item17._itemData = dataItem11.byId.get(enumParam);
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
                                            case Weapon(enumParam2479):
                                                enumParam = enumParam2479;
                                            case Active(enumParam2480):
                                                enumParam = enumParam2480;
                                            case Talisman(enumParam2481):
                                                enumParam = enumParam2481;
                                            case BagItem(enumParam2482):
                                                enumParam = enumParam2482;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam2483):
                                                enumParam = enumParam2483;
                                            case PreciousLoot(enumParam2484):
                                                enumParam = enumParam2484;
                                            case Meta(enumParam2485):
                                                enumParam = enumParam2485;
                                            case Perk(enumParam2486):
                                                enumParam = enumParam2486;
                                            case Skin(enumParam2487):
                                                enumParam = enumParam2487;
                                            case Head(enumParam2488):
                                                enumParam = enumParam2488;
                                            case Aspect(enumParam2489):
                                                enumParam = enumParam2489;
                                            case BossRushStatueUnlock(enumParam2490):
                                                enumParam = enumParam2490;
                                        }
                                        item18._itemData = dataItem12.byId.get(enumParam);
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
                                    case Weapon(enumParam2491):
                                        enumParam = enumParam2491;
                                    case Active(enumParam2492):
                                        enumParam = enumParam2492;
                                    case Talisman(enumParam2493):
                                        enumParam = enumParam2493;
                                    case BagItem(enumParam2494):
                                        enumParam = enumParam2494;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam2495):
                                        enumParam = enumParam2495;
                                    case PreciousLoot(enumParam2496):
                                        enumParam = enumParam2496;
                                    case Meta(enumParam2497):
                                        enumParam = enumParam2497;
                                    case Perk(enumParam2498):
                                        enumParam = enumParam2498;
                                    case Skin(enumParam2499):
                                        enumParam = enumParam2499;
                                    case Head(enumParam2500):
                                        enumParam = enumParam2500;
                                    case Aspect(enumParam2501):
                                        enumParam = enumParam2501;
                                    case BossRushStatueUnlock(enumParam2502):
                                        enumParam = enumParam2502;
                                }
                                item20._itemData = dataItem13.byId.get(enumParam);
                            }
                            itemData13 = (cast item20._itemData);
                            this._baseInfCache = itemData13;
                            buffedInfCache2 = itemData13;
                        } else {
                            buffedInfCache2 = this._baseInfCache;
                        }
                    }
                    (this : Chicken).dy = dy3 + value24 * cast(buffedInfCache2.props.speed, Float);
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
                                var value26: Float = this.cx + this.xr - (target6.cx + target6.xr);
                                var value27: Float = this.cy + this.yr - ctlHalf * this.hei - (target6.cy + target6.yr - ctlHalf * target6.hei);
                                ty = value26 * value26 + value27 * value27;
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
                        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                            if (this._buffedInfCache != null) {
                                buffedInfCache3 = this._buffedInfCache;
                            } else {
                                if (this._baseInfCache == null) {
                                    var item21: tool.InventItem = this.item;
                                    if (item21._itemData == null) {
                                        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var kind15: tool.InventItemKind = item21.kind;
                                        switch (kind15) {
                                            case Weapon(enumParam2503):
                                                enumParam = enumParam2503;
                                            case Active(enumParam2504):
                                                enumParam = enumParam2504;
                                            case Talisman(enumParam2505):
                                                enumParam = enumParam2505;
                                            case BagItem(enumParam2506):
                                                enumParam = enumParam2506;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam2507):
                                                enumParam = enumParam2507;
                                            case PreciousLoot(enumParam2508):
                                                enumParam = enumParam2508;
                                            case Meta(enumParam2509):
                                                enumParam = enumParam2509;
                                            case Perk(enumParam2510):
                                                enumParam = enumParam2510;
                                            case Skin(enumParam2511):
                                                enumParam = enumParam2511;
                                            case Head(enumParam2512):
                                                enumParam = enumParam2512;
                                            case Aspect(enumParam2513):
                                                enumParam = enumParam2513;
                                            case BossRushStatueUnlock(enumParam2514):
                                                enumParam = enumParam2514;
                                        }
                                        item21._itemData = dataItem14.byId.get(enumParam);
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
                                                case Weapon(enumParam2515):
                                                    enumParam = enumParam2515;
                                                case Active(enumParam2516):
                                                    enumParam = enumParam2516;
                                                case Talisman(enumParam2517):
                                                    enumParam = enumParam2517;
                                                case BagItem(enumParam2518):
                                                    enumParam = enumParam2518;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(enumParam2519):
                                                    enumParam = enumParam2519;
                                                case PreciousLoot(enumParam2520):
                                                    enumParam = enumParam2520;
                                                case Meta(enumParam2521):
                                                    enumParam = enumParam2521;
                                                case Perk(enumParam2522):
                                                    enumParam = enumParam2522;
                                                case Skin(enumParam2523):
                                                    enumParam = enumParam2523;
                                                case Head(enumParam2524):
                                                    enumParam = enumParam2524;
                                                case Aspect(enumParam2525):
                                                    enumParam = enumParam2525;
                                                case BossRushStatueUnlock(enumParam2526):
                                                    enumParam = enumParam2526;
                                            }
                                            item23._itemData = dataItem15.byId.get(enumParam);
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
                                                case Weapon(enumParam2527):
                                                    enumParam = enumParam2527;
                                                case Active(enumParam2528):
                                                    enumParam = enumParam2528;
                                                case Talisman(enumParam2529):
                                                    enumParam = enumParam2529;
                                                case BagItem(enumParam2530):
                                                    enumParam = enumParam2530;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(enumParam2531):
                                                    enumParam = enumParam2531;
                                                case PreciousLoot(enumParam2532):
                                                    enumParam = enumParam2532;
                                                case Meta(enumParam2533):
                                                    enumParam = enumParam2533;
                                                case Perk(enumParam2534):
                                                    enumParam = enumParam2534;
                                                case Skin(enumParam2535):
                                                    enumParam = enumParam2535;
                                                case Head(enumParam2536):
                                                    enumParam = enumParam2536;
                                                case Aspect(enumParam2537):
                                                    enumParam = enumParam2537;
                                                case BossRushStatueUnlock(enumParam2538):
                                                    enumParam = enumParam2538;
                                            }
                                            item24._itemData = dataItem16.byId.get(enumParam);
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
                                        case Weapon(enumParam2539):
                                            enumParam = enumParam2539;
                                        case Active(enumParam2540):
                                            enumParam = enumParam2540;
                                        case Talisman(enumParam2541):
                                            enumParam = enumParam2541;
                                        case BagItem(enumParam2542):
                                            enumParam = enumParam2542;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam2543):
                                            enumParam = enumParam2543;
                                        case PreciousLoot(enumParam2544):
                                            enumParam = enumParam2544;
                                        case Meta(enumParam2545):
                                            enumParam = enumParam2545;
                                        case Perk(enumParam2546):
                                            enumParam = enumParam2546;
                                        case Skin(enumParam2547):
                                            enumParam = enumParam2547;
                                        case Head(enumParam2548):
                                            enumParam = enumParam2548;
                                        case Aspect(enumParam2549):
                                            enumParam = enumParam2549;
                                        case BossRushStatueUnlock(enumParam2550):
                                            enumParam = enumParam2550;
                                    }
                                    item26._itemData = dataItem17.byId.get(enumParam);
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
            if (!this.cd.fastCheck.exists(689963008) && this.target != null && this.shoot.isReady()) {
                var target9: Entity = this.target;
                var tr1_rtFlag0:Bool = false;
                var tr1_rtLimit0:Null<Int> = null;
                var tr1_rtOwner0:Entity = this;
                var tr1_var13: Bool;
                if (Std.is(target9, en.inter.Door) || Std.is(target9, en.active.EtheralDoorSocle)) {
                    var tr1_var9: level.LevelMap;
                    if (this._level == null) {
                        tr1_var9 = null;
                    } else {
                        tr1_var9 = this._level.map;
                    }
                    var tr1_eCx: Int = target9.cx;
                    var tr1_eCy: Int = target9.cy;
                    tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                } else {
                    tr1_var13 = false;
                }
                if (tr1_var13) {
                    tr1_var361_2 = super.sightCheckCase(target9.cx - 1, target9.cy, (null : Null<Int>)) || super.sightCheckCase(target9.cx + 1, target9.cy, (null : Null<Int>));
                } else {
                    var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr1_var115: Int = Std.int((target9.cx + target9.xr) * 24.0 / 24.0);
                    var tr1_var126: Int = Std.int(((target9.cy + target9.yr) * 24.0 - target9.hei * 0.5) / 24.0);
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
                            var tr1_var50: Int = (tr1_var49 < tr1_var31 ? 1 : -1);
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
                            var tr1_var625: Int = (tr1_var624 < tr1_var601 ? 1 : -1);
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
                this.shoot.prepare(null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.Chicken.__eclids;
    }
}
