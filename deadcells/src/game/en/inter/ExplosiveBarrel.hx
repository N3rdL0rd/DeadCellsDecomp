// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import libs.heaps.slib.HSprite;

class ExplosiveBarrel extends en.Interactive {
    public static var __eclids: Array<Int> = [51275, 47977, 38538];

    @:s public var activated: Bool;
    @:s public var bouncing: Bool;
    @:s public var elapsedTime: Float;
    @:s public var outOfGameElapsedTime: Float;
    @:s public var activatedByHero: Bool;
    public var haveExploded: Bool = false;
    @:s public var duration: Float;
    @:s public var durationOverriden: Bool = false;
    public var damage: Float;
    public var mobDamage: Float;
    public var range: Float;
    public var breachBonus: Float;
    public var forceX: Float;
    public var forceY: Float;
    public var rotationSpeed: Float;
    public var minTimeAfterHit: Float;
    public var minTimeAfterWallBounce: Float;
    public var explosionInf: Rows.MobSkillRow;
    public var sfx: hxd.res.Sound;
    public var outOfGameLifeDuration: Float = 3.0;
    public var lessBright: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, activatedByHero: Bool = false, lessBright: Bool = false) {
        super(lvl, x, y);
        this.isAlwaysUpdated = true;
        super.initLife(99999.0, null);
        super.set_team(this._level.teamProp);
        this.bumpFrict = 1.0;
        this.baseWeight = 0.0;
        super.set_targetable(true);
        this.activationPriority = 2.0;
        this.bumpResistance = 1.0;
        this.setAffectS(25, 99999.0);
        this.setAffectS(26, 99999.0);
        this.setAffectS(76, 99999.0);
        this.hei = 28.799999999999997;
        this.radius = 24.0 * (activatedByHero ? 1.2 : 0.8);
        this.activated = false;
        this.bouncing = false;
        var mapMobDmgTier: Int = this._level.map.mobDmgTier;
        super.setBrutalityTier(mapMobDmgTier);
        super.setSurvivalTier(mapMobDmgTier);
        super.setTacticTier(mapMobDmgTier);
        this.activatedByHero = activatedByHero;
        this.lessBright = lessBright;
        this.colLayer = 64;
    }

    public override function onOutOfGameChange(): Void {
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        switch (x) {
            case 50, 89, 90:
            default:
                super.setAffectS(x, sec, val, ignoreResist);
        }
    }

    public function getSkillId(): String {
        return "Explode";
    }

    public override function init(): Void {
        var explosionInfPower2: Float;
        var value: Float;
        var propsPower3: Float;
        var value2: Float;
        super.init();
        var mobInfo: Rows.MobRow = Data.mob.byId.get("ExplosiveBarrel");
        this.explosionInf = null;
        for (skill in mobInfo.skill) {
            if (skill.id == this.getSkillId()) {
                this.explosionInf = skill;
            }
        }
        if (this.explosionInf == null) {
            throw "ExplosiveBarrel: skill not found \"" + this.getSkillId() + "\"";
        }
        if (!this.durationOverriden) {
            this.duration = cast(this.explosionInf.props.duration, Float);
        }
        if (this.activatedByHero) {
            explosionInfPower2 = 0.0;
        } else {
            var explosionInfPower: Dynamic = this.explosionInf.power;
            var rand: libs.Rand = null;
            var flag: Bool = false;
            if (explosionInfPower == null) {
                explosionInfPower2 = 0.0;
            } else {
                var typeof2: Type.ValueType = Type.typeof(explosionInfPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        explosionInfPower2 = cast(explosionInfPower, Float);
                    case TBool:
                        explosionInfPower2 = (cast(explosionInfPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var26):
                        if (var26 != hl.types.ArrayBase) {
                            if (var26 != String) {
                                explosionInfPower2 = 0.0;
                            } else {
                                var explosionInfPower3: String = (explosionInfPower == null ? null : Std.string(explosionInfPower));
                                explosionInfPower2 = cast(Std.parseInt("0x" + explosionInfPower3.substr(1, 999)), Int);
                            }
                        } else {
                            var explosionInfPower4: Array<Float> = explosionInfPower;
                            if (explosionInfPower4.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    explosionInfPower2 = explosionInfPower4[0];
                                } else {
                                    var explosionInfPower5: Float = explosionInfPower4[0];
                                    if (rand == null) {
                                        value = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        value = 0.9 + rand.rand() * 0.20000000000000007;
                                    }
                                    var value3: Float = explosionInfPower5 * value;
                                    var value4: Float = (Type.typeof(explosionInfPower4[0]) == Type.ValueType.TInt ? Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) : value3);
                                    explosionInfPower2 = value4;
                                }
                            } else {
                                if (flag) {
                                    explosionInfPower2 = (explosionInfPower4[0] + explosionInfPower4[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var explosionInfPower6: Float = explosionInfPower4[0];
                                        var explosionInfPower7: Float = explosionInfPower4[1];
                                        explosionInfPower2 = explosionInfPower6 + Math.random() * (explosionInfPower7 - explosionInfPower6);
                                    } else {
                                        var explosionInfPower8: Float = explosionInfPower4[0];
                                        explosionInfPower2 = explosionInfPower8 + rand.rand() * (explosionInfPower4[1] - explosionInfPower8);
                                    }
                                }
                            }
                        }
                    default:
                        explosionInfPower2 = 0.0;
                }
            }
        }
        this.damage = explosionInfPower2;
        if (this.activatedByHero) {
            var propsPower: Dynamic = this.explosionInf.props.power2;
            var rand2: libs.Rand = null;
            var flag2: Bool = false;
            if (propsPower == null) {
                propsPower3 = 0.0;
            } else {
                var typeof3: Type.ValueType = Type.typeof(propsPower);
                switch (typeof3) {
                    case TInt, TFloat:
                        propsPower3 = cast(propsPower, Float);
                    case TBool:
                        propsPower3 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var193):
                        if (var193 != hl.types.ArrayBase) {
                            if (var193 != String) {
                                propsPower3 = 0.0;
                            } else {
                                var propsPower4: String = (propsPower == null ? null : Std.string(propsPower));
                                propsPower3 = cast(Std.parseInt("0x" + propsPower4.substr(1, 999)), Int);
                            }
                        } else {
                            var propsPower5: Array<Float> = propsPower;
                            if (propsPower5.length == 1) {
                                if (flag2 || Cdb.NO_RANDOM) {
                                    propsPower3 = propsPower5[0];
                                } else {
                                    var propsPower6: Float = propsPower5[0];
                                    if (rand2 == null) {
                                        value2 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        value2 = 0.9 + rand2.rand() * 0.20000000000000007;
                                    }
                                    var value5: Float = propsPower6 * value2;
                                    var value6: Float = (Type.typeof(propsPower5[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                    propsPower3 = value6;
                                }
                            } else {
                                if (flag2) {
                                    propsPower3 = (propsPower5[0] + propsPower5[1]) * 0.5;
                                } else {
                                    if (rand2 == null) {
                                        var propsPower7: Float = propsPower5[0];
                                        var propsPower8: Float = propsPower5[1];
                                        propsPower3 = propsPower7 + Math.random() * (propsPower8 - propsPower7);
                                    } else {
                                        var propsPower9: Float = propsPower5[0];
                                        propsPower3 = propsPower9 + rand2.rand() * (propsPower5[1] - propsPower9);
                                    }
                                }
                            }
                        }
                    default:
                        propsPower3 = 0.0;
                }
            }
        } else {
            propsPower3 = 0.0;
        }
        this.mobDamage = propsPower3;
        this.range = this.explosionInf.radius;
        this.breachBonus = this.explosionInf.breachResistance;
        this.forceX = cast(this.explosionInf.props.x, Float);
        this.forceY = cast(this.explosionInf.props.y, Float);
        this.rotationSpeed = Math.PI * cast(this.explosionInf.props.ang, Float);
        this.minTimeAfterHit = cast(this.explosionInf.props.triggerDelay, Float);
        this.minTimeAfterWallBounce = cast(this.explosionInf.props.triggerDelay2, Float);
        this.sfx = hxd.Res.load(this.explosionInf.sfxRelease).toSound();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "explosiveBarrel", 0.5, 0.5, Const.DP_ROOM_FRONT, null, null, null);
        var mobInfo: Rows.MobRow = Data.mob.byId.get("ExplosiveBarrel");
        super.setGlowColor(this.activatedByHero ? cast(mobInfo.flesh1, Int) : cast(mobInfo.glowInnerColor, Int), this.activatedByHero ? mobInfo.flesh2 : mobInfo.glowOuterColor, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.bouncing) {
            var spr: HSprite = this.spr;
            spr.rotation += this.dir * this.rotationSpeed;
        }
        var elapsedTimeOnFrame: Float = 0.03333333333333333;
        if (this.activated) {
            this.elapsedTime += elapsedTimeOnFrame;
            if (this.elapsedTime >= this.duration) {
                this.activated = false;
                this.explode();
            }
        }
        if (this.isOutOfGame) {
            this.outOfGameElapsedTime += elapsedTimeOnFrame;
        } else {
            if (this.outOfGameElapsedTime > 0.0) {
                this.outOfGameElapsedTime = 0.0;
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        var y: Float = spr.y - Math.round(14.399999999999999);
        spr.y = y;
        var t: Float = this.elapsedTime / this.duration;
        if (this.activated) {
            var d: Float = 0.5 * (1.0 - t);
            if (!this.cd.hasSetF("activeBlink", d * this.cd.baseFps, false)) {
                super.colorBlink(16711680, 0.5, 0.15);
            }
        }
        if (this.isOutOfGame && this.outOfGameLifeDuration < this.outOfGameElapsedTime) {
            super.destroy();
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.hasTag(19)) {
            this.explode();
            return;
        }
        if (a.hasTag(12) || a.hasTag(18) || a.hasTag(0)) {
            return;
        }
        var trueSource: Entity;
        if ((a.carrier != null ? a.carrier : a.source) != null && Std.is((a.carrier != null ? a.carrier : a.source), en.Bullet)) {
            trueSource = (cast (a.carrier != null ? a.carrier : a.source) : en.Bullet).parent;
        } else {
            trueSource = a.source;
        }
        if (!this.activated) {
            this.activate();
        } else {
            if (trueSource != null && (trueSource._team == this._level.teamHero) == this.activatedByHero && trueSource._team != this._level.teamMob) {
                return;
            }
        }
        var aSource: Entity = a.source;
        var dir: Int = (aSource == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aSource.cx + aSource.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (-dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        flag = !flag;
        this.bounce(flag);
        if (a.source != null && Std.is(a.source, en.inter.ExplosiveBarrel)) {
            this.setActivatedByHero((cast a.source : en.inter.ExplosiveBarrel).activatedByHero);
        } else {
            this.setActivatedByHero(a.source != null && a.source._team == this._level.teamHero || a.carrier != null && (a.carrier != null ? a.carrier : a.source)._team == this._level.teamHero);
        }
        this.addDelayIfNeeded(this.minTimeAfterHit);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        if (this.bouncing) {
            this.bounce();
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.activatedByHero && this._level.teamHero.opposingTeams.indexOf(e._team, null) == -1) {
            return;
        }
        if (!this.activatedByHero && this._level.teamMob.opposingTeams.indexOf(e._team, null) == -1) {
            return;
        }
        if (this.activated && this.bouncing && e._targetable && super.isOpponent(e)) {
            if (Std.is(e, en.Hero)) {
                var hero: en.Hero;
                hero = (cast e : en.Hero);
                if (hero.isDodgingWithoutParry()) {
                    return;
                }
                var atk: tool.atk.AttackData;
                atk = tool.atk.AttackUtils.createFromMob(this, 1, 1);
                atk.addTag(10);
                tool.atk.AttackUtils.hit(atk, e);
                if (atk.isBlocked() || hero.get_isRollParry()) {
                    var dir: Int;
                    dir = (e.dir >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != dir) {
                        this.onDirChange(dir);
                    }
                    @:bypassAccessor this.dir = dir;
                    this.setActivatedByHero(true);
                    this.bounce(true);
                    return;
                }
            }
            if (e.affects[3].length > 0) {
                return;
            }
            if (Std.is(e, en.inter.Door)) {
                var door: en.inter.Door;
                door = (cast e : en.inter.Door);
                if (!door._closed || !door._breakable) {
                    return;
                }
            }
            if (Std.is(e, en.inter.ExplosiveBarrel)) {
                var other: en.inter.ExplosiveBarrel;
                other = (cast e : en.inter.ExplosiveBarrel);
                if (other.activatedByHero) {
                    this.setActivatedByHero(true);
                } else {
                    if (this.activatedByHero) {
                        other.setActivatedByHero(true);
                    }
                }
            }
            if (!this.haveExploded) {
                this.explode();
            }
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.bouncing) {
            var dir: Int = (-wDir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
            this.bounce(true);
        }
    }

    public function createAttack(target: Entity, dmg: Float): tool.atk.AttackData {
        if (this.activatedByHero) {
            return tool.atk.AttackUtils.createFromHero(this, dmg, null);
        }
        return tool.atk.AttackUtils.createFromMob(this, dmg, null);
    }

    public function explode(): Void {
        super.destroy();
        this.haveExploded = true;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        th.filterByGrenadeDistance(this.range * (this.activatedByHero ? 1.0 : 0.9), null);
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        var targets: Array<Entity> = entitys;
        var entitys2: Array<Entity> = ([] : Array<Entity>);
        for (target in targets) {
            if (Std.is(target, en.inter.ExplosiveBarrel)) {
                entitys2.push(target);
            }
        }
        var explosiveBarrels: Array<en.inter.ExplosiveBarrel> = ([] : Array<en.inter.ExplosiveBarrel>);
        for (entity2 in entitys2) {
            explosiveBarrels.push((cast entity2 : en.inter.ExplosiveBarrel));
        }
        var others: Array<en.inter.ExplosiveBarrel> = explosiveBarrels;
        if (!this.activatedByHero) {
            for (other in others) {
                if (other.activatedByHero) {
                    for (oth in others) {
                        oth.setActivatedByHero(true);
                    }
                    this.setActivatedByHero(true);
                    break;
                }
            }
        } else {
            for (oth in others) {
                oth.setActivatedByHero(true);
            }
        }
        var touchedWall: Bool = false;
        var atk: tool.atk.AttackData;
        for (e in targets) {
            var ratio: Float;
            ratio = this.getIntensityFromDist(e, this.range);
            var dmg: Float;
            dmg = ratio;
            if (e._team == this._level.teamHero) {
                dmg = ratio * this.damage;
            } else {
                if (e._team == this._level.teamMob) {
                    dmg = ratio * this.mobDamage;
                } else {
                    dmg = ratio * Math.max(this.damage, this.mobDamage);
                }
            }
            if (dmg == 0.0) {
                continue;
            }
            atk = this.createAttack(e, dmg);
            atk.addTag(14);
            atk.breachBonus = this.breachBonus;
            atk.addTag(19);
            atk.addTag(21);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var value: Float;
                    value = (this.cx + this.xr) * 24.0;
                    var value2: Float;
                    value2 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value3: Float;
                    value3 = (e.cx + e.xr) * 24.0;
                    var value4: Float;
                    value4 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    dist = Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4));
                }
                e.bump((ratio * cast(this.explosionInf.props.bump, Float) * ((e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0) / dist), (ratio * cast(this.explosionInf.props.bump, Float) * ((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) / dist), null);
                if (Std.is(e, en.Hero) && e.collisionMode == CollisionMode.Ladder) {
                    (cast e : en.Hero).stopClimbing();
                }
                if (!touchedWall && Std.is(e, en.inter.BreakableWall)) {
                    touchedWall = true;
                }
            }
        }
        for (entity in this._level.listCurrentQuadElements) {
            var value5: Float;
            if (entity == null) {
                value5 = 99999.0;
            } else {
                var value6: Float;
                if (entity == null) {
                    value6 = 99999.0;
                } else {
                    var value7: Float;
                    value7 = this.cx + this.xr - (entity.cx + entity.xr);
                    var value8: Float;
                    value8 = this.cy + this.yr - 0.020833333333333332 * this.hei - (entity.cy + entity.yr - 0.020833333333333332 * entity.hei);
                    value6 = value7 * value7 + value8 * value8;
                }
                value5 = Math.sqrt(value6);
            }
            if (value5 < this.range) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                tool.atk.AttackUtils.createFromHeroAndHit(this._level.game.hero, 1, Std.int((gameHero.brutalityTier + gameHero.survivalTier + gameHero.tacticTier) / 3.0), entity);
            }
        }
        this._level.lAudio.playEventAt(this.sfx, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var viewport: Viewport = this._level.viewport;
        var padding: Int = 100;
        var value9: Float = (this.cx + this.xr) * 24.0 - viewport.x;
        var flag: Bool;
        if ((value9 < 0.0 ? -value9 : value9) <= ((viewport.wid >> 1) + padding : Float)) {
            var value10: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport.y;
            flag = (value10 < 0.0 ? -value10 : value10) <= ((viewport.hei >> 1) + padding : Float);
        } else {
            flag = false;
        }
        if (flag) {
            var shakeForce: Float = (touchedWall ? 0.8 : 0.4);
            this._level.viewport.shakeS(shakeForce, shakeForce, 1.0);
            var value11: Null<Float> = (this.lessBright ? 0.05 : 0.3);
            var value12: Null<Float> = 0.05;
            if (value12 == null) {
                value12 = 0.1;
            }
            if (value11 == null) {
                value11 = 0.35;
            }
            this._level.fx.customMask(7625956, cast(value11, Float), 0.04, cast(value12, Float), cast(value12, Float) * 1.5, null);
            Boot.ME.slowMo(0.05, 0.0, true, null);
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0, ((this.cy + this.yr) * 24.0 - this.hei * 0.5), 7625956, 600.0, ((this.lessBright ? 0.5 : 2.5)), 1.5, null);
            this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.range * 24.0, 300543, 4871097, true, 0.3);
        }
    }

    public function getIntensityFromDist(target: Entity, maxRangeCase: Float): Float {
        var fullDist: Int = 2;
        var value: Float;
        if (target == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (target == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                value3 = this.cx + this.xr - (target.cx + target.xr);
                var value4: Float;
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var dc: Float = value - target.radius / 24.0;
        if (fullDist >= dc) {
            return 1.0;
        }
        return 0.6 + 0.4 * (1.0 - (dc - fullDist) / (maxRangeCase - fullDist));
    }

    public function bounce(isWall: Bool = false, triggerDelay: Bool = true): Void {
        this.bouncing = true;
        this.bumpResistance = 0.0;
        this.bdx = this.bdy = 0.0;
        super.bump(this.dir * this.forceX, -(isWall ? 0.5 : 1.0) * this.forceY, null);
        var fx2: Fx = this._level.fx;
        fx2.wood((this.cx + this.xr) * 24.0, (isWall ? (this.cx + this.xr) * 24.0 - this.dir * this.radius : (this.cy + this.yr) * 24.0), 3, (isWall ? this.dir : null));
        if (isWall && triggerDelay) {
            this.addDelayIfNeeded(super.getDiminishingFactor(61, 1, 5, null) * this.minTimeAfterWallBounce);
        }
    }

    public function activate(): Void {
        this.activated = true;
        this.elapsedTime = 0.0;
    }

    public function setActivatedByHero(byHero: Bool): Void {
        if (this.activatedByHero == byHero) {
            return;
        }
        this.activatedByHero = byHero;
        this.radius = (this.activatedByHero ? 1.2 : 1.0) * 24.0;
        var explosionInfPower2: Float;
        if (this.activatedByHero) {
            explosionInfPower2 = 0.0;
        } else {
            var explosionInfPower: Dynamic = this.explosionInf.power;
            var rangeRng: libs.Rand = null;
            var rangeDeterministic: Bool = false;
            if (explosionInfPower == null) {
                explosionInfPower2 = 0.0;
            } else {
                var typeof2: Type.ValueType;
                typeof2 = Type.typeof(explosionInfPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        explosionInfPower2 = cast(explosionInfPower, Float);
                    case TBool:
                        explosionInfPower2 = (cast(explosionInfPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var15):
                        if (var15 != hl.types.ArrayBase) {
                            if (var15 != String) {
                                explosionInfPower2 = 0.0;
                            } else {
                                var explosionInfPower3: String;
                                if (explosionInfPower == null) {
                                    explosionInfPower3 = null;
                                } else {
                                    explosionInfPower3 = Std.string(explosionInfPower);
                                }
                                explosionInfPower2 = cast(Std.parseInt("0x" + explosionInfPower3.substr(1, 999)), Int);
                            }
                        } else {
                            var explosionInfPower4: Array<Float>;
                            explosionInfPower4 = explosionInfPower;
                            if (explosionInfPower4.length == 1) {
                                if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                    var explosionInfPower5: Float;
                                    explosionInfPower5 = explosionInfPower4[0];
                                    var value: Float;
                                    if (rangeRng == null) {
                                        value = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float;
                                        seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                        rangeRng.seed = seed;
                                        value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value2: Float;
                                    value2 = explosionInfPower5 * value;
                                    var value3: Float;
                                    if (Type.typeof(explosionInfPower4[0]) == Type.ValueType.TInt) {
                                        value3 = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
                                    } else {
                                        value3 = value2;
                                    }
                                    explosionInfPower2 = value3;
                                } else {
                                    explosionInfPower2 = explosionInfPower4[0];
                                }
                            } else {
                                if (rangeDeterministic) {
                                    explosionInfPower2 = (explosionInfPower4[0] + explosionInfPower4[1]) * 0.5;
                                } else {
                                    if (rangeRng == null) {
                                        var explosionInfPower6: Float;
                                        explosionInfPower6 = explosionInfPower4[0];
                                        var rangeUpper: Float = explosionInfPower4[1];
                                        explosionInfPower2 = explosionInfPower6 + Math.random() * (rangeUpper - explosionInfPower6);
                                    } else {
                                        var explosionInfPower7: Float;
                                        explosionInfPower7 = explosionInfPower4[0];
                                        var seed2: Float;
                                        seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                        rangeRng.seed = seed2;
                                        explosionInfPower2 = explosionInfPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (explosionInfPower4[1] - explosionInfPower7);
                                    }
                                }
                            }
                        }
                    default:
                        explosionInfPower2 = 0.0;
                }
            }
        }
        this.damage = explosionInfPower2;
        var propsPower3: Float;
        if (this.activatedByHero) {
            var propsPower: Dynamic = this.explosionInf.props.power2;
            var rangeRng2: libs.Rand = null;
            var rangeDeterministic2: Bool = false;
            if (propsPower == null) {
                propsPower3 = 0.0;
            } else {
                var typeof3: Type.ValueType;
                typeof3 = Type.typeof(propsPower);
                switch (typeof3) {
                    case TInt, TFloat:
                        propsPower3 = cast(propsPower, Float);
                    case TBool:
                        propsPower3 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var175):
                        if (var175 != hl.types.ArrayBase) {
                            if (var175 != String) {
                                propsPower3 = 0.0;
                            } else {
                                var propsPower4: String;
                                if (propsPower == null) {
                                    propsPower4 = null;
                                } else {
                                    propsPower4 = Std.string(propsPower);
                                }
                                propsPower3 = cast(Std.parseInt("0x" + propsPower4.substr(1, 999)), Int);
                            }
                        } else {
                            var propsPower5: Array<Float>;
                            propsPower5 = propsPower;
                            if (propsPower5.length == 1) {
                                if (!rangeDeterministic2 && !Cdb.NO_RANDOM) {
                                    var propsPower6: Float;
                                    propsPower6 = propsPower5[0];
                                    var value4: Float;
                                    if (rangeRng2 == null) {
                                        value4 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed3: Float;
                                        seed3 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                        rangeRng2.seed = seed3;
                                        value4 = 0.9 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value5: Float;
                                    value5 = propsPower6 * value4;
                                    var value6: Float;
                                    if (Type.typeof(propsPower5[0]) == Type.ValueType.TInt) {
                                        value6 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
                                    } else {
                                        value6 = value5;
                                    }
                                    propsPower3 = value6;
                                } else {
                                    propsPower3 = propsPower5[0];
                                }
                            } else {
                                if (rangeDeterministic2) {
                                    propsPower3 = (propsPower5[0] + propsPower5[1]) * 0.5;
                                } else {
                                    if (rangeRng2 == null) {
                                        var propsPower7: Float;
                                        propsPower7 = propsPower5[0];
                                        var rangeUpper2: Float = propsPower5[1];
                                        propsPower3 = propsPower7 + Math.random() * (rangeUpper2 - propsPower7);
                                    } else {
                                        var propsPower8: Float;
                                        propsPower8 = propsPower5[0];
                                        var seed4: Float;
                                        seed4 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                        rangeRng2.seed = seed4;
                                        propsPower3 = propsPower8 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower5[1] - propsPower8);
                                    }
                                }
                            }
                        }
                    default:
                        propsPower3 = 0.0;
                }
            }
        } else {
            propsPower3 = 0.0;
        }
        this.mobDamage = propsPower3;
        var mobInfo: Rows.MobRow = Data.mob.byId.get("ExplosiveBarrel");
        var flesh: Int;
        if (this.activatedByHero) {
            flesh = cast(mobInfo.flesh1, Int);
        } else {
            flesh = cast(mobInfo.glowInnerColor, Int);
        }
        var flesh2: Null<Int>;
        if (this.activatedByHero) {
            flesh2 = mobInfo.flesh2;
        } else {
            flesh2 = mobInfo.glowOuterColor;
        }
        super.setGlowColor(flesh, flesh2, null, null);
    }

    public function addDelayIfNeeded(delay: Float): Void {
        this.elapsedTime = Math.min(this.elapsedTime, this.duration - delay);
    }

    public function canBeGrabbedByHomunculus(): Bool {
        return true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ExplosiveBarrel.__eclids;
    }
}
