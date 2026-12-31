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
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "clusterBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.ClusterBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var enumParam: String;
        var prct: Null<Float>;
        var propsPower3: Float;
        var propsPower4: Float;
        var value3: Float;
        var value4: Float;
        var byId: haxe.ds.StringMap<Dynamic>;
        var props: Rows.ItemRowProps;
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
            var commonProps: Rows.ItemRowCommonProps = item4.getItemData().commonProps;
            var explosionRange: Float = cast(commonProps.explosionRange, Float);
            if (this.item.hasAffix("BiggerExplosion")) {
                prct = (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct;
            } else {
                prct = cast 1;
            }
            var ratio: Float = super.getIntensityFromDist(e, explosionRange * cast(prct, Float));
            var item12: tool.InventItem = this.item;
            var propsPower: Dynamic = item12.getItemData().props.power;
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
            var item6: tool.InventItem = this.item;
            atk.breachBonus = cast(item6.getItemData().props.bonus, Float);
            if (atk.isSuccess()) {
                e.bump(0.1 * (e == null ? this.dir : (((e.cx : Float) + e.xr) * 24.0 < ((this.cx : Float) + this.xr : Float) * 24.0 ? -1 : 1)) * ratio, ratio * -0.05, null);
            }
        }
        var item13: tool.InventItem = this.item;
        var value5: Float = cast(item13.getItemData().commonProps.explosionRange, Float) * cast(((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : Rows.AffixRow).props.prct : cast 1) : Null<Float>), Float);
        var item14: tool.InventItem = this.item;
        var propsPower2: Dynamic = item14.getItemData().props.power;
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
                        value3 = 99999.0;
                    } else {
                        if (listCurrentQuadElement == null) {
                            value4 = 99999.0;
                        } else {
                            var k: Float = 0.020833333333333332;
                            var value6: Float = ((this.cx : Float) + this.xr : Float) - ((listCurrentQuadElement.cx : Float) + listCurrentQuadElement.xr);
                            var value7: Float = (((this.cy : Float) + this.yr : Float) - k * this.hei : Float) - (((listCurrentQuadElement.cy : Float) + listCurrentQuadElement.yr : Float) - k * listCurrentQuadElement.hei);
                            value4 = value6 * value6 + value7 * value7;
                        }
                        value3 = Math.sqrt(value4);
                    }
                    if (value3 < value5) {
                        var value8: Float = propsPower4 * super.getIntensityFromDist(listCurrentQuadElement, value5);
                        if (value8 <= 0.0) {
                            continue;
                        }
                        var is2: Bool = true;
                        if (this.parent != null) {
                            is2 = Std.is(this.parent, en.Hero);
                        }
                        if (is2) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, value8, null, listCurrentQuadElement);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, value8, null, listCurrentQuadElement);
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
                enumParam = item10.getKindId();
                byId = dataItem12.byId;
                item10._itemData = dataItem12.byId.get(enumParam);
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
