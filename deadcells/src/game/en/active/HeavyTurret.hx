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
        var var34: Null<Int> = 0;
        var var36: Null<Float> = 0.5;
        var var38: Null<Float> = 0.5;
        if (var38 == null) {
            var38 = 0.0;
        }
        if (var36 == null) {
            var36 = 0.0;
        }
        if (var34 == null) {
            var34 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "turretBow", var34);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var36, Float);
        pivot2.centerFactorY = cast(var38, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.bow0 = hSprite;
        var var50: Null<Int> = 0;
        var var52: Null<Float> = 0.5;
        var var23: Null<Float> = 0.5;
        if (var23 == null) {
            var23 = 0.0;
        }
        if (var52 == null) {
            var52 = 0.0;
        }
        if (var50 == null) {
            var50 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "turretBow", var50);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var52, Float);
        pivot3.centerFactorY = cast(var23, Float);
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
        var var10: Int = this.rangeCase + 1;
        for (x in -this.rangeCase...var10) {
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
        var var151: Float;
        var var264: String;
        var var173: Float;
        var var203: Float;
        var var46: Rows.ItemRow2;
        var var298: Float;
        var pivot2: SpritePivot;
        var var57: LibGroup;
        var var354: LibGroup;
        var var60: FrameData;
        var var418: Float;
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
        var var19: Rows.ItemRow2;
        if (this.item == null) {
            var19 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var var24: String;
                var kind3: tool.InventItemKind = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam450):
                        var24 = enumParam450;
                    case Active(enumParam451):
                        var24 = enumParam451;
                    case Talisman(enumParam452):
                        var24 = enumParam452;
                    case BagItem(enumParam453):
                        var24 = enumParam453;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam454):
                        var24 = enumParam454;
                    case PreciousLoot(enumParam455):
                        var24 = enumParam455;
                    case Meta(enumParam456):
                        var24 = enumParam456;
                    case Perk(enumParam457):
                        var24 = enumParam457;
                    case Skin(enumParam458):
                        var24 = enumParam458;
                    case Head(enumParam459):
                        var24 = enumParam459;
                    case Aspect(enumParam460):
                        var24 = enumParam460;
                    case BossRushStatueUnlock(enumParam461):
                        var24 = enumParam461;
                }
                item4._itemData = dataItem2.byId.get(var24);
            }
            var19 = (cast item4._itemData);
        }
        var propsDps: Dynamic = var19.props.dps;
        var var28: libs.Rand = null;
        var var149: Bool = false;
        if (propsDps == null) {
            var151 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsDps);
            switch (typeof2) {
                case TInt, TFloat:
                    var151 = cast(propsDps, Float);
                case TBool:
                    var151 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var var37: Array<Float> = propsDps;
                        if (var37.length == 1) {
                            if (var149 || Cdb.NO_RANDOM) {
                                var151 = var37[0];
                            } else {
                                var var167: Float = var37[0];
                                if (var28 == null) {
                                    var173 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var173 = 0.9 + var28.rand() * 0.20000000000000007;
                                }
                                var var190: Float = var167 * var173;
                                var203 = (Type.typeof(var37[0]) == Type.ValueType.TInt ? Std.int((var190 > 0.0 ? var190 + 0.5 : (var190 < 0.0 ? var190 - 0.5 : 0.0))) : var190);
                                var151 = var203;
                            }
                        } else {
                            if (var149) {
                                var151 = (var37[0] + var37[1]) * 0.5;
                            } else {
                                if (var28 == null) {
                                    var var221: Float = var37[0];
                                    var var227: Float = var37[1];
                                    var151 = var221 + Math.random() * (var227 - var221);
                                } else {
                                    var var237: Float = var37[0];
                                    var151 = var237 + var28.rand() * (var37[1] - var237);
                                }
                            }
                        }
                case TClass(String):
                    var151 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                default:
                    var151 = 0.0;
            }
        }
        if (this.item == null) {
            var46 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var var24: String;
                var kind4: tool.InventItemKind = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam462):
                        var24 = enumParam462;
                    case Active(enumParam463):
                        var24 = enumParam463;
                    case Talisman(enumParam464):
                        var24 = enumParam464;
                    case BagItem(enumParam465):
                        var24 = enumParam465;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam466):
                        var24 = enumParam466;
                    case PreciousLoot(enumParam467):
                        var24 = enumParam467;
                    case Meta(enumParam468):
                        var24 = enumParam468;
                    case Perk(enumParam469):
                        var24 = enumParam469;
                    case Skin(enumParam470):
                        var24 = enumParam470;
                    case Head(enumParam471):
                        var24 = enumParam471;
                    case Aspect(enumParam472):
                        var24 = enumParam472;
                    case BossRushStatueUnlock(enumParam473):
                        var24 = enumParam473;
                }
                item5._itemData = dataItem3.byId.get(var24);
            }
            var46 = (cast item5._itemData);
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, var151 * cast(var46.props.effectCD, Float));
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
        var var8: Rows.ItemRow2;
        if (this.destroyed) {
            return;
        }
        if (this.item == null) {
            var8 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var var14: String;
                var kind2: tool.InventItemKind = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam59):
                        var14 = enumParam59;
                    case Active(enumParam60):
                        var14 = enumParam60;
                    case Talisman(enumParam61):
                        var14 = enumParam61;
                    case BagItem(enumParam62):
                        var14 = enumParam62;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam63):
                        var14 = enumParam63;
                    case PreciousLoot(enumParam64):
                        var14 = enumParam64;
                    case Meta(enumParam65):
                        var14 = enumParam65;
                    case Perk(enumParam66):
                        var14 = enumParam66;
                    case Skin(enumParam67):
                        var14 = enumParam67;
                    case Head(enumParam68):
                        var14 = enumParam68;
                    case Aspect(enumParam69):
                        var14 = enumParam69;
                    case BossRushStatueUnlock(enumParam70):
                        var14 = enumParam70;
                }
                item3._itemData = dataItem.byId.get(var14);
            }
            var8 = (cast item3._itemData);
        }
        this_.setAffectS(8, cast(var8.props.duration, Float) * this_.getDiminishingFactor(13, 1, 3, null));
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
        var spr2: HSprite = this.spr;
        spr2.y += d;
        var bow02: HSprite = this.bow0;
        var var20: Float = this.get_shootX() - 10.0;
        var var22: Float = this.get_shootY() + d;
        bow02.x = var20;
        bow02.y = var22;
        var bow03: HSprite = this.bow0;
        bow03.rotation = 3.14;
        var bow04: HSprite = this.bow0;
        bow04.scaleX += ((1.0 - this.bow0.scaleX) * 0.6);
        var bow05: HSprite = this.bow0;
        var scaleY2: Float = bow05.scaleY;
        var var43: Float = (this.get_leftBow() ? (1.0 - this.bow0.scaleY) * 0.5 : (0.0 - this.bow0.scaleY) * 0.35);
        bow05.scaleY = scaleY2 + var43;
        var bow12: HSprite = this.bow1;
        var var54: Float = this.get_shootX() + 10.0;
        var var56: Float = this.get_shootY() + d;
        bow12.x = var54;
        bow12.y = var56;
        var bow13: HSprite = this.bow1;
        bow13.scaleX += ((1.0 - this.bow1.scaleX) * 0.5);
        var bow14: HSprite = this.bow1;
        var scaleY3: Float = bow14.scaleY;
        var var72: Int = (this.get_rightBow() ? 1 : 0);
        bow14.scaleY = scaleY3 + (var72 - this.bow1.scaleY) * 0.5;
        var bow15: HSprite = this.bow1;
        var scaleY4: Float = bow15.scaleY;
        var var88: Float = (this.get_rightBow() ? (1.0 - this.bow1.scaleY) * 0.5 : (0.0 - this.bow1.scaleY) * 0.35);
        bow15.scaleY = scaleY4 + var88;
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
