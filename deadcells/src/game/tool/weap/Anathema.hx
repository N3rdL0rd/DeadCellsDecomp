// This file has been completely decompiled.
package tool.weap;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;

class Anathema extends tool.Weapon {
    public function new(owner: en.Hero, i: tool.InventItem) {
        super(owner, i);
    }

    public override function get_shootY(): Float {
        return this.owner.getFootY() - cast(this.itemInf.props.height, Float);
    }

    public override function updateAmmoHud(): Void {
        super.updateAmmoHud();
        this.owner._level.fx.chargeStarFree(this.owner.getFootX(), this.owner.getCenterY(), 0.3, 9742526);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner.tryToPlayAtkSound();
        super.consumeAmmo();
        var bullet: en.AnathemaProjectile = new en.AnathemaProjectile(this.owner, this, cast(this.itemInf.props.ang, Float));
        bullet.init();
        return false;
    }

    public override function postUpdate(): Void {
        if (this.lastFx != null) {
            var lastFx2: HSprite = this.lastFx;
            lastFx2.x = this.owner.getFootX();
            var lastFx3: HSprite = this.lastFx;
            lastFx3.y = this.owner.getFootY();
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
        if (cinf.fxId != null) {
            var fx2: Fx = this.owner._level.fx;
            var topNormalSbParent: h2d.Object = this.owner._level.fx.topNormalSb.parent;
            var castSpeed: Float = super.get_curSkill().getCastSpeed();
            this.lastFx = fx2.playWeaponAnimFromObject(topNormalSbParent, cinf, castSpeed, this.owner.getFootX(), this.owner.getFootY(), null, null, null);
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (cinf.animId != null) {
            var play: AnimManager = this.owner.spr.get_anim().play(cinf.animId, null, null);
            play.chain("SacrificeB");
            var a: AnimManager = play.stopOnLastFrame();
            var cinfAnimSpd2: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float = cast(cinf.animSpd, Float);
                cinfAnimSpd2 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                cinfAnimSpd2 = 1.0;
            }
            var speed: Float = cinfAnimSpd2 * super.get_curSkill().getCastSpeed();
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = speed;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }
}
