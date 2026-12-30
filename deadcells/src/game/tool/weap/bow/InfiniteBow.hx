// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class InfiniteBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        super.consumeAmmo();
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.get_curSkillInf().canCrit);
        var ang: Float = super.getBowTargetAng(cast 11, null, null);
        var var58: Null<Float> = 1.2;
        if (var58 == null) {
            var58 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, ang, var58, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), (atk.hasTag(2) ? 1.5 : 0.7), null);
        b.spr.set(null, atk.hasTag(2) ? "markArrow" : "smallArrow");
        var bSpr2: HSprite = b.spr;
        var var137: Float = (atk.hasTag(2) ? 0.8 : 0.5);
        bSpr2.scaleX *= var137;
        bSpr2.scaleY *= var137;
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        b.removeAllLights(true);
        b.createLight(glowColor2, 1.2, 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), b.getTailColor(), 48.0, 0.8, null, null);
        b.onBulletHit = function(e: Entity, atk: tool.atk.AttackData) {
        if (atk.isSuccess() && this.item.hasAffix("MobiusString")) {
            var t: Null<Float> = (cast Data.affix.byId.get("MobiusString") : Rows.AffixRow).props.duration;
            this.owner.setAffectS(135, cast(t, Float), cast 0, null);
            this.owner.resetAllAffectToTime(135, cast(t, Float));
        }
    };
    }

    public override function set_cycle(v: Int): Int {
        if (v == 0) {
            super.stopCritFeedback();
        }
        this._cycle = v;
        return v;
    }

    public override function incrementCycle(): Void {
        super.incrementCycle();
        if (super.isLastCycle()) {
            super.setCritFeedback(cast 99999);
        }
    }
}
