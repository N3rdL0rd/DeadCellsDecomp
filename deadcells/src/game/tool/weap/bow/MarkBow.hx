// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MarkBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.startAnimRatio = 0.4;
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var ang: Float = super.getBowTargetAng(cast 11, null, null);
        var owner2: en.Hero = this.owner;
        var var56: Null<Float> = super.get_curSkillInf().props.speed;
        if (var56 == null) {
            var56 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner2, atk, ang, var56, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var bSpr: HSprite = b.spr;
                bSpr.set(null, "markArrow");
        var bSpr2: HSprite = b.spr;
        bSpr2.scaleX *= 0.5;
        bSpr2.scaleY *= 0.5;
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        b.removeAllLights(true);
        b.createLight(glowColor2, 1.2, 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        b.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String;
        var var19: Float;
        var typeof2: Type.ValueType;
        var var70: String;
        var var25: Array<Float>;
        if (a.isSuccess()) {
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                dataItem = Data.item;
                kind2 = arg0Item.kind;
                switch (kind2) {
                    case Weapon(enumParam88):
                        var13 = enumParam88;
                    case Active(enumParam89):
                        var13 = enumParam89;
                    case Talisman(enumParam90):
                        var13 = enumParam90;
                    case BagItem(enumParam91):
                        var13 = enumParam91;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam92):
                        var13 = enumParam92;
                    case PreciousLoot(enumParam93):
                        var13 = enumParam93;
                    case Meta(enumParam94):
                        var13 = enumParam94;
                    case Perk(enumParam95):
                        var13 = enumParam95;
                    case Skin(enumParam96):
                        var13 = enumParam96;
                    case Head(enumParam97):
                        var13 = enumParam97;
                    case Aspect(enumParam98):
                        var13 = enumParam98;
                    case BossRushStatueUnlock(enumParam99):
                        var13 = enumParam99;
                }
                arg0Item._itemData = dataItem.byId.get(var13);
            }
            var inf: Rows.ItemRow2 = arg0Item._itemData;
            var propsPower: Dynamic = inf.props.power;
            if (propsPower == null) {
                var19 = 0.0;
            } else {
                typeof2 = Type.typeof(propsPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        var19 = cast(propsPower, Float);
                    case TBool:
                        var19 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(bSpr):
                        if (bSpr != hl.types.ArrayBase) {
                            if (bSpr != String) {
                                var19 = 0.0;
                            } else {
                                if (propsPower == null) {
                                    var70 = null;
                                } else {
                                    var70 = Std.string(propsPower);
                                }
                                var19 = cast(Std.parseInt("0x" + var70.substr(1, 999)), Int);
                            }
                        } else {
                            var25 = propsPower;
                            if (var25.length == 1) {
                                var19 = var25[0];
                            } else {
                                var19 = (var25[0] + var25[1]) * 0.5;
                            }
                        }
                    default:
                        var19 = 0.0;
                }
            }
            var var18: Dynamic = var19;
            var dmg: Float = Const.scaleHeroValueToTier(var18, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
            e.setAffectS(106, cast(inf.props.duration, Float), dmg, null);
        }
    };
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), b.getTailColor(), 48.0, 0.8, null, null);
    }
}
