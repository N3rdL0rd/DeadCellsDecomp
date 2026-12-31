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
            var level2: pr.Level = rtCaptured._level;
            var get3: Float = 0.7 + Math.random() * 0.5;
            var value: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            level2.addAreaAffectS(inf, var2, get3 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(value)) * rtCaptured.dmgMul, null);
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
                var propsPower2: Float;
                var rand: libs.Rand;
                rand = null;
                var flag: Bool;
                flag = false;
                if (propsPower == null) {
                    propsPower2 = 0.0;
                } else {
                    var typeof: Type.ValueType;
                    typeof = Type.typeof(propsPower);
                    switch (typeof) {
                        case TInt, TFloat:
                            propsPower2 = cast(propsPower, Float);
                        case TBool:
                            propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var propsPower3: Array<Float>;
                            propsPower3 = propsPower;
                            if (propsPower3.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    propsPower2 = propsPower3[0];
                                } else {
                                    var propsPower4: Float = propsPower3[0];
                                    var value2: Float;
                                    if (rand == null) {
                                        value2 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed;
                                        value2 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value3: Float = propsPower4 * value2;
                                    propsPower2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) : value3);
                                }
                            } else {
                                if (flag) {
                                    propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsPower5: Float = propsPower3[0];
                                        var propsPower6: Float = propsPower3[1];
                                        propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                    } else {
                                        var propsPower7: Float = propsPower3[0];
                                        var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed2;
                                        propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                                    }
                                }
                            }
                        case TClass(String):
                            propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            propsPower2 = 0.0;
                    }
                }
                var n: Int;
                n = Std.int((propsPower2 > 0.0 ? propsPower2 + 0.5 : (propsPower2 < 0.0 ? propsPower2 - 0.5 : 0.0)));
                var hero: en.Hero;
                hero = pr.Game.ME.hero;
                var n2: Int;
                n2 = 0;
                var rtBound:Int = n;
                while (n2 < rtBound) {
                    n2++;
                    var create: en.mob.S_HeroChicken;
                    create = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero.addSideKick(create);
                    create.set_team(hero._team);
                    create.parent = hero;
                    create.dx = 0.2 * hero.dir;
                    create.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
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
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var flag: Bool;
        if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
            if (levelMap.hasCollEq(cx2, cy2, 225, 1)) {
                var flag2: Bool;
                if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
                    if (levelMap.collisions[cx2 + cy2 * levelMap.wid] & 8 != 0) {
                        if (levelMap.hasColl(cx2, cy2 + 1)) {
                            flag2 = cx2 >= 0 && cx2 < levelMap.wid && cy2 - 1 >= 0 && cy2 - 1 < levelMap.hei && levelMap.collisions[cx2 + (cy2 - 1) * levelMap.wid] & 512 != 0;
                        } else {
                            flag2 = true;
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            super.setPosCase(this.parentHero.cx, this.parentHero.cy, null, null);
        }
    }

    public function explosion(g: en.Grenade, power: Float, range: Float, bonus: Float, stackTime: Float): Void {
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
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
            var parentHero: en.Hero;
            parentHero = this.parentHero;
            var parentItem: tool.InventItem;
            parentItem = this.parentItem;
            var power2: Dynamic;
            power2 = power;
            var power3: Float;
            var value: Float;
            var rng: libs.Rand = null;
        var avg: Bool = false;
        if (power2 == null) {
            power3 = 0.0;
        } else {
            switch (Type.typeof(power2)) {
                case TInt, TFloat:
                    power3 = cast(power2, Float);
                case TBool:
                    power3 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var values: Array<Float> = power2;
                    if (values.length == 1) {
                        if (avg || Cdb.NO_RANDOM) {
                            power3 = values[0];
                        } else {
                            var base: Float = values[0];
                            var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                            power3 = ((Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                        }
                    } else {
                        if (avg) {
                            power3 = (values[0] + values[1]) * 0.5;
                        } else {
                            if (rng == null) {
                                var low: Float = values[0];
                                var high: Float = values[1];
                                power3 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = values[0];
                                power3 = low + rng.rand() * (values[1] - low);
                            }
                        }
                    }
                case TClass(String):
                    power3 = cast(Std.parseInt("0x" + (power2 == null ? null : Std.string(power2)).substr(1, 999)), Int);
                default:
                    power3 = 0.0;
            }
        }
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroItem(parentHero, parentItem, power3 * ratio);
            if (e.affects[129].length > 0) {
                                atk.critMul = Math.pow(1.0 + bonus, e.countAffect(129));
                atk.setTag(2, true);
            } else {
                atk.critMul = 1.0;
            }
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                var dir: Int = (e == null ? g.dir : ((g.cx + g.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
                e.bump(dir * 0.07, -0.1, null);
                e.setAffectS(129, stackTime, 0.0);
            }
        }
        this._level.fx.playAnimOld("FxEgg", (this.cx + this.xr - 0.35) * 24.0, (this.cy + this.yr - 2.4) * 24.0, 1, null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.ChickenGrenade.__eclids;
    }
}
