// This file has been completely decompiled.
package tool.weap;

import tool.Cooldown.Weapon;
import en.Active;

class MagicSalve extends tool.Cooldown.Weapon {
    public var recentAng: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.recentAng = 0.0;
    }

    public override function get_shootX(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 15;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        var var7: Float = owner2.cy + owner2.yr;
        var cycle: Int = super.get_cycle();
        var var5: Int = switch (cycle) {
            case 0: 7;
            case 1: -3;
            case 2: 0;
            case 3: 4;
            case 4: -8;
            default: 0;
        }
        return var7 * 24.0 - 36.0 + var5;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var item3: tool.InventItem = this.item;
        var var11: String;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam256):
                    var11 = enumParam256;
                case Active(enumParam257):
                    var11 = enumParam257;
                case Talisman(enumParam258):
                    var11 = enumParam258;
                case BagItem(enumParam259):
                    var11 = enumParam259;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam260):
                    var11 = enumParam260;
                case PreciousLoot(enumParam261):
                    var11 = enumParam261;
                case Meta(enumParam262):
                    var11 = enumParam262;
                case Perk(enumParam263):
                    var11 = enumParam263;
                case Skin(enumParam264):
                    var11 = enumParam264;
                case Head(enumParam265):
                    var11 = enumParam265;
                case Aspect(enumParam266):
                    var11 = enumParam266;
                case BossRushStatueUnlock(enumParam267):
                    var11 = enumParam267;
            }
            item3._itemData = dataItem.byId.get(var11);
        }
        var ang: Float;
        var inf: Rows.ItemRow2 = item3._itemData;
        var range: Float = (cast 11) * cast(inf.props.range, Float);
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
            ang = super.getBowTargetAng(cast 11, 0.4, null);
        }
        if (e == null && this.owner.cd.fastCheck.exists(1444937728)) {
            ang = this.recentAng + (0.03 + Math.random() * 0.07) * (Std.random(2) * 2 - 1);
        }
        if (e != null) {
            this.owner.cd._setF(1444937728, 0.5 * this.owner.cd.baseFps, false);
        }
        this.recentAng = ang;
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item4.kind;
            switch (kind3) {
                case Weapon(enumParam268):
                    var11 = enumParam268;
                case Active(enumParam269):
                    var11 = enumParam269;
                case Talisman(enumParam270):
                    var11 = enumParam270;
                case BagItem(enumParam271):
                    var11 = enumParam271;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam272):
                    var11 = enumParam272;
                case PreciousLoot(enumParam273):
                    var11 = enumParam273;
                case Meta(enumParam274):
                    var11 = enumParam274;
                case Perk(enumParam275):
                    var11 = enumParam275;
                case Skin(enumParam276):
                    var11 = enumParam276;
                case Head(enumParam277):
                    var11 = enumParam277;
                case Aspect(enumParam278):
                    var11 = enumParam278;
                case BossRushStatueUnlock(enumParam279):
                    var11 = enumParam279;
            }
            item4._itemData = dataItem2.byId.get(var11);
        }
        inf = item4._itemData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var b: en.bu.MagicSalve = new en.bu.MagicSalve(this.owner, atk, ang, cast(inf.props.speed, Float), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        b.init();
        b.shootFromWeapon(this);
        b.maxDist = range * 24.0;
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var207: Null<Float> = cast 2;
        if (var207 == null) {
            var207 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor2, 1.2 * cast(var207, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        b.sprScaleX = b.sprScaleY = cast(super.get_curSkillInf().props.scale, Float);
        this.owner._level.fx.sonicShoot(this.get_shootX(), this.get_shootY(), ang, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int));
        this.owner._level.viewport.bumpDir(this.owner.dir, null);
        FlashLight.create(this.owner._level, this.get_shootX(), this.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
        return false;
    }
}
