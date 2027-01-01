// This file has been completely decompiled.
package tool.weap;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;

class Anathema extends tool.Weapon {
    public function new(owner: en.Hero, i: tool.InventItem) {
        super(owner, i);
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - cast(this.itemInf.props.height, Float);
    }

    public override function updateAmmoHud(): Void {
        super.updateAmmoHud();
        var owner2: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
        this.owner._level.fx.chargeStarFree((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, 0.3, 9742526);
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
            var owner2: en.Hero = this.owner;
            lastFx2.x = (owner2.cx + owner2.xr) * 24.0;
            var lastFx3: HSprite = this.lastFx;
            var owner3: en.Hero = this.owner;
            lastFx3.y = (owner3.cy + owner3.yr) * 24.0;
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
            var owner3: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            this.lastFx = fx2.playWeaponAnimFromObject(topNormalSbParent, cinf, castSpeed, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0, null, null, null);
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (cinf.animId != null) {
            var play: AnimManager = this.owner.spr.get_anim().play(cinf.animId, null, null);
            play.play("SacrificeB", 1, true);
            var a: AnimManager = play.stopOnLastFrame();
            var cinfAnimSpd2: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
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
