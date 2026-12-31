// This file has been completely decompiled.
package tool.weap.sh;

class StunShield extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.holdAnimId = "block";
        this.parryAnimId = "blockEnd";
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (sourceAtk != null && fullParry && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29))) {
            var t: Null<Float> = super.get_curSkillInf().props.duration2;
            if (this.item.hasAffix("LongStun")) {
                var value: Float;
                value = cast(t, Float) * (1.0 + cast((cast Data.affix.byId.get("LongStun") : Rows.AffixRow).props.prct, Float));
                t = value;
            }
            sourceAtk.source.setAffectS(8, cast(t, Float));
        }
    }

    public override function counterBullet(sourceAtk: tool.atk.AttackData, cBullet: en.Bullet, fullParry: Bool): en.Bullet {
        var counterBullet: en.Bullet = super.counterBullet(sourceAtk, cBullet, fullParry);
        if (counterBullet != null) {
            counterBullet.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
        var t: Null<Float> = this.get_curSkillInf().props.duration2;
        if (this.item.hasAffix("LongStun")) {
            var value: Float = cast(t, Float) * (1.0 + cast((cast Data.affix.byId.get("LongStun") : Rows.AffixRow).props.prct, Float));
            t = value;
        }
        e.setAffectS(8, cast(t, Float));
    };
        }
        return counterBullet;
    }
}
