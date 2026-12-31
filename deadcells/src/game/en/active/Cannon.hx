// This file has been completely decompiled.
package en.active;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;

class Cannon extends en.active.Turret {
    @:generated public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.Cannon {
        var e: en.active.Cannon = new en.active.Cannon(h, cx, cy, i);
        e.init();
        return e;
    }

    @:s public var rangeCase: Int;
    public var rightCannon: HSprite;
    public var leftCannon: HSprite;
    public var sdir: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.hei = 48.0;
        this.radius = 21.6;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(966787072, 0.3 * this.cd.baseFps, false);
    }

    @:generated public static var __eclids: Array<Int> = [49183, 41031, 30318, 38538];

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(Assets.gameElements, "CannonSocle", 0.5, cast 1, null, null, null, null);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.35;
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
        var hSprite: HSprite = new HSprite(Assets.gameElements, "CannonBody", n);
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
        this.rightCannon = hSprite;
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.35;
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
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "CannonBody", n2);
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
        this.leftCannon = hSprite2;
        this._level.scroller.addChildAt(this.rightCannon, Const.DP_ROOM_MAIN_BACK);
        this._level.scroller.addChildAt(this.leftCannon, Const.DP_ROOM_MAIN_BACK);
        var rightCannon: HSprite = this.rightCannon;
        var x: Float = this.get_shootX() - 16.0;
        var y: Float = this.get_shootY() - 2.0;
        rightCannon.x = x;
        rightCannon.y = y;
        var leftCannon: HSprite = this.leftCannon;
        var x2: Float = this.get_shootX() + 16.0;
        var y2: Float = this.get_shootY() - 2.0;
        leftCannon.x = x2;
        leftCannon.y = y2;
        this.rightCannon.set_visible(true);
        this.leftCannon.set_visible(false);
        this.sdir = 1;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.rightCannon != null) {
            this.rightCannon.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.leftCannon != null) {
            this.leftCannon.set_visible(false);
        }
    }

    public override function get_shootX(): Float {
        if (this.sdir > 0) {
            return (this.cx + this.xr) * 24.0 + 12.0;
        }
        return (this.cx + this.xr) * 24.0 - 12.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 22.0;
    }

    public override function dispose(): Void {
        super.dispose();
        var rightCannon: HSprite = this.rightCannon;
        if (rightCannon != null && rightCannon.parent != null) {
            rightCannon.parent.removeChild(rightCannon);
        }
        var leftCannon: HSprite = this.leftCannon;
        if (leftCannon != null && leftCannon.parent != null) {
            leftCannon.parent.removeChild(leftCannon);
        }
    }

    public override function initStats(): Void {
        var itemData: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        super.initStats();
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam43):
                        enumParam = enumParam43;
                    case Active(enumParam44):
                        enumParam = enumParam44;
                    case Talisman(enumParam45):
                        enumParam = enumParam45;
                    case BagItem(enumParam46):
                        enumParam = enumParam46;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam47):
                        enumParam = enumParam47;
                    case PreciousLoot(enumParam48):
                        enumParam = enumParam48;
                    case Meta(enumParam49):
                        enumParam = enumParam49;
                    case Perk(enumParam50):
                        enumParam = enumParam50;
                    case Skin(enumParam51):
                        enumParam = enumParam51;
                    case Head(enumParam52):
                        enumParam = enumParam52;
                    case Aspect(enumParam53):
                        enumParam = enumParam53;
                    case BossRushStatueUnlock(enumParam54):
                        enumParam = enumParam54;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
        }
        this.powerDistMul = cast(itemData.props.range, Float);
        this.rangeCase = Std.int(cast 11);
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
        t.filterBySight(null, (null : Null<Int>));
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
        var itemData2: Rows.ItemRow2;
        var value4: Null<Float>;
        var value5: Float;
        if (this._level.game.hasCinematic()) {
            return;
        }
        super.shoot(e);
        var dir: Int = (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
        this.sdir = dir;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(413138944, 0.2 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(2120220672, 0.4 * this.cd.baseFps, false);
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam: String;
                var kind2: tool.InventItemKind = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam393):
                        enumParam = enumParam393;
                    case Active(enumParam394):
                        enumParam = enumParam394;
                    case Talisman(enumParam395):
                        enumParam = enumParam395;
                    case BagItem(enumParam396):
                        enumParam = enumParam396;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam397):
                        enumParam = enumParam397;
                    case PreciousLoot(enumParam398):
                        enumParam = enumParam398;
                    case Meta(enumParam399):
                        enumParam = enumParam399;
                    case Perk(enumParam400):
                        enumParam = enumParam400;
                    case Skin(enumParam401):
                        enumParam = enumParam401;
                    case Head(enumParam402):
                        enumParam = enumParam402;
                    case Aspect(enumParam403):
                        enumParam = enumParam403;
                    case BossRushStatueUnlock(enumParam404):
                        enumParam = enumParam404;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData3 = (cast item3._itemData);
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
                                var value6: Float = propsDp * value;
                                value2 = (Type.typeof(propsDps3[0]) == Type.ValueType.TInt ? Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) : value6);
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
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam: String;
                var kind3: tool.InventItemKind = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam405):
                        enumParam = enumParam405;
                    case Active(enumParam406):
                        enumParam = enumParam406;
                    case Talisman(enumParam407):
                        enumParam = enumParam407;
                    case BagItem(enumParam408):
                        enumParam = enumParam408;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam409):
                        enumParam = enumParam409;
                    case PreciousLoot(enumParam410):
                        enumParam = enumParam410;
                    case Meta(enumParam411):
                        enumParam = enumParam411;
                    case Perk(enumParam412):
                        enumParam = enumParam412;
                    case Skin(enumParam413):
                        enumParam = enumParam413;
                    case Head(enumParam414):
                        enumParam = enumParam414;
                    case Aspect(enumParam415):
                        enumParam = enumParam415;
                    case BossRushStatueUnlock(enumParam416):
                        enumParam = enumParam416;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData = (cast item4._itemData);
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, propsDps2 * cast(itemData.props.effectCD, Float));
        var ang: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX()));
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam: String;
                var kind4: tool.InventItemKind = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam417):
                        enumParam = enumParam417;
                    case Active(enumParam418):
                        enumParam = enumParam418;
                    case Talisman(enumParam419):
                        enumParam = enumParam419;
                    case BagItem(enumParam420):
                        enumParam = enumParam420;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam421):
                        enumParam = enumParam421;
                    case PreciousLoot(enumParam422):
                        enumParam = enumParam422;
                    case Meta(enumParam423):
                        enumParam = enumParam423;
                    case Perk(enumParam424):
                        enumParam = enumParam424;
                    case Skin(enumParam425):
                        enumParam = enumParam425;
                    case Head(enumParam426):
                        enumParam = enumParam426;
                    case Aspect(enumParam427):
                        enumParam = enumParam427;
                    case BossRushStatueUnlock(enumParam428):
                        enumParam = enumParam428;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData2 = (cast item5._itemData);
        }
        var props: Rows.ItemRowProps = itemData2.props;
        value4 = (this.item.hasAffix("DoubleSpeed") ? 1.44 : 0.72);
        if (value4 == null) {
            value4 = 1.0;
        }
        var b: en.bu.CannonBullet = new en.bu.CannonBullet(this, atk, ang, props, value4);
        b.init();
        b.enableHeroFalling(null);
        b.addAllAffixesFrom(this.item);
        b.maxDist = this.rangeCase * 1.3 * 24.0;
        b.tail = en.BulletTail.Line(11567312, 0.5, null);
        this._level.fx.playAnimOld("shot", this.get_shootX(), this.get_shootY(), this.sdir, null, null, null);
        this._level.fx.shoot(this.get_shootX(), this.get_shootY(), (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX())), b.getTailColor());
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_cannon_shot.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var d: Float = (this.cd.fastCheck.exists(413138944) ? -(Math.random() * 2.0) : 0.0);
        var spr: HSprite = this.spr;
        spr.y += d;
        if (this.sdir > 0 && !this.rightCannon.visible) {
            this.rightCannon.set_visible(true);
            this.leftCannon.set_visible(false);
        } else {
            if (this.sdir < 0 && !this.leftCannon.visible) {
                this.rightCannon.set_visible(false);
                this.leftCannon.set_visible(true);
            }
        }
        var rightCannon2: HSprite = this.rightCannon;
        var x: Float = this.get_shootX() - 16.0;
        var y: Float = this.get_shootY() - 2.0 + d;
        rightCannon2.x = x;
        rightCannon2.y = y;
        var rightCannon3: HSprite = this.rightCannon;
        var value: Float = (this.cd.fastCheck.exists(413138944) ? Math.random() * 0.1 * (Std.random(2) * 2 - 1) : 0.0);
        rightCannon3.scaleX = 1.0 + value;
        var rightCannon4: HSprite = this.rightCannon;
        var value2: Float = (this.cd.fastCheck.exists(413138944) ? Math.random() * 0.1 * (Std.random(2) * 2 - 1) : 0.0);
        rightCannon4.scaleY = 1.0 + value2;
        var leftCannon2: HSprite = this.leftCannon;
        var x2: Float = this.get_shootX() + 16.0;
        var y2: Float = this.get_shootY() - 2.0 + d;
        leftCannon2.x = x2;
        leftCannon2.y = y2;
        var leftCannon3: HSprite = this.leftCannon;
        var value3: Float = (this.cd.fastCheck.exists(413138944) ? Math.random() * 0.1 * (Std.random(2) * 2 - 1) : 0.0);
        leftCannon3.scaleX = -1.0 + value3;
        var leftCannon4: HSprite = this.leftCannon;
        var value4: Float = (this.cd.fastCheck.exists(413138944) ? Math.random() * 0.1 * (Std.random(2) * 2 - 1) : 0.0);
        leftCannon4.scaleY = 1.0 + value4;
        if (!this.cd.fastCheck.exists(2120220672)) {
            if (this.affects[37].length <= 0) {
                this._level.fx.cannonSpark((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.sdir);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.affects[37].length <= 0) {
            this.parent.setAffectS(51, 0.1);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.Cannon.__eclids;
    }
}
