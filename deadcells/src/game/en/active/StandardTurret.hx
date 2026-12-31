// This file has been completely decompiled.
package en.active;

import libs.heaps.slib.SpriteLib;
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
        super(h, cx, cy, i);
        this.hei = 28.799999999999997;
        this.radius = 15.600000000000001;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        @:bypassAccessor this.ammo = cast(itemData.props.count, Int);
    }

    @:generated public static var __eclids: Array<Int> = [6999, 41031, 30318, 38538];

    public override function initGfx(): Void {
        var itemData: Rows.ItemRow2;
        super.initGfx();
        this.saws = ([] : Array<HSprite>);
        for (i in 0...({
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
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
        var value: Float;
        var value2: Float;
        var itemData4: Rows.ItemRow2;
        var dir: Int;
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
        if (this.item == null) {
            itemData7 = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData7 = (cast item3.getItemData());
        }
        var propsEffectCD: Null<Float> = itemData7.props.effectCD;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData = (cast item4.getItemData());
        }
        var value4: Float = cast(propsEffectCD, Float) * ((cast(itemData.props.count, Int) : Int) - 1);
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData2 = (cast item5.getItemData());
        }
        var totalDuration: Float = value4 + cast(itemData2.props.effectCharge, Float);
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData3 = (cast item6.getItemData());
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
                itemData4 = (cast item7.getItemData());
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
            var propsDuration: Null<Float> = arg0Item.getItemData().props.duration;
            var arg0Item2: tool.InventItem = this.item;
            arg0Item2.getItemData();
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
                itemData5 = (cast item8.getItemData());
            }
            @:bypassAccessor this.ammo = cast(itemData5.props.count, Int);
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            if (this.item == null) {
                itemData6 = null;
            } else {
                var item9: tool.InventItem = this.item;
                itemData6 = (cast item9.getItemData());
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
        var flag: Bool;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(-1879048192)) {
            var ammo: Int = this.ammo;
            if (this.item == null) {
                itemData = null;
            } else {
                item = this.item;
                itemData = (cast item.getItemData());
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
