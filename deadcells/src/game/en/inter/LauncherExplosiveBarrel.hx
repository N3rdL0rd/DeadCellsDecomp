// This file has been completely decompiled.
package en.inter;

class LauncherExplosiveBarrel extends en.inter.ExplosiveBarrel {
    @:generated public static var __eclids: Array<Int> = [18704, 51275, 47977, 38538];

    public var shouldCrit: Bool;
    public var attackData: tool.atk.AttackData;

    public function new(lvl: pr.Level, x: Float, y: Float, atk: tool.atk.AttackData, lessBright: Bool = false) {
        super(lvl, Std.int(x / 24.0), Std.int(y / 24.0), true, lessBright);
        super.setPosPixel(x, y);
        this.attackData = atk;
        this.attackData.carrier = this;
    }

    public override function getSkillId(): String {
        return "Launched";
    }

    public override function init(): Void {
        super.init();
        var attackDataBaseDmg: Dynamic = this.attackData.baseDmg;
        var attackDataBaseDmg2: Float = Const.toFloat(attackDataBaseDmg);
        this.mobDamage = attackDataBaseDmg2;
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.bouncing) {
            this.shouldCrit = true;
        }
    }

    public override function createAttack(target: Entity, dmg: Float): tool.atk.AttackData {
        var atk: tool.atk.AttackData = (this.activatedByHero ? this.attackData : super.createAttack(target, dmg));
        atk.setTag(2, this.activatedByHero && this.shouldCrit);
        return atk;
    }

    public override function setActivatedByHero(byHero: Bool): Void {
        super.setActivatedByHero(byHero);
        if (byHero) {
            var attackDataBaseDmg: Dynamic = this.attackData.baseDmg;
            var attackDataBaseDmg2: Float = Const.toFloat(attackDataBaseDmg);
            this.mobDamage = attackDataBaseDmg2;
            this.shouldCrit = true;
        }
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.LauncherExplosiveBarrel.__eclids;
    }
}
