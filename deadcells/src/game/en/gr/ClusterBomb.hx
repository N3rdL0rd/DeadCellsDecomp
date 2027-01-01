// This file has been completely decompiled.
package en.gr;

class ClusterBomb extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [26001, 27854, 27931, 38538];

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = true;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = hxd.Res.sfx.active.active_grenade_explo;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "clusterBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.ClusterBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var kindId: String;
        var prct: Null<Float>;
        var propsPower3: Float;
        var propsPower4: Float;
        var dist: Float;
        var distSq: Float;
        var byId: haxe.ds.StringMap<Dynamic>;
        var props: Data.Item_props;
        var count: Null<Int>;
        var item11: tool.InventItem;
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var item4: tool.InventItem = this.item;
            var commonProps: Data.Item_commonProps = item4.getItemData().commonProps;
            var explosionRange: Float = cast(commonProps.explosionRange, Float);
            if (this.item.hasAffix("BiggerExplosion")) {
                prct = Data.affix.byId.get("BiggerExplosion").props.prct;
            } else {
                prct = cast 1;
            }
            var ratio: Float = super.getIntensityFromDist(e, explosionRange * cast(prct, Float));
            var item12: tool.InventItem = this.item;
            var propsPower: Dynamic = item12.getItemData().props.power;
            var rng: libs.Rand = null;
        var avg: Bool = false;
        propsPower3 = Const.toFloat(propsPower, avg);
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, propsPower3 * ratio);
            tool.atk.AttackUtils.hit(atk, e);
            var item6: tool.InventItem = this.item;
            atk.breachBonus = cast(item6.getItemData().props.bonus, Float);
            if (atk.isSuccess()) {
                e.bump(0.1 * (e == null ? this.dir : (((e.cx : Float) + e.xr) * 24.0 < ((this.cx : Float) + this.xr : Float) * 24.0 ? -1 : 1)) * ratio, ratio * -0.05, null);
            }
        }
        var item13: tool.InventItem = this.item;
        var maxRangeCase: Float = cast(item13.getItemData().commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? Data.affix.byId.get("BiggerExplosion").props.prct : cast 1) : Null<Float>), Float);
        var item14: tool.InventItem = this.item;
        var propsPower2: Dynamic = item14.getItemData().props.power;
        propsPower4 = Const.toFloat(propsPower2);
        if (!(0.0 >= propsPower4) && this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var n: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visBit: Null<Int> = null;
            var infosFlagsProps: Data.Level_flagsProps = this._level.map.infos.flagsProps;
            if ((genBit != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(genBit, Int) != 0 : (lootBit != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(lootBit, Int) != 0 : (n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : (metaBit != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(metaBit, Int) != 0 : (visBit != null ? infosFlagsProps.visualFlags.toInt() & 1 << cast(visBit, Int) != 0 : true)))))) {
                for (listCurrentQuadElement in this._level.listCurrentQuadElements) {
                    if (listCurrentQuadElement == null) {
                        dist = 99999.0;
                    } else {
                        if (listCurrentQuadElement == null) {
                            distSq = 99999.0;
                        } else {
                            var k: Float = 0.020833333333333332;
                            var dx: Float = ((this.cx : Float) + this.xr : Float) - ((listCurrentQuadElement.cx : Float) + listCurrentQuadElement.xr);
                            var centerY: Float = (((this.cy : Float) + this.yr : Float) - k * this.hei : Float) - (((listCurrentQuadElement.cy : Float) + listCurrentQuadElement.yr : Float) - k * listCurrentQuadElement.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    if (dist < maxRangeCase) {
                        var baseDmg: Float = propsPower4 * super.getIntensityFromDist(listCurrentQuadElement, maxRangeCase);
                        if (baseDmg <= 0.0) {
                            continue;
                        }
                        var is2: Bool = true;
                        if (this.parent != null) {
                            is2 = Std.is(this.parent, en.Hero);
                        }
                        if (is2) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, baseDmg, null, listCurrentQuadElement);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, baseDmg, null, listCurrentQuadElement);
                        }
                    }
                }
            }
        }
        var item15: tool.InventItem = this.item;
        var throwPow: Null<Float> = item15.getItemData().props.bump;
        var item16: tool.InventItem = this.item;
        item16.getItemData();
        for (i in 0...item16._itemData.props.count) {
            var downcast: en.Hero = Std.downcast(this.parent, en.Hero);
            var item17: tool.InventItem = this.item;
            var item7: tool.InventItem = this.item;
            var propsCastTime: Null<Float> = item7.getItemData().props.castTime;
            var item8: tool.InventItem = this.item;
            var value9: Float = cast(item8.getItemData().props.duration, Float) * i;
            var item9: tool.InventItem = this.item;
            item9.getItemData();
            var propsCastTime2: Float = cast(propsCastTime, Float);
            var e: en.gr.ClusterBombSub = new en.gr.ClusterBombSub(downcast, item17, propsCastTime2 + value9 / ((cast(item9._itemData.props.count, Int) : Int) - 1));
            e.init();
            e.setPosPixel(((this.cx : Float) + this.xr : Float) * 24.0, ((this.cy : Float) + this.yr) * 24.0 - 1.0);
            var throwPow2: Float = cast(throwPow, Float);
            var throwPow3: Float = cast(throwPow, Float);
            var value10: Float = i;
            var item10: tool.InventItem = this.item;
            if (item10._itemData == null) {
                var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                kindId = item10.getKindId();
                byId = dataItem12.byId;
                item10._itemData = dataItem12.byId.get(kindId);
            }
            props = item10._itemData.props;
            count = props.count;
            e.throwFree(-throwPow2 * 0.5 + throwPow3 * value10 / ((cast(props.count, Int) : Int) - 1) + Math.random() * 0.1 * (Std.random(2) * 2 - 1), -(0.4 + Math.random() * 0.29999999999999993));
            item11 = this.item;
            if (this.item.hasAffix("Echo")) {
                e.onExplode = () -> {
        var parent: en.Hero = (cast this.parent : en.Hero);
        var item2: tool.InventItem = this.item;
        var item3: tool.InventItem = this.item;
        var echoGr: en.gr.ClusterBombSub = new en.gr.ClusterBombSub(parent, item2, cast(item3.getItemData().props.duration, Float));
        echoGr.init();
        echoGr.setPosPixel((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0);
        echoGr.throwFree(0.0, -(0.4 + Math.random() * 0.29999999999999993));
        return;
    };
            }
        }
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 7625956, 48.0, 1.5, 1.5, null);
    }
}
