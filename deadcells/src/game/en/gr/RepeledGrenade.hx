// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.AnimManager.SpriteLib;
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
        this.gravity = 0.065 * 0.6;
        this.frict = 0.99;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(369098752, 0.5 * this.cd.baseFps, false);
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
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function counter(item: tool.InventItem, tier: Int, playSound: Bool = true): Array<Entity> {
        return [this];
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.RepeledGrenade.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        var range: Float = cast 5;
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
            var ratio: Float;
            ratio = super.getIntensityFromDist(e, range);
            var item: tool.InventItem;
            item = this.item;
            var values: Array<Float>;
            values = [90.0];
            var rand: libs.Rand;
            rand = null;
            var value: Float;
            if (values.length == 1) {
                if (Cdb.NO_RANDOM) {
                    value = values[0];
                } else {
                    var value2: Float;
                    value2 = values[0];
                    var value3: Float;
                    if (rand == null) {
                        value3 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var seed: Float;
                        seed = (rand.seed * 16807.0) % 2147483647.0;
                        rand.seed = seed;
                        value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var value4: Float;
                    value4 = value2 * value3;
                    var value5: Float = (Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
                    value = value5;
                }
            } else {
                if (rand == null) {
                    var value6: Float;
                    value6 = values[0];
                    var value7: Float;
                    value7 = values[1];
                    value = value6 + Math.random() * (value7 - value6);
                } else {
                    var value8: Float;
                    value8 = values[0];
                    var seed2: Float;
                    seed2 = (rand.seed * 16807.0) % 2147483647.0;
                    rand.seed = seed2;
                    value = value8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value8);
                }
            }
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
