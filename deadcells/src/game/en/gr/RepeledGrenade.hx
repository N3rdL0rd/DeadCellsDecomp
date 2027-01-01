// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class RepeledGrenade extends en.Grenade {
    public static var __eclids: Array<Int> = [30567, 27931, 38538];

    @:s public var item: tool.InventItem;

    public function new(h: en.Hero, g: en.Grenade, i: tool.InventItem, tier: Int) {
        super(h, null);
        this.item = i;
        super.setBrutalityTier(tier);
        super.setSurvivalTier(tier);
        super.setTacticTier(tier);
        this.triggerOnTouchOpponent = false;
        this.dx = (0.95 + Math.random() * 0.10000000000000009) * 0.55 * h.dir;
        this.dy -= (0.95 + Math.random() * 0.10000000000000009) * 0.3;
        this.gravity = Const.value0("Gravity") * 0.6;
        this.frict = 0.99;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("gTimer", 0.5 * this.cd.baseFps, false);
        super.setPosPixel((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5);
        this._level.fx.repeledGrenade(this);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
                spr.set(null, "repeledGrenade");
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = hxd.Res.sfx.active.active_grenade_explo;
    }

    public override function counter(item: tool.InventItem, tier: Int, playSound: Bool = true): Array<Entity> {
        return [this];
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.RepeledGrenade.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        var range: Float = cast Const.value1("RepeledGrenade");
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        th.filterByGrenadeDistance(range, null);
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        var targets: Array<Entity> = entitys;
        for (e in targets) {
            var ratio: Float = super.getIntensityFromDist(e, range);
            var item: tool.InventItem;
            item = this.item;
            var value: Float = Const.rollRange([90.0]);
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroItem(this, item, value * ratio);
            this.onBeforeHit(e, atk);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                e.bump(0.3 * (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * ratio, ratio * -0.3);
            }
            this.onAfterHit(e, atk);
        }
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 7625956, range * 24.0 * 1.3, 2.5, 1.5, null);
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, range * 24.0, 300543, 4871097);
        this._level.viewport.shakeS(0.4, 0.4, 1.0);
    }

    public dynamic function onBeforeHit(target: Entity, atk: tool.atk.AttackData): Void {
    }

    public dynamic function onAfterHit(target: Entity, atk: tool.atk.AttackData): Void {
    }
}
