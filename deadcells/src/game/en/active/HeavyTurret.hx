// This file has been completely decompiled.
package en.active;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;

class HeavyTurret extends en.active.Turret {
    @:generated public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.HeavyTurret {
        var e: en.active.HeavyTurret = new en.active.HeavyTurret(h, cx, cy, i);
        e.init();
        return e;
    }

    @:s public var rangeCase: Int;
    public var bow0: HSprite;
    public var bow1: HSprite;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.hei = 48.0;
        this.radius = 21.6;
        this.set_leftBow(false);
        this.set_rightBow(false);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(966787072, 0.3 * this.cd.baseFps, false);
    }

    @:generated public static var __eclids: Array<Int> = [45164, 41031, 30318, 38538];

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(Assets.gameElements, "horizontalTurret", 0.5, 0.5, null, null, null, null);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "turretBow", n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.bow0 = hSprite;
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "turretBow", n2);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        this.bow1 = hSprite2;
        this._level.scroller.addChildAt(this.bow0, Const.DP_ROOM_MAIN);
        this._level.scroller.addChildAt(this.bow1, Const.DP_ROOM_MAIN);
        var bow02: HSprite = this.bow0;
        var bow12: HSprite = this.bow1;
        bow12.posChanged = true;
        bow02.posChanged = true;
        @:bypassAccessor bow02.scaleY = @:bypassAccessor bow12.scaleY = 0.0;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.bow0 != null) {
            this.bow0.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.bow1 != null) {
            this.bow1.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 27.0;
    }

    public override function dispose(): Void {
        super.dispose();
        var bow02: HSprite = this.bow0;
        if (bow02 != null && bow02.parent != null) {
            bow02.parent.removeChild(bow02);
        }
        var bow12: HSprite = this.bow1;
        if (bow12 != null && bow12.parent != null) {
            bow12.parent.removeChild(bow12);
        }
    }

    public override function initStats(): Void {
        super.initStats();
        this.rangeCase = Std.int(cast 11);
        var n: Int = this.rangeCase + 1;
        for (x in -this.rangeCase...n) {
            super.addActiveCell(x, -1);
            super.addActiveCell(x, 0);
            super.addActiveCell(x, 1);
        }
    }

    public function get_leftBow(): Bool {
        return this.cd.fastCheck.exists(-1958739968);
    }

    public function set_leftBow(v: Bool): Bool {
        if (v) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1958739968, 2.0 * this.cd.baseFps, false);
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(-1958739968);
        }
        if (this.get_leftBow() && this.get_rightBow()) {
            this.set_rightBow(false);
        }
        return this.get_leftBow();
    }

    public function get_rightBow(): Bool {
        return this.cd.fastCheck.exists(-1960837120);
    }

    public function set_rightBow(v: Bool): Bool {
        if (v) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1960837120, 2.0 * this.cd.baseFps, false);
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(-1960837120);
        }
        if (this.get_leftBow() && this.get_rightBow()) {
            this.set_leftBow(false);
        }
        return this.get_rightBow();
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
        var propsDps2: Float;
        var str: String;
        var value: Float;
        var value2: Float;
        var itemData: Rows.ItemRow2;
        var value3: Float;
        var pivot: SpritePivot;
        var libGroup: LibGroup;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        var value4: Float;
        super.shoot(e);
        var sdir: Int = (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
        if (sdir == -1) {
            this.set_leftBow(true);
            var bow02: HSprite = this.bow0;
            bow02.scaleX = 0.5;
            var bow03: HSprite = this.bow0;
            bow03.scaleY += 0.5;
        }
        if (sdir == 1) {
            this.set_rightBow(true);
            var bow12: HSprite = this.bow1;
            bow12.scaleX = 0.5;
            var bow13: HSprite = this.bow1;
            bow13.scaleY += 0.5;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(413138944, 0.2 * this.cd.baseFps, false);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam: String;
                var kind3: tool.InventItemKind = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam450):
                        enumParam = enumParam450;
                    case Active(enumParam451):
                        enumParam = enumParam451;
                    case Talisman(enumParam452):
                        enumParam = enumParam452;
                    case BagItem(enumParam453):
                        enumParam = enumParam453;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam454):
                        enumParam = enumParam454;
                    case PreciousLoot(enumParam455):
                        enumParam = enumParam455;
                    case Meta(enumParam456):
                        enumParam = enumParam456;
                    case Perk(enumParam457):
                        enumParam = enumParam457;
                    case Skin(enumParam458):
                        enumParam = enumParam458;
                    case Head(enumParam459):
                        enumParam = enumParam459;
                    case Aspect(enumParam460):
                        enumParam = enumParam460;
                    case BossRushStatueUnlock(enumParam461):
                        enumParam = enumParam461;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        var propsDps: Dynamic = itemData2.props.dps;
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
        if (this.item == null) {
            itemData = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam: String;
                var kind4: tool.InventItemKind = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam462):
                        enumParam = enumParam462;
                    case Active(enumParam463):
                        enumParam = enumParam463;
                    case Talisman(enumParam464):
                        enumParam = enumParam464;
                    case BagItem(enumParam465):
                        enumParam = enumParam465;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam466):
                        enumParam = enumParam466;
                    case PreciousLoot(enumParam467):
                        enumParam = enumParam467;
                    case Meta(enumParam468):
                        enumParam = enumParam468;
                    case Perk(enumParam469):
                        enumParam = enumParam469;
                    case Skin(enumParam470):
                        enumParam = enumParam470;
                    case Head(enumParam471):
                        enumParam = enumParam471;
                    case Aspect(enumParam472):
                        enumParam = enumParam472;
                    case BossRushStatueUnlock(enumParam473):
                        enumParam = enumParam473;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData = (cast item5._itemData);
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, propsDps2 * cast(itemData.props.effectCD, Float));
        var b: en.Bullet = new en.Bullet(this, atk, (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX())), { var speed: Null<Float> = 0.72; if (speed == null) speed = 1.0; speed; }, "smallArrow");
        b.init();
        b.addAllAffixesFrom(this.item);
        var bSpr: HSprite = b.spr;
                bSpr.set(null, "bumperArrow");
        var bSpr2: HSprite = b.spr;
        bSpr2.scaleX *= 1.5;
        bSpr2.scaleY *= 1.5;
        b.maxDist = this.rangeCase * 1.3 * 24.0;
        b.tail = en.BulletTail.Line(11952445, 0.5, null);
        b.onBulletHit = (this_, e) -> {
        var itemData3: Rows.ItemRow2;
        if (this.destroyed) {
            return;
        }
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam2: String;
                var kind2: tool.InventItemKind = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam59):
                        enumParam2 = enumParam59;
                    case Active(enumParam60):
                        enumParam2 = enumParam60;
                    case Talisman(enumParam61):
                        enumParam2 = enumParam61;
                    case BagItem(enumParam62):
                        enumParam2 = enumParam62;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam63):
                        enumParam2 = enumParam63;
                    case PreciousLoot(enumParam64):
                        enumParam2 = enumParam64;
                    case Meta(enumParam65):
                        enumParam2 = enumParam65;
                    case Perk(enumParam66):
                        enumParam2 = enumParam66;
                    case Skin(enumParam67):
                        enumParam2 = enumParam67;
                    case Head(enumParam68):
                        enumParam2 = enumParam68;
                    case Aspect(enumParam69):
                        enumParam2 = enumParam69;
                    case BossRushStatueUnlock(enumParam70):
                        enumParam2 = enumParam70;
                }
                item3._itemData = dataItem.byId.get(enumParam2);
            }
            itemData3 = (cast item3._itemData);
        }
        this_.setAffectS(8, cast(itemData3.props.duration, Float) * this_.getDiminishingFactor(13, 1, 3, null));
        this_.bump(b.dir * 0.3 * this_.getDiminishingFactor(63, 10, 30, null), 0.0, null);
        return;
    };
        this._level.fx.playAnimOld("shot", this.get_shootX(), this.get_shootY(), sdir, null, null, null);
        this._level.fx.shoot(this.get_shootX(), this.get_shootY(), (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX())), b.getTailColor());
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_turret_heavy.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), 0.5, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var d: Float = (this.cd.fastCheck.exists(413138944) ? -(Math.random() * 2.0) : 0.0);
        var spr: HSprite = this.spr;
        spr.y += d;
        var bow02: HSprite = this.bow0;
        var x: Float = this.get_shootX() - 10.0;
        var y: Float = this.get_shootY() + d;
        bow02.x = x;
        bow02.y = y;
        var bow03: HSprite = this.bow0;
        bow03.rotation = 3.14;
        var bow04: HSprite = this.bow0;
        bow04.scaleX += ((1.0 - this.bow0.scaleX) * 0.6);
        var bow05: HSprite = this.bow0;
        var scaleY2: Float = bow05.scaleY;
        var value: Float = (this.get_leftBow() ? (1.0 - this.bow0.scaleY) * 0.5 : (0.0 - this.bow0.scaleY) * 0.35);
        bow05.scaleY = scaleY2 + value;
        var bow12: HSprite = this.bow1;
        var x2: Float = this.get_shootX() + 10.0;
        var y2: Float = this.get_shootY() + d;
        bow12.x = x2;
        bow12.y = y2;
        var bow13: HSprite = this.bow1;
        bow13.scaleX += ((1.0 - this.bow1.scaleX) * 0.5);
        var bow14: HSprite = this.bow1;
        var scaleY3: Float = bow14.scaleY;
        var n: Int = (this.get_rightBow() ? 1 : 0);
        bow14.scaleY = scaleY3 + (n - this.bow1.scaleY) * 0.5;
        var bow15: HSprite = this.bow1;
        var scaleY4: Float = bow15.scaleY;
        var value2: Float = (this.get_rightBow() ? (1.0 - this.bow1.scaleY) * 0.5 : (0.0 - this.bow1.scaleY) * 0.35);
        bow15.scaleY = scaleY4 + value2;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.affects[37].length <= 0) {
            this.parent.setAffectS(51, 0.1);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.HeavyTurret.__eclids;
    }
}
