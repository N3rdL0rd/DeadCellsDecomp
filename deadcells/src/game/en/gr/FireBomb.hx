// This file has been completely decompiled.
package en.gr;

import libs.misc.Bresenham;
import tool.Cooldown.Weapon;
import en.Active;

class FireBomb extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [56335, 27854, 27931, 38538];

    public var prevDir: Int = 0;

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_fire.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "fireBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var fx2: Fx = this._level.fx;
        fx2.sparkBomb((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(364904448, 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 16593201, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.FireBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var propsPower2: Float;
        var value2: Float;
        var value3: Float;
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var item3: tool.InventItem = this.item;
        Bresenham.iterateDisc(cx2, cy2, Std.int(cast(item3.getItemData().commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1) : Null<Float>), Float)), function(x: Int, y: Int) {
        if (((this._level == null ? null : this._level.map).hasColl(x, y + 1) ? !((this._level == null ? null : this._level.map).hasColl(x, y)) : false) && this.sightCheckCase(x, y, (null : Null<Int>))) {
            var level2: pr.Level = this._level;
            var value4: Float = 0.8 + Math.random() * 0.3999999999999999;
            var arg0Item: tool.InventItem = this.item;
            var value5: Float = value4 * cast(arg0Item.getItemData().props.aoeDuration, Float);
            var arg0Item2: tool.InventItem = this.item;
            var propsDuration: Null<Float> = arg0Item2.getItemData().props.duration;
            var arg0Item3: tool.InventItem = this.item;
            level2.addAreaAffectS(x, y, value5, 88, cast(propsDuration, Float), Const.scaleHeroValueToTier(arg0Item3.getItemData().props.dps, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
        }
    });
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        var item7: tool.InventItem = this.item;
        th.filterByGrenadeDistance(cast(item7.getItemData().commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1) : Null<Float>), Float), null);
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        for (e in entitys) {
            var item8: tool.InventItem = this.item;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, item8.getItemData().props.power);
            tool.atk.AttackUtils.hit(a, e);
            if (a.isSuccess()) {
                var parent: en.Hero = (cast this.parent : en.Hero);
                var item4: tool.InventItem = this.item;
                var item5: tool.InventItem = this.item;
                var dotDmg: Float = parent.getDoTValue(item4, item5.getItemData().props.dps, e, null);
                var item6: tool.InventItem = this.item;
                e.setAffectS(88, cast(item6.getItemData().props.duration, Float), dotDmg, null);
            }
        }
        var item9: tool.InventItem = this.item;
        var value6: Float = cast(item9.getItemData().commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1) : Null<Float>), Float);
        var item10: tool.InventItem = this.item;
        var propsPower: Dynamic = item10.getItemData().props.power;
        var rng: libs.Rand = null;
        var avg: Bool = false;
        if (propsPower == null) {
            propsPower2 = 0.0;
        } else {
            switch (Type.typeof(propsPower)) {
                case TInt, TFloat:
                    propsPower2 = cast(propsPower, Float);
                case TBool:
                    propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var values: Array<Float> = propsPower;
                    if (values.length == 1) {
                        if (avg || Cdb.NO_RANDOM) {
                            propsPower2 = values[0];
                        } else {
                            var base: Float = values[0];
                            var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                            propsPower2 = ((Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                        }
                    } else {
                        if (avg) {
                            propsPower2 = (values[0] + values[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = values[0];
                                var high: Float = values[1];
                                propsPower2 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = values[0];
                                propsPower2 = low + rng.rand() * (values[1] - low);
                            }
                        }
                    }
                case TClass(String):
                    propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                default:
                    propsPower2 = 0.0;
            }
        }
        if (!(0.0 >= propsPower2) && this._level != null) {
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
                            var value7: Float = this.cx + this.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                            var value8: Float = this.cy + this.yr - k * this.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - k * listCurrentQuadElement.hei);
                            value3 = value7 * value7 + value8 * value8;
                        }
                        value2 = Math.sqrt(value3);
                    }
                    if (value2 < value6) {
                        if (0.0 >= propsPower2) {
                            continue;
                        }
                        var is2: Bool = true;
                        if (this.parent != null) {
                            is2 = Std.is(this.parent, en.Hero);
                        }
                        if (is2) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, propsPower2, null, listCurrentQuadElement);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, propsPower2, null, listCurrentQuadElement);
                        }
                    }
                }
            }
        }
        var fx2: Fx = this._level.fx;
        var value9: Float = (this.cx + this.xr) * 24.0;
        var value10: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item11: tool.InventItem = this.item;
        fx2.fireNova(value9, value10, 24.0 * (cast(item11.getItemData().commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1) : Null<Float>), Float)));
        var value11: Null<Float> = 0.2;
        var value12: Null<Float> = 0.1;
        if (value12 == null) {
            value12 = 0.1;
        }
        if (value11 == null) {
            value11 = 0.35;
        }
        this._level.fx.customMask(16291847, cast(value11, Float), 0.04, cast(value12, Float), cast(value12, Float) * 1.5, null);
        var level3: pr.Level = this._level;
        var value13: Float = (this.cx + this.xr) * 24.0;
        var value14: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item12: tool.InventItem = this.item;
        FlashLight.create(level3, value13, value14, 16711680, 24.0 * (cast(item12.getItemData().commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1) : Null<Float>), Float)), 0.8, cast 2, null);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}
