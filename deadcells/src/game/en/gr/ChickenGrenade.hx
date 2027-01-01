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
        this.explodeSound = hxd.Res.sfx.active.active_grenade_explo;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, null, null, null, null, true, null, null);
        this.spr.get_anim().registerStateAnim("chicken_egg", 0, null, null);
    }

    public override function onTouch(e: Entity): Void {
        var rtCaptured:en.Grenade = this;
        super.onTouch(e);
        if (Std.is(e, en.inter.Door) && this.canTrigger() && this.parent != null && e._targetable && this.collisionMode != CollisionMode.None && this.canTrigger() && !this.destroyed && !this.cd.has("triggerOnce")) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("triggerOnce", 99999.0 * this.cd.baseFps, false);
            this.onTrigger();
            var inf2: Data.Affix;
            if (super.hasReceivedAffix("OilDeploy")) {
                inf2 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf2.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            rtCaptured._level.addAreaAffectS(inf, var2, cast(inf2.props.aoeDuration, Float), 94, cast(inf2.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                var inf3: Data.Affix = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf3.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            var level2: pr.Level = rtCaptured._level;
            var inf2: Float = 0.7 + Math.random() * 0.5;
            var value: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            level2.addAreaAffectS(inf, var2, inf2 * cast(inf3.props.aoeDuration, Float), 90, cast(inf3.props.duration, Float), Const.scaleHeroValueToTier(inf3.props.dps, Std.int(value)) * rtCaptured.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast(Data.affix.byId.get("MiracleOfLife").props.prct, Float)) {
                var mobData: Data.Mob = Data.mob.byId.get("S_HeroChicken");
                var affixData: Data.Affix = Data.affix.byId.get("MiracleOfLife");
                var propsPower: Dynamic = affixData.props.power;
                var propsPower2: Float = Const.toFloat(propsPower);
                var n: Int = Std.int((propsPower2 > 0.0 ? propsPower2 + 0.5 : (propsPower2 < 0.0 ? propsPower2 - 0.5 : 0.0)));
                var hero: en.Hero;
                hero = pr.Game.ME.hero;
                var i: Int = 0;
                var rtBound:Int = n;
                while (i < rtBound) {
                    i++;
                    var create: en.mob.S_HeroChicken;
                    create = (cast en.Mob.create(mobData.id.toString(), this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero.addSideKick(create);
                    create.set_team(hero._team);
                    create.parent = hero;
                    create.dx = 0.2 * hero.dir;
                    create.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create.setDurationS(cast(affixData.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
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
        var levelMap: LevelMap = this.getLevelMap();
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (cx2 >= 0
            && cx2 < levelMap.wid
            && cy2 >= 0
            && cy2 < levelMap.hei
            && levelMap.hasCollEq(cx2, cy2, 225, 1)
            && !(cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei && levelMap.collisions[cx2 + cy2 * levelMap.wid] & 8 != 0 && (!levelMap.hasColl(cx2, cy2 + 1) || cx2 >= 0 && cx2 < levelMap.wid && cy2 - 1 >= 0 && cy2 - 1 < levelMap.hei && levelMap.collisions[cx2 + (cy2 - 1) * levelMap.wid] & 512 != 0))) {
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
            var ratio: Float = super.getIntensityFromDist(e, range);
            var parentHero: en.Hero;
            parentHero = this.parentHero;
            var parentItem: tool.InventItem;
            parentItem = this.parentItem;
            var power2: Dynamic = power;
            var power3: Float;
            var value: Float;
        power3 = Const.toFloat(power2);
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
