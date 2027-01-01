// This file has been completely decompiled.
package tool.weap;

import tool.Weapon;
import en.Active;

class MagicSalve extends tool.Weapon {
    public var recentAng: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.recentAng = 0.0;
    }

    public override function get_shootX(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cx + owner.xr) * 24.0 + this.owner.dir * 15;
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        var ownerCellY: Float = owner.cy + owner.yr;
        var cycle: Int = super.get_cycle();
        var n: Int = switch (cycle) {
            case 0: 7;
            case 1: -3;
            case 2: 0;
            case 3: 4;
            case 4: -8;
            default: 0;
        }
        return ownerCellY * 24.0 - 36.0 + n;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var item3: tool.InventItem = this.item;
        item3.getItemData();
        var ang: Float;
        var inf: Rows.ItemRow2 = item3._itemData;
        var range: Float = (cast Const.value0("ShootRange")) * cast(inf.props.range, Float);
        super.consumeAmmo();
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.filterOnlyInFront();
        th.filterUntargetables();
        th.filterByDistance(range + 3.0, null, null);
        th.filterBySight(null, (null : Null<Int>));
        th.removeBreakables();
        th.closestTo(th.owner, range, 1.0);
        th.wounded(cast 1);
        th.weaks(cast 2);
        th.front(cast 3);
        th.is(en.Mob, cast 5);
        var e: Entity = th.getBest();
        if (e != null) {
            var owner3: en.Hero = this.owner;
            ang = e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5), (e.cx + e.xr) * 24.0 - (owner3.cx + owner3.xr) * 24.0);
        } else {
            ang = super.getBowTargetAng(cast Const.value0("ShootRange"), 0.4, null);
        }
        if (e == null && this.owner.cd.has("magicSalveRecentTarget")) {
            ang = this.recentAng + (0.03 + Math.random() * 0.07) * (Std.random(2) * 2 - 1);
        }
        if (e != null) {
            this.owner.cd.setF("magicSalveRecentTarget", 0.5 * this.owner.cd.baseFps, false);
        }
        this.recentAng = ang;
        var item4: tool.InventItem = this.item;
        inf = item4.getItemData();
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var b: en.bu.MagicSalve = new en.bu.MagicSalve(this.owner, atk, ang, cast(inf.props.speed, Float), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        b.init();
        b.shootFromWeapon(this);
        b.maxDist = range * 24.0;
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor, 1.2 * cast(value, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        b.sprScaleX = b.sprScaleY = cast(super.get_curSkillInf().props.scale, Float);
        this.owner._level.fx.sonicShoot(this.get_shootX(), this.get_shootY(), ang, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int));
        this.owner._level.viewport.bumpDir(this.owner.dir, null);
        FlashLight.create(this.owner._level, this.get_shootX(), this.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
        return false;
    }
}
