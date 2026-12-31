// This file has been completely decompiled.
package en;
class TwitchPet extends Entity {
    @:generated public static var __eclids: Array<Int> = [584, 38538];

    @:s public var target: Entity;

    public function new(lvl: pr.Level, x: Int, y: Int, p: Entity) {
        super(lvl, x, y);
        this.parent = p;
        this.xr = 0.5;
        this.hei = 24.0;
        this.radius = this.hei * 0.5;
        this.isAlwaysUpdated = true;
        super.bump(0.0, -0.15, null);
    }

    public function depop(): Void {
        this._level.fx.smokeBombOpaque((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, 2983647, null);
        super.destroy();
    }

    public function lockAiS(sec: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(486539264, sec * this.cd.baseFps, false);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public function onHeroTeleport(): Void {
        this.target = null;
        var parent3: Entity = this.parent;
        var parent2: Entity = this.parent;
        super.setPosPixel((parent3.cx + parent3.xr) * 24.0, (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5);
    }

    public function initTarget(): Void {
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.parent != null) {
            var parent: Entity = this.parent;
            flag = !(parent.life > 0 && !parent.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            this.depop();
            return;
        }
        var flag2: Bool;
        if (this.target != null) {
            var target: Entity = this.target;
            flag2 = !(target.life > 0 && !target.destroyed);
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.target = null;
        }
        if (!this.cd.fastCheck.exists(486539264)) {
            if (this.target == null && !this.cd._hasSetF(488636416, 0.1 * this.cd.baseFps, false)) {
                this.initTarget();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.TwitchPet.__eclids;
    }
}
