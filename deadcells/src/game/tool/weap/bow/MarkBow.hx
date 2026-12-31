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
        var owner: en.Hero = this.owner;
        var speed: Null<Float> = super.get_curSkillInf().props.speed;
        if (speed == null) {
            speed = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner, atk, ang, speed, "smallArrow");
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
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        b.removeAllLights(true);
        b.createLight(glowColor, 1.2, 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        b.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        var propsPower2: Float;
        var typeof: Type.ValueType;
        var propsPower3: String;
        var propsPower4: Array<Float>;
        if (a.isSuccess()) {
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                dataItem = Data.item;
                kind = arg0Item.kind;
                switch (kind) {
                    case Weapon(enumParam88):
                        enumParam = enumParam88;
                    case Active(enumParam89):
                        enumParam = enumParam89;
                    case Talisman(enumParam90):
                        enumParam = enumParam90;
                    case BagItem(enumParam91):
                        enumParam = enumParam91;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam92):
                        enumParam = enumParam92;
                    case PreciousLoot(enumParam93):
                        enumParam = enumParam93;
                    case Meta(enumParam94):
                        enumParam = enumParam94;
                    case Perk(enumParam95):
                        enumParam = enumParam95;
                    case Skin(enumParam96):
                        enumParam = enumParam96;
                    case Head(enumParam97):
                        enumParam = enumParam97;
                    case Aspect(enumParam98):
                        enumParam = enumParam98;
                    case BossRushStatueUnlock(enumParam99):
                        enumParam = enumParam99;
                }
                arg0Item._itemData = dataItem.byId.get(enumParam);
            }
            var inf: Rows.ItemRow2 = arg0Item._itemData;
            var propsPower: Dynamic = inf.props.power;
            if (propsPower == null) {
                propsPower2 = 0.0;
            } else {
                typeof = Type.typeof(propsPower);
                switch (typeof) {
                    case TInt, TFloat:
                        propsPower2 = cast(propsPower, Float);
                    case TBool:
                        propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(bSpr):
                        if (bSpr != hl.types.ArrayBase) {
                            if (bSpr != String) {
                                propsPower2 = 0.0;
                            } else {
                                if (propsPower == null) {
                                    propsPower3 = null;
                                } else {
                                    propsPower3 = Std.string(propsPower);
                                }
                                propsPower2 = cast(Std.parseInt("0x" + propsPower3.substr(1, 999)), Int);
                            }
                        } else {
                            propsPower4 = propsPower;
                            if (propsPower4.length == 1) {
                                propsPower2 = propsPower4[0];
                            } else {
                                propsPower2 = (propsPower4[0] + propsPower4[1]) * 0.5;
                            }
                        }
                    default:
                        propsPower2 = 0.0;
                }
            }
            var propsPower5: Dynamic = propsPower2;
            var dmg: Float = Const.scaleHeroValueToTier(propsPower5, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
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
