// This file has been completely decompiled.
package tool;

import tool.skill.OldSkill;

class WeaponSkill extends OldSkill {
    public var weapon: tool.Cooldown.Weapon;

    public function new(weapon: tool.Cooldown.Weapon, id: String, ownerHero: en.Hero, cb: ((Float) -> Void)) {
        super(id, ownerHero, cb);
        this.weapon = weapon;
    }

    public override function getCastSpeed(): Float {
        return super.getCastSpeed() * cast(this.weapon.get_attackSpeed(), Float);
    }
}
