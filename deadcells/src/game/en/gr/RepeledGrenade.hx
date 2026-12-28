// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class RepeledGrenade extends en.Grenade {
    public static var __eclids: Array<Int> = [30567, 27931, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.RepeledGrenade);

    public var item: tool.InventItem;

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
        var spr2: HSprite = this.spr;
                spr2.set(null, "repeledGrenade");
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

    public override function getCLID(): Int {
        return en.gr.RepeledGrenade.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.gr.RepeledGrenade.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
    }

    public override dynamic function onTrigger(): Void {
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        var range: Float = cast 5;
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        th.filterByGrenadeDistance(range, null);
        var var11: Array<Entity> = ([] : Array<Entity>);
        for (var17 in th.currents) {
            if (!var17.out) {
                var11.push(var17.e);
            }
        }
        var targets: Array<Entity> = var11;
        for (e in targets) {
            var ratio: Float;
            ratio = super.getIntensityFromDist(e, range);
            var item2: tool.InventItem;
            item2 = this.item;
            var var21: Array<Float>;
            var21 = [90.0];
            var var24: libs.Rand;
            var24 = null;
            var var68: Float;
            if (var21.length == 1) {
                if (Cdb.NO_RANDOM) {
                    var68 = var21[0];
                } else {
                    var var71: Float;
                    var71 = var21[0];
                    var var27: Float;
                    if (var24 == null) {
                        var27 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var var81: Float;
                        var81 = (var24.seed * 16807.0) % 2147483647.0;
                        var24.seed = var81;
                        var27 = 0.9 + ((Std.int(var81) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var var93: Float;
                    var93 = var71 * var27;
                    var var107: Float = (Type.typeof(var21[0]) == Type.ValueType.TInt ? Std.int((var93 > 0.0 ? var93 + 0.5 : (var93 < 0.0 ? var93 - 0.5 : 0.0))) : var93);
                    var68 = var107;
                }
            } else {
                if (var24 == null) {
                    var var110: Float;
                    var110 = var21[0];
                    var var116: Float;
                    var116 = var21[1];
                    var68 = var110 + Math.random() * (var116 - var110);
                } else {
                    var var126: Float;
                    var126 = var21[0];
                    var var134: Float;
                    var134 = (var24.seed * 16807.0) % 2147483647.0;
                    var24.seed = var134;
                    var68 = var126 + ((Std.int(var134) & 1073741823) : Int) % 10007 / 10007.0 * (var21[1] - var126);
                }
            }
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroItem(this, item2, var68 * ratio);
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
