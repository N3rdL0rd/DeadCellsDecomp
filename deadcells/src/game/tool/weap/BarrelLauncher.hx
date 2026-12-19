// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
class BarrelLauncher extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        if (this.owner != null && this.owner.cd != null) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(775946240);
            if (get2 != null) {
                ownerCd.cdList.remove(get2);
                get2.frames = 0.0;
                ownerCd.fastCheck.remove(get2.k);
            }
        }
    }

    public override function initAnimIds(): Void {
        this.chargeAnims = ["atkBarrelLauncherA", "atkBarrelLauncherA"];
        this.shootAnims = ["atkNoBarrelLauncherA", "atkNoBarrelLauncherA"];
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        var curDelay: Float;
        var n: Int = 1;
        var delay: Float = 0.1;
        var lessBright: Bool = false;
        if (this.item.hasAffix("TripleBullets")) {
            n += 2;
            lessBright = true;
        }
        for (i in 0...n) {
            curDelay = delay * i;
            if (curDelay == 0.0) {
                this.spawnBarrel(lessBright);
                continue;
            }
            this.owner.delayer.addS(null, () -> this.spawnBarrel(lessBright), curDelay);
        }
    }

    public function spawnBarrel(lessBright: Bool = false): Void {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var barrel: en.inter.LauncherExplosiveBarrel = new en.inter.LauncherExplosiveBarrel(this.owner._level, this.get_shootX(), this.get_shootY(), atk, lessBright);
        barrel.init();
        var barrelSpr: HSprite = barrel.spr;
        barrelSpr.posChanged = true;
        barrelSpr.rotation = Math.PI * 0.45;
        barrel.activate();
        var var35: Int = (this.owner.dir >= 0 ? 1 : -1);
        if (barrel.onDirChange != null && barrel.dir != var35) {
            barrel.onDirChange(var35);
        }
        barrel.dir = var35;
        barrel.bounce(true, false);
        barrel.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir, 0.2, null);
        barrel.setAffectS(5, 0.1);
        this.owner.bump(-this.owner.dir * cast(this.itemInf.props.bump, Float), 0.0, null);
        this.owner._level.viewport.shakeS(0.5, 0.0, 0.5);
        this.owner._level.fx.simpleSmoke(this.get_shootX(), this.get_shootY(), 16777215);
        this.owner._level.fx.wood(this.get_shootX(), this.get_shootY(), 5, this.owner.dir);
    }

    public override function get_shootX(): Float {
        var var7: LevelMap;
        var px: Float = super.get_shootX() + this.owner.dir * 12;
        var cx: Int = Std.int(px / 24.0);
        var owner2: en.Hero = this.owner;
        if (owner2._level == null) {
            var7 = null;
        } else {
            var7 = owner2._level.map;
        }
        var var24: Int = this.owner.cy - 2;
        var throughWall: Bool = cx < 0 || cx >= var7.wid || var24 < 0 || var24 >= var7.hei || var7.collisions[cx + var24 * var7.wid] & 1 != 0 || !this.owner.sightCheckCase(cx, this.owner.cy - 2, false, (null : Null<Int>));
        if (throughWall) {
            var owner3: en.Hero = this.owner;
            return (owner3.cx + owner3.xr) * 24.0;
        }
        return px;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - 48.0 + 10.0;
    }

    public override function playShootAnim(): Void {
        this.owner.spr.get_anim().stopWithStateAnims();
        var play2: AnimManager = this.owner.spr.get_anim().play(super.getShootAnimId(), null, null);
        var animSpd2: Float = cast(super.get_curSkillInf().animSpd, Float);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = animSpd2;
        }
        this.owner.pushScarf(1.5);
    }
}
