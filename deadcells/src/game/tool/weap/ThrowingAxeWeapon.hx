// This file has been completely decompiled.
package tool.weap;

class ThrowingAxeWeapon extends tool.Cooldown.Weapon {
    public function new(owner: en.Hero, i: tool.InventItem) {
        super(owner, i);
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - cast(this.itemInf.props.height, Float);
    }

    public override function initSkill(idx: Int, chainInf: Rows.StrikeRow, s: tool.Weapon.WeaponSkill): Void {
        var hitDone = false;
        s.dynOnChargeStart = function(): Void { hitDone = false; };
        s.dynOnCharging = function(__lam0: Float): Void {
            if (!hitDone) {
                if (cast(chainInf.props.threshold, Float) < __lam0) {
                    var owner2: en.Hero;
                    owner2 = this.owner;
                    var e: tool.Team.TeamIterator;
                    if (owner2._team == null) {
                        e = null;
                    } else {
                        var var21: tool.Team;
                        var21 = owner2._team;
                        e = var21.opponentsIterator.reset(var21);
                    }
                    while (e.hasNext()) {
                        var e1: Entity;
                        e1 = e.next();
                        if (this.canHit(e1, null)) {
                            this.hitFromWeapon(e1);
                        }
                    }
                    hitDone = true;
                }
            }
        };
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
        var axe: en.ThrowingAxeEntity = new en.ThrowingAxeEntity(this.owner, this, cast(this.itemInf.props.ang, Float));
        axe.init();
        if (this.item.hasAffix("DoubleBullets")) {
            (new en.ThrowingAxeEntity(this.owner, this, cast(this.itemInf.props.ang, Float) + 0.2)).init();
        }
        return false;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
    }

}
