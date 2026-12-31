// This file has been completely decompiled.
package tool.weap.sh;

class WarriorShield extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.holdAnimId = "blockWarriorShield";
        this.parryAnimId = "blockEndWarriorShield";
    }

    public override function onShieldCounterSuccessful(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldCounterSuccessful(sourceAtk, fullParry);
        if (this.owner.cd.has("warriorShieldRecentMelee")) {
            this.owner._level.fx.warriorShieldHit(this.owner, 16749056);
        }
        this.owner.setAffectS(112, cast(this.itemInf.props.duration, Float), this.itemInf.props.prct2, null);
    }
}
