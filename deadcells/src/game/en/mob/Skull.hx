// This file has been completely decompiled.
package en.mob;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;

class Skull extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Skull {
        var e: en.mob.Skull = new en.mob.Skull(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [46437, 32068, 38538];

    public var wallSkill: Rows.MobSkillRow;
    public var ceilY: Float = -1.0;
    public var groundY: Float = -1.0;
    public var floatLineY: Float;
    public var moveDir: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Skull", dmgTier, lifeTier);
        this.floatLineY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this.radius = 16.799999999999997;
        this.hei = 0.0;
        super.disableAllPhysics(true);
        super.disableRepellingForS(99999.0, true);
        this.frict = 0.87;
        var cd1: tool.Cooldown = this.cd;
        cd1._setF(127926272, 1.3 * this.cd.baseFps, false);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(130023424, this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        var cd4: tool.Cooldown = this.cd;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        cd3._setF(132120576, cast(this._infos.props.duration, Float) * cd4.baseFps, false);
        var cd5: tool.Cooldown = this.cd;
        var cd6: tool.Cooldown = this.cd;
        cd5._setF(134217728, cast(super.getOldSkillInfos("wall").props.triggerDelay, Float) * cd6.baseFps, false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "skullIdle", 0.5, 0.5, Const.DP_FOREGROUND, true, null, null);
        this.spr.get_anim().registerStateAnim("skullIdle", 0, null, null);
        super.set_easeSpritePos(true);
    }

    public override function init(): Void {
        super.init();
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        var e: Event = audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/enm/enm_deathmage_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.wallSkill = super.getOldSkillInfos("wall");
    }

    public override function inDetectArea(e: Entity): Bool {
        return false;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.dmgType == DamageType.Physical) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(2143289344, 0.12 * this.cd.baseFps, false);
        }
        if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
            var r: Float = super.getDiminishingFactor(56, 1, 4, null);
            super.lockAiS(this.wallSkill.lockAiAfter * r);
            if (r > 0.0) {
                super.cancelVelocities();
            }
            var dirSourceToTarget: Int = a.dirSourceToTarget();
            var value: Float = Math.random() * 0.1;
            super.bump(dirSourceToTarget * (0.1 + value), 0.05 + Math.random() * 0.03, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var x: Float = spr2.x + Math.cos(pr.Game.ME.ftime * 0.052 + this.__uid) * 2.0;
        spr2.x = x;
        var spr3: HSprite = this.spr;
        var y: Float = spr3.y + Math.sin(pr.Game.ME.ftime * 0.03 + this.__uid) * 3.0;
        spr3.y = y;
        if (!this.cd.fastCheck.exists(2145386496)) {
            var cd2: tool.Cooldown = this.cd;
            var checkedCooldown = this.cd;
            cd2._setF(2145386496, (0.4 + Math.random() * 1.1) * checkedCooldown.baseFps, false);
            var play: AnimManager = this.spr.get_anim().play("skullBite", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = 0.4;
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var value: Float = 0.06 * this.cd.baseFps;
        var flag: Bool;
        if (cd3.fastCheck.exists(377487360)) {
            flag = true;
        } else {
            cd3._setF(377487360, value, false);
            flag = false;
        }
        if (!flag && !ui.Console.ME.flags.exists("test")) {
            this._level.fx.skullTail(this, (this.sprScaleX + this.sprScaleY) * 0.5);
        }
        if (!this.cd._hasSetF(-2147483648, 0.03 * this.cd.baseFps, false)) {
            var c1: Int = (this.cd.fastCheck.exists(2143289344) ? 782331 : 16757504);
            var c2: Int = (this.cd.fastCheck.exists(2143289344) ? 1597137 : 14956121);
            if (this.groundY >= 0.0) {
                this._level.fx.lightningWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0, this.groundY, this.dx * 24.0, 0.0, c1, c2, null, null);
                var fx2: Fx;
                fx2 = this._level.fx;
                var value2: Float;
                value2 = this.cx + this.xr;
                var groundY2: Float;
                groundY2 = this.groundY;
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = Std.int(this.groundY / 24.0);
                fx2.lightningWallBase(value2 * 24.0, groundY2, c1, c2, levelMap.hasColl(cx2, n));
            }
            if (this.ceilY >= 0.0) {
                this._level.fx.lightningWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0, this.ceilY, this.dx * 24.0, 0.0, c1, c2, null, null);
                var fx3: Fx;
                fx3 = this._level.fx;
                var value3: Float;
                value3 = this.cx + this.xr;
                var ceilY2: Float;
                ceilY2 = this.ceilY;
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int;
                cx3 = this.cx;
                var n2: Int;
                n2 = Std.int((this.ceilY - 1.0) / 24.0);
                fx3.lightningWallBase(value3 * 24.0, ceilY2, c1, c2, levelMap2.hasColl(cx3, n2));
            }
        }
        if (this.cd.fastCheck.exists(134217728)) {
            this._level.fx.chargeCircleToDot((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 36.0, 1.0 - this.cd._getRatio(134217728), 15620369, null);
        }
    }

    public function wallHit(e: Entity): Void {
        if (!e.cd._hasSetF(-2145386496, this.wallSkill.coolDown * e.cd.baseFps, false)) {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.wallSkill.power, null);
            a.addTag(9);
            tool.atk.AttackUtils.hit(a, e);
        }
        if (!Std.is(e, en.Hero) || !this._level.game.hasCinematic()) {
            e.bump(cast(this.wallSkill.props.bump, Float) * this.dir, 0.0, null);
            e.setAffectS(8, cast(this.wallSkill.props.stunTime, Float));
        }
    }

