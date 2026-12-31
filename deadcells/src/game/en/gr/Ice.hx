// This file has been completely decompiled.
package en.gr;

import libs.misc.Bresenham;
import tool.Cooldown.Weapon;
import en.Active;

class Ice extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [31958, 27854, 27931, 38538];

    public var prevDir: Int = 0;

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_ice.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "IceBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this._level.fx.sparkBomb((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(364904448, 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 10810879, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.Ice.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var propsPower3: Float;
        var propsPower4: Float;
        var value2: Float;
        var value3: Float;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        var item3: tool.InventItem = this.item;
        th.filterByGrenadeDistance(cast(item3.getItemData().commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1) : Null<Float>), Float), null);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var item6: tool.InventItem = this.item;
        Bresenham.iterateDisc(cx2, cy2, Std.int(cast(item6.getItemData().commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1) : Null<Float>), Float)), function(x: Int, y: Int) {
        if (((this._level == null ? null : this._level.map).hasColl(x, y + 1) ? !((this._level == null ? null : this._level.map).hasColl(x, y)) : false) && this.sightCheckCase(x, y, (null : Null<Int>))) {
            var level2: pr.Level = this._level;
            var arg0Item: tool.InventItem = this.item;
            level2.addTickAreaAffectS(x, y, 92, cast(arg0Item.getItemData().props.duration, Float), 0.0);
        }
    });
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        for (e in entitys) {
            var item7: tool.InventItem = this.item;
            var ratio: Float = super.getIntensityFromDist(e, cast(item7.getItemData().commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1), Float));
            var item8: tool.InventItem = this.item;
            var propsPower: Dynamic = item8.getItemData().props.power;
            var rng: libs.Rand = null;
        var avg: Bool = false;
        if (propsPower == null) {
            propsPower3 = 0.0;
        } else {
            switch (Type.typeof(propsPower)) {
                case TInt, TFloat:
                    propsPower3 = cast(propsPower, Float);
                case TBool:
                    propsPower3 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var values: Array<Float> = propsPower;
                    if (values.length == 1) {
                        if (avg || Cdb.NO_RANDOM) {
                            propsPower3 = values[0];
                        } else {
                            var base: Float = values[0];
                            var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                            propsPower3 = ((Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                        }
                    } else {
                        if (avg) {
                            propsPower3 = (values[0] + values[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = values[0];
                                var high: Float = values[1];
                                propsPower3 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = values[0];
                                propsPower3 = low + rng.rand() * (values[1] - low);
                            }
                        }
                    }
                case TClass(String):
                    propsPower3 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                default:
                    propsPower3 = 0.0;
            }
        }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, propsPower3 * ratio);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                var item5: tool.InventItem = this.item;
                e.setAffectS(23, cast(item5.getItemData().props.duration, Float) * e.getDiminishingFactor(16, 3, 30, null));
                if (e.hasGravity) {
                    e.bump(0.5 * (e == null ? this.dir : (((e.cx : Float) + e.xr) * 24.0 < ((this.cx : Float) + this.xr : Float) * 24.0 ? -1 : 1)) * ratio, ratio * -0.5, null);
                }
            }
        }
        var item9: tool.InventItem = this.item;
        var value4: Float = cast(item9.getItemData().commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1) : Null<Float>), Float);
        var item10: tool.InventItem = this.item;
        var propsPower2: Dynamic = item10.getItemData().props.power;
        var rng: libs.Rand = null;
        var avg: Bool = false;
        if (propsPower2 == null) {
            propsPower4 = 0.0;
        } else {
            switch (Type.typeof(propsPower2)) {
                case TInt, TFloat:
                    propsPower4 = cast(propsPower2, Float);
                case TBool:
                    propsPower4 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var values: Array<Float> = propsPower2;
                    if (values.length == 1) {
                        if (avg || Cdb.NO_RANDOM) {
                            propsPower4 = values[0];
                        } else {
                            var base: Float = values[0];
                            var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                            propsPower4 = ((Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                        }
                    } else {
                        if (avg) {
                            propsPower4 = (values[0] + values[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = values[0];
                                var high: Float = values[1];
                                propsPower4 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = values[0];
                                propsPower4 = low + rng.rand() * (values[1] - low);
                            }
                        }
                    }
                case TClass(String):
                    propsPower4 = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
                default:
                    propsPower4 = 0.0;
            }
        }
        if (!(0.0 >= propsPower4) && this._level != null) {
                        var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var n: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visBit: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if ((genBit != null ? infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0 : (lootBit != null ? infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0 : (n != null ? infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0 : (metaBit != null ? infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0 : (visBit != null ? infosFlagsProps.visualFlags & 1 << cast(visBit, Int) != 0 : true)))))) {
                for (listCurrentQuadElement in this._level.listCurrentQuadElements) {
                    if (listCurrentQuadElement == null) {
                        value2 = 99999.0;
                    } else {
                        if (listCurrentQuadElement == null) {
                            value3 = 99999.0;
                        } else {
                            var k: Float = 0.020833333333333332;
                            var value5: Float = ((this.cx : Float) + this.xr : Float) - ((listCurrentQuadElement.cx : Float) + listCurrentQuadElement.xr);
                            var value6: Float = (((this.cy : Float) + this.yr : Float) - k * this.hei : Float) - (((listCurrentQuadElement.cy : Float) + listCurrentQuadElement.yr : Float) - k * listCurrentQuadElement.hei);
                            value3 = value5 * value5 + value6 * value6;
                        }
                        value2 = Math.sqrt(value3);
                    }
                    if (value2 < value4) {
                        var value7: Float = propsPower4 * super.getIntensityFromDist(listCurrentQuadElement, value4);
                        if (value7 <= 0.0) {
                            continue;
                        }
                        var is2: Bool = true;
                        if (this.parent != null) {
                            is2 = Std.is(this.parent, en.Hero);
                        }
                        if (is2) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, value7, null, listCurrentQuadElement);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, value7, null, listCurrentQuadElement);
                        }
                    }
                }
            }
        }
        var level3: pr.Level = this._level;
        var value8: Float = (this.cx + this.xr) * 24.0;
        var value9: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item11: tool.InventItem = this.item;
        FlashLight.create(level3, value8, value9, 7625956, cast(item11.getItemData().commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1) : Null<Float>), Float) * 24.0 * 1.3, 2.5, 1.5, null);
        var fx2: Fx = this._level.fx;
        var value10: Float = (this.cx + this.xr) * 24.0;
        var value11: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item12: tool.InventItem = this.item;
        fx2.frostNova(value10, value11, cast(item12.getItemData().commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1) : Null<Float>), Float) * 24.0, null);
        var fx3: Fx = this._level.fx;
        var value12: Float = (this.cx + this.xr) * 24.0;
        var value13: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item13: tool.InventItem = this.item;
        fx3.deflagration(value12, value13, cast(item13.getItemData().commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1) : Null<Float>), Float) * 24.0, 300543, 4871097);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}
