// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;

class HeavyAxe extends tool.Cooldown.Weapon {
    public var shouldCrit: Bool;
    public var touchGroundSfx: hxd.res.Sound;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.shouldCrit = false;
        super(o, i);
        this.touchGroundSfx = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_metal_hit_floor.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function set_cycle(v: Int): Int {
        if (this.item.hasAffix("LastCycleSpam")) {
            var cycle: Int = this.skills.length - 1;
            this._cycle = cycle;
            return cycle;
        }
        if (v == 0) {
            this.shouldCrit = false;
            super.stopCritFeedback();
        }
        return super.set_cycle(v);
    }

    public override function incrementCycle(): Void {
        var self = this;
        if (!super.isLastCycle()) {
            self.set_cycle(self.get_cycle() + 1);
        }
        if (super.isLastCycle() && !this.shouldCrit) {
            this.shouldCrit = true;
            super.setCritFeedback(cast 99999);
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var anyHit: Bool = false;
        var owner: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        if (anyHit) {
            Boot.ME.slowMo(cast(super.get_curSkillInf().props.duration, Float), cast(super.get_curSkillInf().props.duration2, Float), null, null);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.addTag(22);
        atk.setTag(2, super.get_curSkillInf().canCrit && this.shouldCrit);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var props2: Rows.StrikeRowProps = super.get_curSkillInf().props;
            if (props2.bump != null) {
                e.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir, 0.0, null);
            }
            if (Std.is(e, en.Mob)) {
                this.owner._level.fx.critical(atk, e);
                this.owner._level.fx.critical(atk, e);
            }
        } else {
            if (atk.hitResult == HitResult.Block) {
                if (e.affects[28].length <= 0) {
                    var props3: Rows.StrikeRowProps;
                    props3 = super.get_curSkillInf().props;
                    if (props3.bump != null) {
                        var value: Float;
                        value = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
                        e.bump(value * 0.5, 0.0, null);
                    }
                    e.setAffectS(8, cast(this.itemInf.props.duration, Float));
                }
            }
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        super.dynOnAttackAnim(s, cinf);
        var totalAnimTime: Float = this.owner.spr.get_anim().getDurationS(60.0) / s.getCastSpeed();
        var totalFrames: Int = this.owner.spr.group.frames.length;
        var ratioOfImpact: Float = cinf.hitFrame / totalFrames;
        var timeBeforeAnimImpact: Float = ratioOfImpact * totalAnimTime;
        var timeBeforeSkillImpact: Float = (s.chargeF > 0.0 ? s.framesToSec(s.chargeF) : 0.0);
        if (timeBeforeAnimImpact >= timeBeforeSkillImpact) {
            var diffTime: Float = timeBeforeAnimImpact - timeBeforeSkillImpact;
            this.owner.spr.get_anim().setPlayRatio(diffTime / totalAnimTime);
        }
        this.owner.spr.get_anim().onEnterFrame = (indexFrame) -> {
        var frameShake: Int = Std.int(cast(cinf.props.threshold, Float));
        var frameBump: Int = Std.int(cast(cinf.props.fullCharge, Float));
        var sprGroupName: String = this.owner.spr.groupName;
        if (sprGroupName == cinf.animId && indexFrame == frameShake) {
            this.doGroundShake(cinf);
        }
        var sprGroupName2: String = this.owner.spr.groupName;
        if (sprGroupName2 == cinf.animId && indexFrame == frameBump) {
            this.owner.bump(cast(this.get_curSkillInf().props.speed, Float) * this.owner.dir, 0.0, null);
        }
        return;
    };
    }

    public function doGroundShake(cinf: Rows.StrikeRow): Void {
        this.owner._level.viewport.bumpAng(-Math.PI * 0.5, cinf.props.offsetY);
        this.owner._level.viewport.shakeS(0.3, cast(cinf.props.offsetY, Float) * 0.7, 0.3);
        var value: Float = this.owner.cx + this.owner.dir * cast(cinf.props.offsetX, Float);
        var targetCX: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
        var owner2: en.Hero = this.owner;
        var targetPX: Float = (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * cast(cinf.props.offsetX, Float) * 24.0;
        var owner3: en.Hero = this.owner;
        var flag: Bool;
        if (owner3._level != null) {
            var levelMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var cx2: Int;
                cx2 = owner3.cx;
                var n: Int;
                n = owner3.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if (levelMap2.hasColl(cx2, n) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0) {
                    flag = true;
                } else if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                    if (owner3._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = owner3._level.map;
                    }
                    cx = owner3.cx;
                    cy = owner3.cy;
                    flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.owner._level.lAudio.playEventOn(this.touchGroundSfx, this.owner, 1.0, 1.0, null);
            if (this.owner.sightCheckCase(targetCX, this.owner.cy, false, null)) {
                var owner4: en.Hero;
                owner4 = this.owner;
                this.owner._level.fx.groundStones(targetPX, (owner4.cy + owner4.yr) * 24.0, null, 0.9);
            }
            this.owner.cancelVelocities();
        }
    }
}
