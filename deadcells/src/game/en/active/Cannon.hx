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
        var var35: Null<Int> = 0;
        var var37: Null<Float> = 0.35;
        var var39: Null<Float> = 0.5;
        if (var39 == null) {
            var39 = 0.0;
        }
        if (var37 == null) {
            var37 = 0.0;
        }
        if (var35 == null) {
            var35 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "CannonBody", var35);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var37, Float);
        pivot2.centerFactorY = cast(var39, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.rightCannon = hSprite;
        var var51: Null<Int> = 0;
        var var53: Null<Float> = 0.35;
        var var23: Null<Float> = 0.5;
        if (var23 == null) {
            var23 = 0.0;
        }
        if (var53 == null) {
            var53 = 0.0;
        }
        if (var51 == null) {
            var51 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "CannonBody", var51);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var53, Float);
        pivot3.centerFactorY = cast(var23, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        this.leftCannon = hSprite2;
        this._level.scroller.addChildAt(this.rightCannon, Const.DP_ROOM_MAIN_BACK);
        this._level.scroller.addChildAt(this.leftCannon, Const.DP_ROOM_MAIN_BACK);
        var rightCannon2: HSprite = this.rightCannon;
        var var75: Float = this.get_shootX() - 16.0;
        var var77: Float = this.get_shootY() - 2.0;
        rightCannon2.x = var75;
        rightCannon2.y = var77;
        var leftCannon2: HSprite = this.leftCannon;
        var var83: Float = this.get_shootX() + 16.0;
        var var86: Float = this.get_shootY() - 2.0;
        leftCannon2.x = var83;
        leftCannon2.y = var86;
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
        var rightCannon2: HSprite = this.rightCannon;
        if (rightCannon2 != null && rightCannon2.parent != null) {
            rightCannon2.parent.removeChild(rightCannon2);
        }
        var leftCannon2: HSprite = this.leftCannon;
        if (leftCannon2 != null && leftCannon2.parent != null) {
            leftCannon2.parent.removeChild(leftCannon2);
        }
    }

    public override function initStats(): Void {
        var var3: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var9: String;
        super.initStats();
        if (this.item == null) {
            var3 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam43):
                        var9 = enumParam43;
                    case Active(enumParam44):
                        var9 = enumParam44;
                    case Talisman(enumParam45):
                        var9 = enumParam45;
                    case BagItem(enumParam46):
                        var9 = enumParam46;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam47):
                        var9 = enumParam47;
                    case PreciousLoot(enumParam48):
                        var9 = enumParam48;
                    case Meta(enumParam49):
                        var9 = enumParam49;
                    case Perk(enumParam50):
                        var9 = enumParam50;
                    case Skin(enumParam51):
                        var9 = enumParam51;
                    case Head(enumParam52):
                        var9 = enumParam52;
                    case Aspect(enumParam53):
                        var9 = enumParam53;
                    case BossRushStatueUnlock(enumParam54):
                        var9 = enumParam54;
                }
                item3._itemData = dataItem.byId.get(var9);
            }
            var3 = (cast item3._itemData);
        }
        this.powerDistMul = cast(var3.props.range, Float);
        this.rangeCase = Std.int(cast 11);
        var var38: Int = this.rangeCase + 1;
        for (x in -this.rangeCase...var38) {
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
        var var144: Float;
        var var256: String;
        var var165: Float;
        var var195: Float;
        var var45: Rows.ItemRow2;
        var var290: Float;
        var var48: Rows.ItemRow2;
        var var339: Null<Float>;
        var var363: Float;
        if (this._level.game.hasCinematic()) {
            return;
        }
        super.shoot(e);
        var var7: Int = (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
        this.sdir = var7;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(413138944, 0.2 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(2120220672, 0.4 * this.cd.baseFps, false);
        var var18: Rows.ItemRow2;
        if (this.item == null) {
            var18 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var var23: String;
                var kind2: tool.InventItemKind = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam393):
                        var23 = enumParam393;
                    case Active(enumParam394):
                        var23 = enumParam394;
                    case Talisman(enumParam395):
                        var23 = enumParam395;
                    case BagItem(enumParam396):
                        var23 = enumParam396;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam397):
                        var23 = enumParam397;
                    case PreciousLoot(enumParam398):
                        var23 = enumParam398;
                    case Meta(enumParam399):
                        var23 = enumParam399;
                    case Perk(enumParam400):
                        var23 = enumParam400;
                    case Skin(enumParam401):
                        var23 = enumParam401;
                    case Head(enumParam402):
                        var23 = enumParam402;
                    case Aspect(enumParam403):
                        var23 = enumParam403;
                    case BossRushStatueUnlock(enumParam404):
                        var23 = enumParam404;
                }
                item3._itemData = dataItem.byId.get(var23);
            }
            var18 = (cast item3._itemData);
        }
        var propsDps: Dynamic = var18.props.dps;
        var var26: libs.Rand = null;
        var var142: Bool = false;
        if (propsDps == null) {
            var144 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsDps);
            switch (typeof2) {
                case TInt, TFloat:
                    var144 = cast(propsDps, Float);
                case TBool:
                    var144 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var var35: Array<Float> = propsDps;
                        if (var35.length == 1) {
                            if (var142 || Cdb.NO_RANDOM) {
                                var144 = var35[0];
                            } else {
                                var var159: Float = var35[0];
                                if (var26 == null) {
                                    var165 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var165 = 0.9 + var26.rand() * 0.20000000000000007;
                                }
                                var var182: Float = var159 * var165;
                                var195 = (Type.typeof(var35[0]) == Type.ValueType.TInt ? Std.int((var182 > 0.0 ? var182 + 0.5 : (var182 < 0.0 ? var182 - 0.5 : 0.0))) : var182);
                                var144 = var195;
                            }
                        } else {
                            if (var142) {
                                var144 = (var35[0] + var35[1]) * 0.5;
                            } else {
                                if (var26 == null) {
                                    var var213: Float = var35[0];
                                    var var219: Float = var35[1];
                                    var144 = var213 + Math.random() * (var219 - var213);
                                } else {
                                    var var229: Float = var35[0];
                                    var144 = var229 + var26.rand() * (var35[1] - var229);
                                }
                            }
                        }
                case TClass(String):
                    var144 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                default:
                    var144 = 0.0;
            }
        }
        if (this.item == null) {
            var45 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var var23: String;
                var kind3: tool.InventItemKind = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam405):
                        var23 = enumParam405;
                    case Active(enumParam406):
                        var23 = enumParam406;
                    case Talisman(enumParam407):
                        var23 = enumParam407;
                    case BagItem(enumParam408):
                        var23 = enumParam408;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam409):
                        var23 = enumParam409;
                    case PreciousLoot(enumParam410):
                        var23 = enumParam410;
                    case Meta(enumParam411):
                        var23 = enumParam411;
                    case Perk(enumParam412):
                        var23 = enumParam412;
                    case Skin(enumParam413):
                        var23 = enumParam413;
                    case Head(enumParam414):
                        var23 = enumParam414;
                    case Aspect(enumParam415):
                        var23 = enumParam415;
                    case BossRushStatueUnlock(enumParam416):
                        var23 = enumParam416;
                }
                item4._itemData = dataItem2.byId.get(var23);
            }
            var45 = (cast item4._itemData);
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, var144 * cast(var45.props.effectCD, Float));
        var ang: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX()));
        if (this.item == null) {
            var48 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var var23: String;
                var kind4: tool.InventItemKind = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam417):
                        var23 = enumParam417;
                    case Active(enumParam418):
                        var23 = enumParam418;
                    case Talisman(enumParam419):
                        var23 = enumParam419;
                    case BagItem(enumParam420):
                        var23 = enumParam420;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam421):
                        var23 = enumParam421;
                    case PreciousLoot(enumParam422):
                        var23 = enumParam422;
                    case Meta(enumParam423):
                        var23 = enumParam423;
                    case Perk(enumParam424):
                        var23 = enumParam424;
                    case Skin(enumParam425):
                        var23 = enumParam425;
                    case Head(enumParam426):
                        var23 = enumParam426;
                    case Aspect(enumParam427):
                        var23 = enumParam427;
                    case BossRushStatueUnlock(enumParam428):
                        var23 = enumParam428;
                }
                item5._itemData = dataItem3.byId.get(var23);
            }
            var48 = (cast item5._itemData);
        }
        var props2: Rows.ItemRowProps = var48.props;
        var339 = (this.item.hasAffix("DoubleSpeed") ? 1.44 : 0.72);
        if (var339 == null) {
            var339 = 1.0;
        }
        var b: en.bu.CannonBullet = new en.bu.CannonBullet(this, atk, ang, props2, var339);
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
        var spr2: HSprite = this.spr;
        spr2.y += d;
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
        var var43: Float = this.get_shootX() - 16.0;
        var var46: Float = this.get_shootY() - 2.0 + d;
        rightCannon2.x = var43;
        rightCannon2.y = var46;
        var rightCannon3: HSprite = this.rightCannon;
        var var64: Float = (this.cd.fastCheck.exists(413138944) ? Math.random() * 0.1 * (Std.random(2) * 2 - 1) : 0.0);
        rightCannon3.scaleX = 1.0 + var64;
        var rightCannon4: HSprite = this.rightCannon;
        var var83: Float = (this.cd.fastCheck.exists(413138944) ? Math.random() * 0.1 * (Std.random(2) * 2 - 1) : 0.0);
        rightCannon4.scaleY = 1.0 + var83;
        var leftCannon2: HSprite = this.leftCannon;
        var var90: Float = this.get_shootX() + 16.0;
        var var94: Float = this.get_shootY() - 2.0 + d;
        leftCannon2.x = var90;
        leftCannon2.y = var94;
        var leftCannon3: HSprite = this.leftCannon;
        var var112: Float = (this.cd.fastCheck.exists(413138944) ? Math.random() * 0.1 * (Std.random(2) * 2 - 1) : 0.0);
        leftCannon3.scaleX = -1.0 + var112;
        var leftCannon4: HSprite = this.leftCannon;
        var var131: Float = (this.cd.fastCheck.exists(413138944) ? Math.random() * 0.1 * (Std.random(2) * 2 - 1) : 0.0);
        leftCannon4.scaleY = 1.0 + var131;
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
