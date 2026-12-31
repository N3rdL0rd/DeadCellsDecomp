// This file has been completely decompiled.
package en.active;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;

class StandardTurret extends en.active.Turret {
    @:generated public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.StandardTurret {
        var e: en.active.StandardTurret = new en.active.StandardTurret(h, cx, cy, i);
        e.init();
        return e;
    }

    @:s public var rangeCase: Int;
    @:s public var ammo: Int;
    public var bow: HSprite;
    public var saws: Array<HSprite>;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        var enumParam: String;
        super(h, cx, cy, i);
        this.hei = 28.799999999999997;
        this.radius = 15.600000000000001;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind: tool.InventItemKind;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam37):
                        enumParam = enumParam37;
                    case Active(enumParam38):
                        enumParam = enumParam38;
                    case Talisman(enumParam39):
                        enumParam = enumParam39;
                    case BagItem(enumParam40):
                        enumParam = enumParam40;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam41):
                        enumParam = enumParam41;
                    case PreciousLoot(enumParam42):
                        enumParam = enumParam42;
                    case Meta(enumParam43):
                        enumParam = enumParam43;
                    case Perk(enumParam44):
                        enumParam = enumParam44;
                    case Skin(enumParam45):
                        enumParam = enumParam45;
                    case Head(enumParam46):
                        enumParam = enumParam46;
                    case Aspect(enumParam47):
                        enumParam = enumParam47;
                    case BossRushStatueUnlock(enumParam48):
                        enumParam = enumParam48;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
        }
        @:bypassAccessor this.ammo = cast(itemData.props.count, Int);
    }

    @:generated public static var __eclids: Array<Int> = [6999, 41031, 30318, 38538];

    public override function initGfx(): Void {
        var itemData: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        super.initGfx();
        this.saws = ([] : Array<HSprite>);
        for (i in 0...({
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam104):
                        enumParam = enumParam104;
                    case Active(enumParam105):
                        enumParam = enumParam105;
                    case Talisman(enumParam106):
                        enumParam = enumParam106;
                    case BagItem(enumParam107):
                        enumParam = enumParam107;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam108):
                        enumParam = enumParam108;
                    case PreciousLoot(enumParam109):
                        enumParam = enumParam109;
                    case Meta(enumParam110):
                        enumParam = enumParam110;
                    case Perk(enumParam111):
                        enumParam = enumParam111;
                    case Skin(enumParam112):
                        enumParam = enumParam112;
                    case Head(enumParam113):
                        enumParam = enumParam113;
                    case Aspect(enumParam114):
                        enumParam = enumParam114;
                    case BossRushStatueUnlock(enumParam115):
                        enumParam = enumParam115;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
        }
        itemData;
        }).props.count) {
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            var rtSpriteSmooth62: Null<Bool> = null;
            var rtSpriteParent62: h2d.Object = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var e: HSprite = new HSprite(Assets.gameElements, "flyingSaw", n);
            if (rtSpriteParent62 != null) {
                rtSpriteParent62.addChild(e);
            }
            var ePivot: SpritePivot = e.pivot;
            ePivot.centerFactorX = cast(centerFactorX, Float);
            ePivot.centerFactorY = cast(centerFactorY, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (rtSpriteSmooth62 != null) {
                e.smooth = rtSpriteSmooth62;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
            this.saws.push(e);
        }
        super.initSprite(Assets.gameElements, "sawThrower", 0.5, cast 1, null, null, null, null);
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        var rtSpriteSmooth90: Null<Bool> = null;
        var rtSpriteParent90: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "sawThrowerBow", n2);
        if (rtSpriteParent90 != null) {
            rtSpriteParent90.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX2, Float);
        pivot.centerFactorY = cast(centerFactorY2, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (rtSpriteSmooth90 != null) {
            hSprite.smooth = rtSpriteSmooth90;
        }
        this.bow = hSprite;
        this._level.scroller.addChildAt(this.bow, Const.DP_ROOM_MAIN);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.bow != null) {
            this.bow.set_visible(!this.isOutOfGame && this.visible);
        }
        for (s in this.saws) {
            s.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 10;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 14.0;
    }

    public override function dispose(): Void {
        super.dispose();
        var bow: HSprite = this.bow;
        if (bow != null && bow.parent != null) {
            bow.parent.removeChild(bow);
        }
        for (e in this.saws) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.saws = null;
    }

    public override function initStats(): Void {
        super.initStats();
        this.rangeCase = Std.int(Std.int(cast 11) * 1.5);
        var n: Int = this.rangeCase + 1;
        for (x in -this.rangeCase...n) {
            super.addActiveCell(x, -1);
            super.addActiveCell(x, 0);
            super.addActiveCell(x, 1);
        }
    }

    public override function getAttackTarget(): Entity {
        if (this.affects[37].length > 0) {
            return null;
        }
        var t: tool.TargetHelper = this._team.get_targetHelper().init(this);
        t.filterByDeltaCells(this.activeCells);
        var src: Entity = null;
        var spot: Null<Int> = null;
        t.filterBySight(src, spot);
        t.filterUntargetables();
        t.filterByClass(en.Mob);
        t.importantMob(3.0);
        t.weaks(2.5);
        t.wounded(0.5);
        return t.getBest();
    }

    public override function shoot(e: Entity): Void {
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        var propsDps2: Float;
        var str: String;
        var value: Float;
        var value2: Float;
        var itemData4: Rows.ItemRow2;
        var dir: Int;
        var pivot: SpritePivot;
        var libGroup: LibGroup;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        var value3: Float;
        var itemData5: Rows.ItemRow2;
        var itemData6: Rows.ItemRow2;
        var frames: Float;
        super.shoot(e);
        var sdir: Int = (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (sdir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        var bow2: HSprite = this.bow;
        bow2.scaleX = 0.5 * -this.dir;
        var bow3: HSprite = this.bow;
        bow3.scaleY += 0.5;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(413138944, 0.2 * this.cd.baseFps, false);
        var itemData7: Rows.ItemRow2;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        if (this.item == null) {
            itemData7 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem3 = Data.item;
                var enumParam: String;
                var kind4: tool.InventItemKind = item3.kind;
                switch (kind4) {
                    case Weapon(enumParam679):
                        enumParam = enumParam679;
                    case Active(enumParam680):
                        enumParam = enumParam680;
                    case Talisman(enumParam681):
                        enumParam = enumParam681;
                    case BagItem(enumParam682):
                        enumParam = enumParam682;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam683):
                        enumParam = enumParam683;
                    case PreciousLoot(enumParam684):
                        enumParam = enumParam684;
                    case Meta(enumParam685):
                        enumParam = enumParam685;
                    case Perk(enumParam686):
                        enumParam = enumParam686;
                    case Skin(enumParam687):
                        enumParam = enumParam687;
                    case Head(enumParam688):
                        enumParam = enumParam688;
                    case Aspect(enumParam689):
                        enumParam = enumParam689;
                    case BossRushStatueUnlock(enumParam690):
                        enumParam = enumParam690;
                }
                item3._itemData = dataItem3.byId.get(enumParam);
            }
            itemData7 = (cast item3._itemData);
        }
        var propsEffectCD: Null<Float> = itemData7.props.effectCD;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam: String;
                var kind5: tool.InventItemKind = item4.kind;
                switch (kind5) {
                    case Weapon(enumParam691):
                        enumParam = enumParam691;
                    case Active(enumParam692):
                        enumParam = enumParam692;
                    case Talisman(enumParam693):
                        enumParam = enumParam693;
                    case BagItem(enumParam694):
                        enumParam = enumParam694;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam695):
                        enumParam = enumParam695;
                    case PreciousLoot(enumParam696):
                        enumParam = enumParam696;
                    case Meta(enumParam697):
                        enumParam = enumParam697;
                    case Perk(enumParam698):
                        enumParam = enumParam698;
                    case Skin(enumParam699):
                        enumParam = enumParam699;
                    case Head(enumParam700):
                        enumParam = enumParam700;
                    case Aspect(enumParam701):
                        enumParam = enumParam701;
                    case BossRushStatueUnlock(enumParam702):
                        enumParam = enumParam702;
                }
                item4._itemData = dataItem4.byId.get(enumParam);
            }
            itemData = (cast item4._itemData);
        }
        var value4: Float = cast(propsEffectCD, Float) * ((cast(itemData.props.count, Int) : Int) - 1);
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam: String;
                var kind6: tool.InventItemKind = item5.kind;
                switch (kind6) {
                    case Weapon(enumParam703):
                        enumParam = enumParam703;
                    case Active(enumParam704):
                        enumParam = enumParam704;
                    case Talisman(enumParam705):
                        enumParam = enumParam705;
                    case BagItem(enumParam706):
                        enumParam = enumParam706;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam707):
                        enumParam = enumParam707;
                    case PreciousLoot(enumParam708):
                        enumParam = enumParam708;
                    case Meta(enumParam709):
                        enumParam = enumParam709;
                    case Perk(enumParam710):
                        enumParam = enumParam710;
                    case Skin(enumParam711):
                        enumParam = enumParam711;
                    case Head(enumParam712):
                        enumParam = enumParam712;
                    case Aspect(enumParam713):
                        enumParam = enumParam713;
                    case BossRushStatueUnlock(enumParam714):
                        enumParam = enumParam714;
                }
                item5._itemData = dataItem5.byId.get(enumParam);
            }
            itemData2 = (cast item5._itemData);
        }
        var totalDuration: Float = value4 + cast(itemData2.props.effectCharge, Float);
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam: String;
                var kind7: tool.InventItemKind = item6.kind;
                switch (kind7) {
                    case Weapon(enumParam715):
                        enumParam = enumParam715;
                    case Active(enumParam716):
                        enumParam = enumParam716;
                    case Talisman(enumParam717):
                        enumParam = enumParam717;
                    case BagItem(enumParam718):
                        enumParam = enumParam718;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam719):
                        enumParam = enumParam719;
                    case PreciousLoot(enumParam720):
                        enumParam = enumParam720;
                    case Meta(enumParam721):
                        enumParam = enumParam721;
                    case Perk(enumParam722):
                        enumParam = enumParam722;
                    case Skin(enumParam723):
                        enumParam = enumParam723;
                    case Head(enumParam724):
                        enumParam = enumParam724;
                    case Aspect(enumParam725):
                        enumParam = enumParam725;
                    case BossRushStatueUnlock(enumParam726):
                        enumParam = enumParam726;
                }
                item6._itemData = dataItem6.byId.get(enumParam);
            }
            itemData3 = (cast item6._itemData);
        }
        var propsDps: Dynamic = itemData3.props.dps;
        var rand: libs.Rand = null;
        var flag: Bool = false;
        if (propsDps == null) {
            propsDps2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(propsDps);
            switch (typeof) {
                case TInt, TFloat:
                    propsDps2 = cast(propsDps, Float);
                case TBool:
                    propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var propsDps3: Array<Float> = propsDps;
                        if (propsDps3.length == 1) {
                            if (flag || Cdb.NO_RANDOM) {
                                propsDps2 = propsDps3[0];
                            } else {
                                var propsDp: Float = propsDps3[0];
                                if (rand == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    value = 0.9 + rand.rand() * 0.20000000000000007;
                                }
                                var value5: Float = propsDp * value;
                                value2 = (Type.typeof(propsDps3[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                propsDps2 = value2;
                            }
                        } else {
                            if (flag) {
                                propsDps2 = (propsDps3[0] + propsDps3[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var propsDp2: Float = propsDps3[0];
                                    var propsDp3: Float = propsDps3[1];
                                    propsDps2 = propsDp2 + Math.random() * (propsDp3 - propsDp2);
                                } else {
                                    var propsDp4: Float = propsDps3[0];
                                    propsDps2 = propsDp4 + rand.rand() * (propsDps3[1] - propsDp4);
                                }
                            }
                        }
                case TClass(String):
                    propsDps2 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                default:
                    propsDps2 = 0.0;
            }
        }
        var dmg: Float = propsDps2 * totalDuration / cast(({
            if (this.item == null) {
                itemData4 = null;
            } else {
                var item7: tool.InventItem = this.item;
                if (item7._itemData == null) {
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var enumParam: String;
                    var kind8: tool.InventItemKind = item7.kind;
                    switch (kind8) {
                        case Weapon(enumParam727):
                            enumParam = enumParam727;
                        case Active(enumParam728):
                            enumParam = enumParam728;
                        case Talisman(enumParam729):
                            enumParam = enumParam729;
                        case BagItem(enumParam730):
                            enumParam = enumParam730;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam731):
                            enumParam = enumParam731;
                        case PreciousLoot(enumParam732):
                            enumParam = enumParam732;
                        case Meta(enumParam733):
                            enumParam = enumParam733;
                        case Perk(enumParam734):
                            enumParam = enumParam734;
                        case Skin(enumParam735):
                            enumParam = enumParam735;
                        case Head(enumParam736):
                            enumParam = enumParam736;
                        case Aspect(enumParam737):
                            enumParam = enumParam737;
                        case BossRushStatueUnlock(enumParam738):
                            enumParam = enumParam738;
                    }
                    item7._itemData = dataItem7.byId.get(enumParam);
                }
                itemData4 = (cast item7._itemData);
            }
                itemData4;
            }).props.count, Int);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, dmg);
        atk.breachBonus = -1.0;
        dir = (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
        var value6: Float = Math.random() * 0.05;
        var b: en.Bullet = new en.Bullet(this, atk, (dir == 1 ? 0.0 : 3.14) + value6 * (Std.random(2) * 2 - 1), 1.0, "smallArrow");
        b.init();
        var bSpr: HSprite = b.spr;
                var groupName: String = bSpr.groupName;
        bSpr.set(null, "flyingSaw");
        b.maxDist = this.rangeCase * 1.3 * 24.0;
        b.tail = en.BulletTail.Line(5668508, 0.5, null);
        b.addAllAffixesFrom(this.item);
        b.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
        if (this.life > 0 && !this.destroyed && a.isSuccess()) {
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam2: String;
                var kind2: tool.InventItemKind = arg0Item.kind;
                switch (kind2) {
                    case Weapon(enumParam78):
                        enumParam2 = enumParam78;
                    case Active(enumParam79):
                        enumParam2 = enumParam79;
                    case Talisman(enumParam80):
                        enumParam2 = enumParam80;
                    case BagItem(enumParam81):
                        enumParam2 = enumParam81;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam82):
                        enumParam2 = enumParam82;
                    case PreciousLoot(enumParam83):
                        enumParam2 = enumParam83;
                    case Meta(enumParam84):
                        enumParam2 = enumParam84;
                    case Perk(enumParam85):
                        enumParam2 = enumParam85;
                    case Skin(enumParam86):
                        enumParam2 = enumParam86;
                    case Head(enumParam87):
                        enumParam2 = enumParam87;
                    case Aspect(enumParam88):
                        enumParam2 = enumParam88;
                    case BossRushStatueUnlock(enumParam89):
                        enumParam2 = enumParam89;
                }
                arg0Item._itemData = dataItem.byId.get(enumParam2);
            }
            var propsDuration: Null<Float> = arg0Item._itemData.props.duration;
            var arg0Item2: tool.InventItem = this.item;
            if (arg0Item2._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam2: String;
                var kind3: tool.InventItemKind = arg0Item2.kind;
                switch (kind3) {
                    case Weapon(enumParam90):
                        enumParam2 = enumParam90;
                    case Active(enumParam91):
                        enumParam2 = enumParam91;
                    case Talisman(enumParam92):
                        enumParam2 = enumParam92;
                    case BagItem(enumParam93):
                        enumParam2 = enumParam93;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam94):
                        enumParam2 = enumParam94;
                    case PreciousLoot(enumParam95):
                        enumParam2 = enumParam95;
                    case Meta(enumParam96):
                        enumParam2 = enumParam96;
                    case Perk(enumParam97):
                        enumParam2 = enumParam97;
                    case Skin(enumParam98):
                        enumParam2 = enumParam98;
                    case Head(enumParam99):
                        enumParam2 = enumParam99;
                    case Aspect(enumParam100):
                        enumParam2 = enumParam100;
                    case BossRushStatueUnlock(enumParam101):
                        enumParam2 = enumParam101;
                }
                arg0Item2._itemData = dataItem2.byId.get(enumParam2);
            }
            var value7: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
            e.setAffectS(89, cast(propsDuration, Float), Const.scaleHeroValueToTier(arg0Item2._itemData.props.dps2, Std.int(value7)) * (1.0 + this.item.getDamageBonus()), null);
        }
    };
        this._level.fx.playAnimOld("shot", this.get_shootX(), this.get_shootY(), sdir, null, null, null);
        this._level.fx.shoot(this.get_shootX(), this.get_shootY(), (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX())), b.getTailColor());
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_turret_shot.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), 0.5, null, null);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(-1879048192, this.cd.baseFps, false);
        this.ammo--;
        if (this.ammo <= 0) {
            if (this.item == null) {
                itemData5 = null;
            } else {
                var item8: tool.InventItem = this.item;
                if (item8._itemData == null) {
                    var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var groupName: String;
                    var kind9: tool.InventItemKind = item8.kind;
                    switch (kind9) {
                        case Weapon(enumParam739):
                            groupName = enumParam739;
                        case Active(enumParam740):
                            groupName = enumParam740;
                        case Talisman(enumParam741):
                            groupName = enumParam741;
                        case BagItem(enumParam742):
                            groupName = enumParam742;
                        case __D_Passive:
                            groupName = null;
                        case Consumable(enumParam743):
                            groupName = enumParam743;
                        case PreciousLoot(enumParam744):
                            groupName = enumParam744;
                        case Meta(enumParam745):
                            groupName = enumParam745;
                        case Perk(enumParam746):
                            groupName = enumParam746;
                        case Skin(enumParam747):
                            groupName = enumParam747;
                        case Head(enumParam748):
                            groupName = enumParam748;
                        case Aspect(enumParam749):
                            groupName = enumParam749;
                        case BossRushStatueUnlock(enumParam750):
                            groupName = enumParam750;
                    }
                    item8._itemData = dataItem8.byId.get(groupName);
                }
                itemData5 = (cast item8._itemData);
            }
            @:bypassAccessor this.ammo = cast(itemData5.props.count, Int);
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            if (this.item == null) {
                itemData6 = null;
            } else {
                var item9: tool.InventItem = this.item;
                if (item9._itemData == null) {
                    var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var groupName: String;
                    var kind10: tool.InventItemKind = item9.kind;
                    switch (kind10) {
                        case Weapon(enumParam751):
                            groupName = enumParam751;
                        case Active(enumParam752):
                            groupName = enumParam752;
                        case Talisman(enumParam753):
                            groupName = enumParam753;
                        case BagItem(enumParam754):
                            groupName = enumParam754;
                        case __D_Passive:
                            groupName = null;
                        case Consumable(enumParam755):
                            groupName = enumParam755;
                        case PreciousLoot(enumParam756):
                            groupName = enumParam756;
                        case Meta(enumParam757):
                            groupName = enumParam757;
                        case Perk(enumParam758):
                            groupName = enumParam758;
                        case Skin(enumParam759):
                            groupName = enumParam759;
                        case Head(enumParam760):
                            groupName = enumParam760;
                        case Aspect(enumParam761):
                            groupName = enumParam761;
                        case BossRushStatueUnlock(enumParam762):
                            groupName = enumParam762;
                    }
                    item9._itemData = dataItem9.byId.get(groupName);
                }
                itemData6 = (cast item9._itemData);
            }
            cd4._setF(966787072, cast(itemData6.props.effectCharge, Float) * cd5.baseFps, false);
            var cd6: tool.Cooldown = this.cd;
            var cd7: tool.Cooldown = this.cd;
            var get5: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(966787072);
            frames = (get5 == null ? 0.0 : get5.frames);
            cd6._setF(-1876951040, frames / this.cd.baseFps * 0.7 * cd7.baseFps, false);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var d: Float = (this.cd.fastCheck.exists(413138944) ? -(Math.random() * 2.0) : 0.0);
        var spr: HSprite = this.spr;
        spr.y += d;
        var sawsLength: Int = this.saws.length;
        for (i in 0...sawsLength) {
            var saw: HSprite;
            saw = this.saws[i];
            var shootY: Float;
            shootY = this.get_shootY();
            var me: pr.Game;
            me = pr.Game.ME;
            var ftime: Float;
            ftime = me.ftime;
            var value: Float;
            value = Math.cos(me.ftime * 0.4 + i * 3);
            saw.y = shootY + 0.5 * value;
            if (!this.cd.fastCheck.exists(-1876951040) && this.ammo - 1 >= i) {
                var saw2: HSprite;
                saw2 = this.saws[i];
                saw2.x = (this.cx + this.xr) * 24.0 + this.dir * (-1.0 - 8 * i / (this.saws.length - 1));
                var saw3: HSprite;
                saw3 = this.saws[i];
                var scaleY: Float;
                scaleY = saw3.scaleY + (1.0 - this.saws[i].scaleY) * 0.3;
                saw3.scaleY = scaleY;
            } else {
                var saw4: HSprite;
                saw4 = this.saws[i];
                var x: Float;
                x = saw4.x + this.dir * super.get_tmod();
                saw4.x = x;
                var saw5: HSprite;
                saw5 = this.saws[i];
                var scaleY2: Float;
                scaleY2 = saw5.scaleY + (0.0 - this.saws[i].scaleY) * 0.5;
                saw5.scaleY = scaleY2;
            }
        }
        var bow2: HSprite = this.bow;
        var x2: Float = (this.cx + this.xr) * 24.0 + this.dir * 2;
        var y: Float = this.get_shootY() + d;
        bow2.x = x2;
        bow2.y = y;
        var bow3: HSprite = this.bow;
        bow3.rotation = 3.14;
        var bow4: HSprite = this.bow;
        bow4.scaleX += (-this.dir - this.bow.scaleX) * 0.6;
        var bow5: HSprite = this.bow;
        bow5.scaleY += ((1.0 - this.bow.scaleY) * 0.5);
    }

    public override function fixedUpdate(): Void {
        var itemData: Rows.ItemRow2;
        var item: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        var flag: Bool;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(-1879048192)) {
            var ammo: Int = this.ammo;
            if (this.item == null) {
                itemData = null;
            } else {
                item = this.item;
                if (item._itemData == null) {
                    dataItem = Data.item;
                    kind = item.kind;
                    switch (kind) {
                        case Weapon(enumParam66):
                            enumParam = enumParam66;
                        case Active(enumParam67):
                            enumParam = enumParam67;
                        case Talisman(enumParam68):
                            enumParam = enumParam68;
                        case BagItem(enumParam69):
                            enumParam = enumParam69;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam70):
                            enumParam = enumParam70;
                        case PreciousLoot(enumParam71):
                            enumParam = enumParam71;
                        case Meta(enumParam72):
                            enumParam = enumParam72;
                        case Perk(enumParam73):
                            enumParam = enumParam73;
                        case Skin(enumParam74):
                            enumParam = enumParam74;
                        case Head(enumParam75):
                            enumParam = enumParam75;
                        case Aspect(enumParam76):
                            enumParam = enumParam76;
                        case BossRushStatueUnlock(enumParam77):
                            enumParam = enumParam77;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item._itemData);
            }
            flag = ammo < cast(itemData.props.count, Int);
        } else {
            flag = false;
        }
        if (flag) {
            this.ammo++;
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1879048192, this.cd.baseFps, false);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.StandardTurret.__eclids;
    }
}
