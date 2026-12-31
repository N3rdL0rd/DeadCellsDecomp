// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;
import libs.RandDeck;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.__ClosureCtx_23226;

class Tombstone extends tool.Cooldown.Weapon {
    public var modelNum: Int;
    public var modelNumRandDeck: RandDeck;
    public var doomSfx: hxd.res.Sound;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.modelNumRandDeck = new RandDeck(null);
        for (i1 in 1...this.itemInf.props.count) {
            this.modelNumRandDeck.push(i1);
        }
        this.modelNumRandDeck.shuffle();
        var m: Null<Int> = this.modelNumRandDeck.pop();
        this.modelNum = m;
        var doomSfxName: String = (this.wInfos.strikeChain[2] != null ? this.wInfos.strikeChain[2].sfxProps.sfxAlt : "sfx/weapon/absorb.wav");
        if (doomSfxName == null) {
            doomSfxName = "sfx/weapon/absorb.wav";
        }
        this.doomSfx = hxd.Res.load(doomSfxName).toSound();
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (super.isLastCycle()) {
            this.owner._level.viewport.shakeS(0.3, 0.8, 0.4);
            this.owner._level.viewport.bumpAng(Math.PI * 0.5, cast 1);
            this.owner.cancelVelocities();
        } else {
            this.owner._level.viewport.shakeS(0.5, 0.3, 0.4);
            this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
            var owner2: en.Hero = this.owner;
            var value: Float = this.owner.dir * cast(super.get_curSkillInf().props.speed, Float);
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int;
                n = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var value3: Float;
                if (owner2.get_pf() == null) {
                    value3 = 0.0;
                } else {
                    var value4: Float = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value5: Float;
                    value5 = value4 - left;
                    value3 = (value5 < 0.0 ? -value5 : value5);
                }
                if (value2 < value3) {
                    (cast owner2 : Entity).bump(value, 0.0, true);
                }
            }
        }
        if (super.get_curSkillInf().props.offsetX != null) {
            var targetCX: Int = Std.int(this.owner.cx + this.owner.dir * cast(super.get_curSkillInf().props.offsetX, Float));
            var owner3: en.Hero = this.owner;
            var targetPX: Float = (owner3.cx + owner3.xr) * 24.0 + this.owner.dir * cast(super.get_curSkillInf().props.offsetX, Float) * 24.0;
            this.owner.breakBreakableGround(targetCX, this.owner.cy);
            var owner4: en.Hero = this.owner;
            var flag: Bool;
            if (owner4._level != null && (owner4._level == null ? null : owner4._level.map) != null) {
                var groundMap: LevelMap = (owner4._level == null ? null : owner4._level.map);
                var groundX: Int = owner4.cx;
                var groundY: Int = owner4.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && owner4.yr >= (owner4._level == null ? null : owner4._level.map).getGroundYr(owner4.cx, owner4.cy, owner4.xr, owner4.yr) && owner4.dy == 0.0)) {
                    if (!owner4.ignoreSlopes && Math.abs(owner4.dy) < 0.1) {
                        var slopeMap: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var slopeX: Int = owner4.cx;
                        var slopeY: Int = owner4.cy;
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
            if (flag && this.owner.sightCheckCase(targetCX, this.owner.cy, (null : Null<Int>))) {
                var owner5: en.Hero;
                owner5 = this.owner;
                this.owner._level.fx.groundStones(targetPX, (owner5.cy + owner5.yr) * 24.0, null, super.get_curSkillInf().props.scale);
            }
        }
        var anyHit: Bool = false;
        var owner6: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner6._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner6._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        if (anyHit) {
            Boot.ME.slowMo(cast(super.get_curSkillInf().props.duration, Float), cast(super.get_curSkillInf().props.duration2, Float), false, null);
        }
        return anyHit;
    }

    public function doGlas(wave: Int, targetMobs: Array<en.Mob>): Void {
        var owner2: en.Hero = this.owner;
        owner2.diminishingReturns[69] = 0;
        owner2.diminishingReturnsTimers[69] = 0.0;
        var ratio: Float = 1.0;
        var maxDiminishingFactor: Null<Float> = (this.item.hasAffix("CascadingTomb") ? cast(this.itemInf.props.limit, Float) + cast(this.itemInf.props.buff, Float) : this.itemInf.props.limit);
        var i: Int = 0;
        var n: Int = wave + 1;
        while (i < n) {
            i++;
            ratio = this.owner.getDiminishingFactor(69, 1, Std.int(cast(maxDiminishingFactor, Float)), null);
        }
        var doomedOne: Bool = false;
        for (mob in targetMobs) {
            if (ratio > 0.0 && mob.life > 0 && !mob.destroyed && !mob.cd.fastCheck.exists(1428160512)) {
                this.modelNum = (this.modelNumRandDeck != null ? (this.modelNumRandDeck.pop() : Null<Int>) : 1);
                var tombstone: en.TombstoneEntity;
                tombstone = new en.TombstoneEntity(mob._level, mob.cx, mob.cy - 2, this.item, this.owner, this.modelNum, Std.random(3), mob, ratio, wave, targetMobs);
                tombstone.init();
                mob.cd._setF(1428160512, cast(this.itemInf.props.duration2, Float) * 0.5 * mob.cd.baseFps, false);
                doomedOne = true;
            } else {
                if (ratio <= 0.0) {
                    mob.customStatuses.remove("affectTombstone");
                    mob.refreshIcons();
                }
            }
        }
        if (doomedOne) {
            var owner4: en.Hero = this.owner;
            var owner3: en.Hero = this.owner;
            this.owner._level.lAudio.playEventAt(this.doomSfx, (owner4.cx + owner4.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, null, null, null);
            Boot.ME.slowMo(0.15, 0.75, null, null);
        }
    }

    public function checkMobStatus(): Void {
        var targetedMobs: Array<en.Mob> = ([] : Array<en.Mob>);
        for (tombstone in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 16736) : Array<en.TombstoneEntity>)) {
            tombstone.addTargetedMobs(targetedMobs);
        }
        var owner: en.Hero = this.owner;
        var reset: tool.Team.TeamMobIterator;
        if (owner._team == null) {
            reset = null;
        } else {
            var team: tool.Team = owner._team;
            reset = team.opponentMobsIterator.reset(team);
        }
        while (reset.team.opposingTeams != null) {
            if (reset.teamIdx >= reset.team.opposingTeams.length) {
                break;
            }
            if (reset.team.opposingTeams[reset.teamIdx] != null) {
                if (reset.memberIdx >= reset.team.opposingTeams[reset.teamIdx].asMobs.length) {
                    break;
                }
                var mob: en.Mob = reset.next();
                if (targetedMobs.indexOf(mob, null) == -1) {
                    mob.customStatuses.remove("affectTombstone");
                    mob.refreshIcons();
                }
            } else {
                break;
            }
        }
    }

    public override function initSkill(idx: Int, chainInf: Rows.StrikeRow, skill: tool.Weapon.WeaponSkill): Void {
        super.initSkill(idx, chainInf, skill);
        if (idx >= this.wInfos.strikeChain.length - 1) {
            var bumped = false;
            skill.dynOnChargeStart = function(): Bool {
        return bumped = false;
    };
            skill.dynOnCharging = function(value: Float): Void {
                if (value >= cast(chainInf.props.fullCharge, Float)) {
                    if (!bumped) {
                        Boot.ME.slowMo((((skill.chargeF : Float) > 0.0 ? skill.framesToSec(skill.chargeF) : 0.0) : Float), 0.7, null, null);
                        this.owner.bump(this.owner.dir * cast(chainInf.props.speed, Float), 0.0, null);
                        this.owner.setAffectS(4, (((skill.chargeF : Float) > 0.0 ? skill.framesToSec(skill.chargeF) : 0.0) : Float));
                        bumped = true;
                    }
                }
            };
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var mob2: en.Mob;
        var flag: Bool;
        var reset: tool.Team.TeamMobIterator;
        var team: tool.Team;
        var mob: en.Mob;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var value5: Float;
        var flag2: Bool;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(7, super.isLastCycle());
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && super.get_curSkillInf().props.bump != null) {
            e.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float), 0.0, null);
        }
        if (super.isLastCycle() && Std.is(e, en.Mob)) {
            if (e.life > 0) {
                mob2 = (cast e : en.Mob);
                if (mob2._infos == null) {
                    mob2._infos = Data.mob.byId.get(mob2.type);
                }
                flag = mob2._infos.genTags & 1 << 2 != 0;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag && !this.owner.cd._hasSetF(1423966208, 1.0, false)) {
            var tombstone: en.TombstoneEntity = new en.TombstoneEntity(this.owner._level, e.cx, e.cy, this.item, this.owner, this.modelNum, this.owner.dir, null, 0.0, -1, null);
            tombstone.init();
            var ratio: Float = this.owner.spr.get_anim().getPlayRatio();
            var play: AnimManager = this.owner.spr.get_anim().play(super.get_curSkillInf().animId + "without", null, null);
            var animSpd: Float = cast(super.get_curSkillInf().animSpd, Float);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = animSpd;
            }
            this.owner.spr.get_anim().setPlayRatio(ratio);
            this.owner._level.fx.radiusExplosion((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, cast(super.get_curSkillInf().props.range, Float) - 0.5, 5587165);
            var targets: Array<en.Mob> = ([] : Array<en.Mob>);
            var owner: en.Hero = this.owner;
            if (owner._team == null) {
                reset = null;
            } else {
                team = owner._team;
                reset = team.opponentMobsIterator.reset(team);
            }
            while (reset.team.opposingTeams != null) {
                if (reset.teamIdx >= reset.team.opposingTeams.length) {
                    break;
                }
                if (reset.team.opposingTeams[reset.teamIdx] != null) {
                    if (reset.memberIdx >= reset.team.opposingTeams[reset.teamIdx].asMobs.length) {
                        break;
                    }
                    mob = reset.next();
                    if (mob != e) {
                        if (e == null) {
                            value = 99999.0;
                        } else {
                            value2 = (mob.cx + mob.xr) * 24.0;
                            value3 = (mob.cy + mob.yr) * 24.0 - mob.hei * 0.5;
                            value4 = (e.cx + e.xr) * 24.0;
                            value5 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                            value = Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5));
                        }
                        flag2 = value <= cast(super.get_curSkillInf().props.range, Float) * 24.0;
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        targets.push(mob);
                        mob.customStatuses.remove("affectTombstone");
                        mob.refreshIcons();
                        mob.customStatuses.push("affectTombstone");
                        mob.refreshIcons();
                    }
                } else {
                    break;
                }
            }
            this.doGlas(0, targets);
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(cinf.animId + this.modelNum, null, null).stopOnLastFrame();
            var cinfAnimSpd2: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                cinfAnimSpd2 = cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd;
            } else {
                cinfAnimSpd2 = 1.0;
            }
            var speed: Float = cinfAnimSpd2 * super.get_curSkill().getCastSpeed();
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = speed;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public override function set_cycle(v: Int): Int {
        if (v == 0) {
            var modelNumRandDeck: Int = (this.modelNumRandDeck != null ? cast((this.modelNumRandDeck.pop() : Null<Int>), Int) : 1);
            this.modelNum = modelNumRandDeck;
        }
        return super.set_cycle(v);
    }

    public override function onOwnerCooldownEnd(k: String, idx: Int): Void {
        if (k == "checkTombstoneStatuses") {
            this.checkMobStatus();
        }
    }
}