    public override function behaviourAi(): Void {
    }

    public override function fixedUpdate(): Void {
        var dir: Int = (this.moveDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        super.fixedUpdate();
        if (!super.aiLocked() && !super.moveBlocked()) {
            this.dx += this.dir * (({ if (this._infos == null) { this._infos = Data.mob.byId.get(this.type); } this._infos; }).props.maxSpeed - (({ if (this._infos == null) { this._infos = Data.mob.byId.get(this.type); } this._infos; }).props.maxSpeed - ({ if (this._infos == null) { this._infos = Data.mob.byId.get(this.type); } this._infos; }).props.minSpeed) * this.cd._getRatio(127926272)) * super.getMoveSpeedMul();
            var s: Float = 0.04 * super.getMoveSpeedMul();
            if ((this.cy + this.yr) * 24.0 - this.hei * 0.5 > this.floatLineY + 5.0) {
                this.dy -= s;
            } else {
                if ((this.cy + this.yr) * 24.0 - this.hei * 0.5 < this.floatLineY - 5.0) {
                    this.dy += s;
                }
            }
        }
        var levelMap: LevelMap;
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        if (levelMap.hasColl(this.cx, this.cy)) {
            this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 16757504, 15812366);
            super.destroy();
        }
        this.groundY = this.ceilY = -1.0;
        if (!this.cd.fastCheck.exists(134217728)) {
            var levelMap2: LevelMap;
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            if (!(levelMap2.hasColl(this.cx, this.cy)) && super.distToCeilCase(null) <= cast(this.wallSkill.props.distance, Float)) {
                var levelMap3: LevelMap;
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                this.ceilY = levelMap3.getCeilY(this.cx, this.cy, null, null) * 24;
            } else {
                this.ceilY = (this.cy + this.yr) * 24.0 - cast(this.wallSkill.props.distance, Float) * 24.0;
            }
            var levelMap4: LevelMap;
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (!(levelMap4.hasColl(this.cx, this.cy)) && super.distToGroundCase() <= cast(this.wallSkill.props.distance, Float)) {
                var levelMap5: LevelMap;
                if (this._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = this._level.map;
                }
                this.groundY = (levelMap5.getGroundY(this.cx, this.cy) + 1) * 24;
            } else {
                this.groundY = (this.cy + this.yr) * 24.0 + cast(this.wallSkill.props.distance, Float) * 24.0;
            }
        }
        var flag: Bool;
        if (!this.cd.fastCheck.exists(134217728)) {
            var levelMap6: LevelMap;
            if (this._level == null) {
                levelMap6 = null;
            } else {
                levelMap6 = this._level.map;
            }
            flag = !(levelMap6.hasColl(this.cx, this.cy));
        } else {
            flag = false;
        }
        if (flag) {
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity;
                e2 = e.next();
                if (e2.cx != this.cx) {
                    continue;
                }
                if (e2.affects[3].length > 0) {
                    continue;
                }
                if (this.ceilY >= 0.0 && (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 >= this.ceilY && (this.cy + this.yr) * 24.0 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5) {
                    this.wallHit(e2);
                }
                if (this.groundY >= 0.0 && (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 >= this.get_headY() && this.groundY >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5) {
                    this.wallHit(e2);
                }
            }
        }
        if (!this.cd.fastCheck.exists(132120576)) {
            this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 16757504, 15812366);
            super.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Skull.__eclids;
    }
}
