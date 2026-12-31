// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_13460;

class Merman extends en.mob.Archer {
    @:generated public static var __eclids: Array<Int> = [9590, 57532, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, dmgTier, lifeTier);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Merman {
        var e: en.mob.Merman = new en.mob.Merman(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function getKind(): String {
        return "Merman";
    }

    public override function getLib(): SpriteLib {
        return Assets.lib.get("atlas/Merman.atlas");
    }

    public override function getNormalMap(): h3d.mat.Texture {
        return ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Merman0_n.png", hxd.res.Image); }) : hxd.res.Image));
    }

    public override function get_shootX(): Float {
        return super.get_shootX() + 24 * this.dir;
    }

    public override function seeThroughOneWays(e: Entity): Bool {
        var value: Float = e.cy - this.cy;
        return (value < 0.0 ? -value : value) < 3.0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        if (super.hasOldSkill("shoot")) {
            var shootSkill: OldSkill = super.getOldSkill("shoot");
            var shootInf = super.getOldSkillInfos("shoot");
            shootSkill.dynOnExecute = function(value: Float): Void {
                shootSkill.playReleaseSfx(null, null);
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, shootInf.power, null);
                a.onHit = function(e: Entity, this_: Entity): Void {
                    this_.cd._setF(1690304512 | (this.__uid & 2097151), this_.cd.baseFps, false);
                };
                var ang: Float = this.dir == 1 ? 0.0 : 3.14;
                for (i in 0...(this.elite ? 2 : 1)) {
                    var b: en.bu.FireBall = new en.bu.FireBall(this, a, ang, 0.5);
                    b.init();
                    var diffHeight: Float = i * 22 - (this.elite ? 8.0 * (1.0 + (this.sprScaleY - 1.0) * 4.0) : 0.0);
                    b.setPosPixel((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5 + diffHeight);
                    this._level.fx.mermanFireBall((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, 11 * 2.0, b);
                    b.maxDist = 11 * 2.0 * 24.0;
                    b.tail = en.BulletTail.Line(16711680, 1.0, null);
                    b.sprScaleX = b.sprScaleY = 0.5;
                    b.canHit = function(e: Entity): Bool {
                        return !e.cd.fastCheck.exists(1690304512 | (this.__uid & 2097151));
                    };
                    this._level.fx.shoot(this.get_shootX(), this.get_shootY() + 9.0, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16711680);
                    this._level.fx.playEnmAnim("fxMermanAtkA", this.get_shootX(), this.get_shootY(), this.dir, null, null, null);
                }
            };
        }
        if (this.dodge != null) {
            var dodgeInf = super.getOldSkillInfos("dodge");
            this.dodge.dynOnChargeStart = function(): Void {
                this.spr.get_anim().play(dodgeInf.chargeAnim, null, null);
            };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Merman.__eclids;
    }
}
