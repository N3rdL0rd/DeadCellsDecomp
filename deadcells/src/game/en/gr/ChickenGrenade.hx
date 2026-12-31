// This file has been completely decompiled.
package en.gr;

import level.LevelMap;
import libs.misc.Bresenham;

class ChickenGrenade extends en.Grenade {
    public static var __eclids: Array<Int> = [64977, 27931, 38538];

    public var parentItem: tool.InventItem;
    public var parentHero: en.Hero;

    public function new(e: Entity, pHero: en.Hero, i: tool.InventItem) {
        super(e, null);
        this.parentHero = pHero;
        this.parentItem = i;
        super.set_team(pHero._team);
        super.addAllAffixesFrom(i);
        this.triggerOnTouchOpponent = true;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, null, null, null, null, true, null, null);
        this.spr.get_anim().registerStateAnim("chicken_egg", 0, null, null);
    }

    public override function onTouch(e: Entity): Void {
        var rtCaptured:en.Grenade = this;
        super.onTouch(e);
        if (Std.is(e, en.inter.Door) && this.canTrigger() && this.parent != null && e._targetable && this.collisionMode != CollisionMode.None && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(973078528, 99999.0 * this.cd.baseFps, false);
            this.onTrigger();
            var get3: Rows.AffixRow;
            if (super.hasReceivedAffix("OilDeploy")) {
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            rtCaptured._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                var get5: Rows.AffixRow;
                get5 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            var var10: pr.Level = rtCaptured._level;
            var get3: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, get3 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * rtCaptured.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : Rows.AffixRow).props.prct, Float)) {
                var get4: Rows.MobRow;
                get4 = Data.mob.byId.get("S_HeroChicken");
                var get6: Rows.AffixRow;
                get6 = Data.affix.byId.get("MiracleOfLife");
                var propsPower: Dynamic;
                propsPower = get6.props.power;
                var var143: Float;
                var var33: libs.Rand;
                var33 = null;
                var var141: Bool;
                var141 = false;
                if (propsPower == null) {
                    var143 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var143 = cast(propsPower, Float);
                        case TBool:
                            var143 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var var42: Array<Float>;
                            var42 = propsPower;
                            if (var42.length == 1) {
                                if (var141 || Cdb.NO_RANDOM) {
                                    var143 = var42[0];
                                } else {
                                    var var159: Float = var42[0];
                                    var var165: Float;
                                    if (var33 == null) {
                                        var165 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var170: Float = (var33.seed * 16807.0) % 2147483647.0;
                                        var33.seed = var170;
                                        var165 = 0.9 + ((Std.int(var170) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var182: Float = var159 * var165;
                                    var143 = (Type.typeof(var42[0]) == Type.ValueType.TInt ? Std.int((var182 > 0.0 ? var182 + 0.5 : (var182 < 0.0 ? var182 - 0.5 : 0.0))) : var182);
                                }
                            } else {
                                if (var141) {
                                    var143 = (var42[0] + var42[1]) * 0.5;
                                } else {
                                    if (var33 == null) {
                                        var var213: Float = var42[0];
                                        var var219: Float = var42[1];
                                        var143 = var213 + Math.random() * (var219 - var213);
                                    } else {
                                        var var229: Float = var42[0];
                                        var var237: Float = (var33.seed * 16807.0) % 2147483647.0;
                                        var33.seed = var237;
                                        var143 = var229 + ((Std.int(var237) & 1073741823) : Int) % 10007 / 10007.0 * (var42[1] - var229);
                                    }
                                }
                            }
                        case TClass(String):
                            var143 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            var143 = 0.0;
                    }
                }
                var var268: Int;
                var268 = Std.int((var143 > 0.0 ? var143 + 0.5 : (var143 < 0.0 ? var143 - 0.5 : 0.0)));
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                var var269: Int;
                var269 = 0;
                var rtBound:Int = var268;
                while (var269 < rtBound) {
                    var269++;
                    var create2: en.mob.S_HeroChicken;
                    create2 = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero2.addSideKick(create2);
                    create2.set_team(hero2._team);
                    create2.parent = hero2;
                    create2.dx = 0.2 * hero2.dir;
                    create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                }
            }
            if (this.explodeSound != null) {
                this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            super.destroy();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var2: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var var86: Bool;
        if (cx2 >= 0 && cx2 < var2.wid && cy2 >= 0 && cy2 < var2.hei) {
            if (var2.hasCollEq(cx2, cy2, 225, 1)) {
                var var13: Bool;
                if (cx2 >= 0 && cx2 < var2.wid && cy2 >= 0 && cy2 < var2.hei) {
                    if (var2.collisions[cx2 + cy2 * var2.wid] & 8 != 0) {
                        if (var2.hasColl(cx2, cy2 + 1)) {
                            var13 = cx2 >= 0 && cx2 < var2.wid && cy2 - 1 >= 0 && cy2 - 1 < var2.hei && var2.collisions[cx2 + (cy2 - 1) * var2.wid] & 512 != 0;
                        } else {
                            var13 = true;
                        }
                    } else {
                        var13 = false;
                    }
                } else {
                    var13 = false;
                }
                var86 = !var13;
            } else {
                var86 = false;
            }
        } else {
            var86 = false;
        }
        if (var86) {
            super.setPosCase(this.parentHero.cx, this.parentHero.cy, null, null);
        }
    }

    public function explosion(g: en.Grenade, power: Float, range: Float, bonus: Float, stackTime: Float): Void {
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        th.filterByGrenadeDistance(range, null);
        var var14: Array<Entity> = ([] : Array<Entity>);
        for (var22 in th.currents) {
            if (!var22.out) {
                var14.push(var22.e);
            }
        }
        var targets: Array<Entity> = var14;
        for (e in targets) {
            var ratio: Float;
            ratio = super.getIntensityFromDist(e, range);
            var parentHero2: en.Hero;
            parentHero2 = this.parentHero;
            var parentItem2: tool.InventItem;
            parentItem2 = this.parentItem;
            var var65: Dynamic;
            var65 = power;
            var var27: Float;
            var var41: Float;
            var rng: libs.Rand = null;
        var avg: Bool = false;
        if (var65 == null) {
            var27 = 0.0;
        } else {
            switch (Type.typeof(var65)) {
                case TInt, TFloat:
                    var27 = cast(var65, Float);
                case TBool:
                    var27 = (cast(var65, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var values: Array<Float> = var65;
                    if (values.length == 1) {
                        if (avg || Cdb.NO_RANDOM) {
                            var27 = values[0];
                        } else {
                            var base: Float = values[0];
                            var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                            var27 = ((Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                        }
                    } else {
                        if (avg) {
                            var27 = (values[0] + values[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = values[0];
                                var high: Float = values[1];
                                var27 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = values[0];
                                var27 = low + rng.rand() * (values[1] - low);
                            }
                        }
                    }
                case TClass(String):
                    var27 = cast(Std.parseInt("0x" + (var65 == null ? null : Std.string(var65)).substr(1, 999)), Int);
                default:
                    var27 = 0.0;
            }
        }
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroItem(parentHero2, parentItem2, var27 * ratio);
            if (e.affects[129].length > 0) {
                                atk.critMul = Math.pow(1.0 + bonus, e.countAffect(129));
                atk.setTag(2, true);
            } else {
                atk.critMul = 1.0;
            }
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                var var197: Int = (e == null ? g.dir : ((g.cx + g.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
                e.bump(var197 * 0.07, -0.1, null);
                e.setAffectS(129, stackTime, 0.0);
            }
        }
        this._level.fx.playAnimOld("FxEgg", (this.cx + this.xr - 0.35) * 24.0, (this.cy + this.yr - 2.4) * 24.0, 1, null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.ChickenGrenade.__eclids;
    }
}
