// This file has been completely decompiled.
package en.inter;

import level.LevelAudio.Event;
import level.LevelMap;

class Magnet extends en.Interactive {
    public static var __eclids: Array<Int> = [12610, 47977, 38538];

    public var infos: Rows.ItemRow2;
    @:s public var item: tool.InventItem;

    public function new(lvl: pr.Level, x: Int, y: Int, radius: Float, tier: Int, i: tool.InventItem) {
        super(lvl, x, y);
        this.item = i;
        super.setBrutalityTier(tier);
        super.setSurvivalTier(tier);
        super.setTacticTier(tier);
        super.set_team(this._level.teamHero);
        this.radius = radius;
        this.hei = 60.0;
        super.set_targetable(false);
        super.disableAllPhysics();
    }

    public override function init(): Void {
        super.init();
        this.infos = Data.item.byId.get("MagnetGrenade");
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(132120576, cast(this.infos.props.duration, Float) * this.cd.baseFps, false);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_grenade_gravityloop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.06 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(-1866465280)) {
            flag = true;
        } else {
            var ffloor: Float = Math.ffloor(value * 1000.0);
            ffloor /= 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(-1866465280);
            if (get2 == null || !(ffloor < get2.frames) || !false) {
                if (ffloor <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = ffloor;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(-1866465280, ffloor);
                        cd2.fastCheck.set(-1866465280, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            flag = false;
        }
        if (!flag) {
            this._level.fx.electricBall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10.8, 5429502, 5329407);
            var flag2: Bool;
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            flag2 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                var lmap2: LevelMap = (this._level == null ? null : this._level.map);
                                var cx2: Int = this.cx;
                                var cy2: Int = this.cy;
                                flag2 = cx2 >= 0 && cx2 < lmap2.wid && cy2 >= 0 && cy2 < lmap2.hei && lmap2.collisions[cx2 + cy2 * lmap2.wid] & 512 != 0;
                            } else {
                                flag2 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var lmap3: LevelMap = (this._level == null ? null : this._level.map);
                            var cx3: Int = this.cx;
                            var cy3: Int = this.cy;
                            flag2 = cx3 >= 0 && cx3 < lmap3.wid && cy3 >= 0 && cy3 < lmap3.hei && lmap3.collisions[cx3 + cy3 * lmap3.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            if (flag2) {
                this._level.fx.electricGround((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 6245072);
            }
        }
        if (!this.cd._hasSetS(-1864368128, 0.06, false)) {
            this._level.fx.magnetArea((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 5329407);
        }
    }

    public function magnetAll(all: Array<Entity>, pow_: Float): Void {
        for (e in all) {
            if (Std.is(e, en.Mob) && e._team != this._level.teamMob) {
                continue;
            }
            var flag: Bool;
            if (e.canBeHitBy(this)) {
                var value: Float;
                if (e == null) {
                    value = 99999.0;
                } else {
                    var x1: Float = (this.cx + this.xr) * 24.0;
                    var y1: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var x2: Float = (e.cx + e.xr) * 24.0;
                    var y2: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    value = Math.sqrt((x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2));
                }
                flag = value <= this.radius;
            } else {
                flag = false;
            }
            if (flag) {
                var p: Float;
                p = pow_ * (0.7 / e.frict);
                var a: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((e.cy + e.yr) * 24.0 - e.hei * 0.5), (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0);
                var is2: Bool;
                is2 = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (is2) {
                    var value2: Float;
                    value2 = Math.cos(a) * p;
                    e.bump(value2, 0.0, null);
                } else {
                    var value3: Float;
                    value3 = Math.cos(a) * p;
                    var value4: Float;
                    value4 = Math.sin(a) * p;
                    e.bump(value3, value4, null);
                }
                is2 = Std.is(e, en.Grenade);
                if (is2 && !Std.is(e, en.gr.RepeledGrenade) && e._team == this._level.teamMob) {
                    var tier: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
                    for (g in (cast e : en.Grenade).counter(this.item, Std.int(tier), false)) {
                        g.cancelVelocities();
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(132120576)) {
            this.explode();
            super.destroy();
        }
        var magnetPower: Dynamic = this.infos.props.power;
        this.magnetAll(pr.Level.inlineL41(this._level.entitiesByClass, 27931), cast(magnetPower, Float));
        this.magnetAll(pr.Level.inlineL41(this._level.entitiesByClass, 32068), 0.33 * cast(magnetPower, Float));
        this.magnetAll(pr.Level.inlineL41(this._level.entitiesByClass, 35645), cast(magnetPower, Float));
    }

    public function explode(): Void {
        var range: Null<Float> = this.infos.props.range;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        th.filterByGrenadeDistance(cast(range, Float), null);
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        var targets: Array<Entity> = entitys;
        for (e in targets) {
            var infosProps: Rows.ItemRowProps;
            infosProps = this.infos.props;
            var power: Dynamic;
            power = infosProps.power2;
            var a: tool.atk.AttackData;
            a = tool.atk.AttackUtils.createFromHeroItem(this, this.item, infosProps.power2);
            a.setTag(14, this.item.hasTag("Ranged"));
            a.setTag(24, true);
            tool.atk.AttackUtils.hit(a, e);
            if (a.isSuccess() && this._level.game.hero != null) {
                var dotDmg: Float;
                dotDmg = this._level.game.hero.getDoTValue(this.item, this.infos.props.dps, e, null);
                e.setAffectS(91, cast(this.infos.props.duration2, Float), dotDmg, null);
            }
        }
        this._level.fx.elecNova((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * cast(range, Float));
        var value: Null<Float> = 0.2;
        var value2: Null<Float> = 0.1;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(5429502, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 3158271, 24.0 * cast(range, Float), 0.8, cast 2, null);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/env/explode.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.onExplode();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Magnet.__eclids;
    }

    public dynamic function onExplode(): Void {
    }
}
