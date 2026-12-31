// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.slib.AnimManager;

class Club extends tool.Cooldown.Weapon {
    public var trueChargeF: Float;
    public var fullChargeAnnounceDone: Bool;
    public var _isFullCharge: Bool;
    public var brokenSfx: hxd.res.Sound;
    public var touchGroundSfx: hxd.res.Sound;

    public function new(o: en.Hero, i: tool.InventItem) {
        this._isFullCharge = false;
        this.fullChargeAnnounceDone = false;
        this.trueChargeF = 0.0;
        super(o, i);
        this.touchGroundSfx = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_wood_hit_floor.wav", hxd.res.Sound); }) : hxd.res.Sound);
        if (i.hasAffix("Legendary") && !i.hasAffix(this.itemInf.legendAffixes[0].affix)) {
            var brokenAffixes = (cast Data.item.byId.get("ClubBroken") : Rows.ItemRow2).legendAffixes;
            var idx = 0;
            while (idx < brokenAffixes.length) {
                var k = idx;
                idx++;
                var affix: { var affix: String; } = brokenAffixes[k];
                i.removeOneAffix(affix.affix);
            }
            var affixes = this.itemInf.legendAffixes;
            var idx2 = 0;
            while (idx2 < affixes.length) {
                var k2 = idx2;
                idx2++;
                var affix: { var affix: String; } = affixes[k2];
                i.addAffix(affix.affix);
            }
        }
    }

    public function getTrueElapsedChargeS(): Float {
        return this.trueChargeF / 60.0;
    }

    public function getFullChargeRatio(): Float {
        var dynamicCharge: Int = super.get_curSkillInf().dynamicCharge;
        if (dynamicCharge != 3) {
            return 0.0;
        }
        return this.getTrueElapsedChargeS() / cast(super.get_curSkillInf().props.fullCharge, Float);
    }

    public function isFullCharge(): Bool {
        var dynamicCharge: Int = super.get_curSkillInf().dynamicCharge;
        if (dynamicCharge != 3) {
            return this._isFullCharge;
        }
        return this.getTrueElapsedChargeS() >= cast(super.get_curSkillInf().props.fullCharge, Float);
    }

    public override function initSkill(idx: Int, chainInf: Rows.StrikeRow, skill: tool.Weapon.WeaponSkill): Void {
        super.initSkill(idx, chainInf, skill);
        if (this.brokenSfx == null && chainInf.sfxProps.sfxAlt != null) {
            this.brokenSfx = hxd.Res.load(chainInf.sfxProps.sfxAlt).toSound();
        }
        if (idx % 2 == 0) {
            skill.dynOnChargeStart = () -> {
        this.trueChargeF = 0.0;
        this.fullChargeAnnounceDone = false;
        this.playChargeSfx(null, null);
        var play: AnimManager = this.owner.spr.get_anim().play(chainInf.animId, null, null);
        play.play(chainInf.props.altAnim, 99999, true);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(chainInf.animSpd, Float);
        }
        this.requireRelease = true;
        return;
    };
            skill.dynOnCharging = function(r: Float): Void {
        this.trueChargeF += skill.tmod * skill.getCastSpeed();
        if (this.getFullChargeRatio() < 1.0) {
            this.owner._level.fx.chargeCircle(this.owner.get_headX(), this.owner.get_headY(), 20.0 * (1.0 - this.getFullChargeRatio()), this.getFullChargeRatio(), null);
        } else {
            if (!this.fullChargeAnnounceDone && this.getFullChargeRatio() >= 1.1) {
                this.fullChargeAnnounceDone = true;
                this.owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_club_charge_max.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                this.setCritFeedback(null);
            }
        }
        var sprGroupName: String = this.owner.spr.groupName;
        if (sprGroupName != chainInf.animId) {
            var sprGroupName2: String = this.owner.spr.groupName;
            var props = chainInf.props;
            if (sprGroupName2 != props.altAnim) {
                var play: AnimManager;
                play = this.owner.spr.get_anim().play(chainInf.animId, null, null);
                play.play(chainInf.props.altAnim, 99999, true);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(chainInf.animSpd, Float);
                }
                var preloadTime: Float;
                preloadTime = this.owner.spr.group.frames.length / 30.0 * cast(chainInf.animSpd, Float);
                if (preloadTime < this.getTrueElapsedChargeS()) {
                    var loop: AnimManager;
                    loop = this.owner.spr.get_anim().play(chainInf.props.altAnim, null, null).loop(null);
                    if (!loop.destroyed && loop.stack.length > 0) {
                        loop.stack[loop.stack.length - 1].speed = cast(chainInf.animSpd, Float);
                    }
                } else {
                    this.owner.spr.get_anim().setPlayRatio(this.getTrueElapsedChargeS() / preloadTime);
                }
            }
        }
        this.setCycleLossCD();
    };
            skill.dynOnInterrupt = (ratio) -> {
        var nextAttackSpeed: Null<Float>;
        if (ratio < 1.0) {
            return;
        }
        this.stopCritFeedback();
        if (this.isFullCharge()) {
            nextAttackSpeed = 1.0;
        } else {
            nextAttackSpeed = chainInf.props.speed;
        }
        this._isFullCharge = this.isFullCharge();
        this.incrementCycle();
        this.prepare(cast(nextAttackSpeed, Float));
        return;
    };
        }
    }

    public override function onExecute(): Bool {
        var self = this;
        super.onExecute();
        if ((super.get_cycle() : Int) % 2 == 0) {
            return false;
        }
        var isHeavyHit: Bool = this._isFullCharge;
        if (isHeavyHit) {
            this.owner._level.viewport.shakeS(0.3, 0.8, 0.4);
            this.owner._level.viewport.bumpAng(Math.PI * 0.5, cast 1);
            this.owner.cancelVelocities();
        } else {
            this.owner._level.viewport.shakeS(0.5, 0.3, 0.4);
            this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
            var owner2: en.Hero = this.owner;
            var value = this.owner.dir * cast(super.get_curSkillInf().props.speed, Float);
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int = (value > 0.0 ? 1 : -1);
                var value2 = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var value3: Float;
                if (owner2.get_pf() == null) {
                    value3 = 0.0;
                } else {
                    var value4: Float = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value5: Float = value4 - left;
                    value3 = (value5 < 0.0 ? -value5 : value5);
                }
                if (value2 < value3) {
                    (cast owner2 : Entity).bump(value, 0.0, true);
                }
            }
        }
        var flag: Bool;
        if (super.get_cycle() != 1) {
            var owner3: en.Hero = this.owner;
            flag = owner3._level != null && (owner3._level == null ? null : owner3._level.map) != null && ((owner3._level == null ? null : owner3._level.map).hasColl(owner3.cx, owner3.cy + 1) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0 || !owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner3._level == null ? null : owner3._level.map); var slopeX: Int = owner3.cx; var slopeY: Int = owner3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag = false;
        }
        if (flag) {
            this.owner._level.lAudio.playEventOn(this.touchGroundSfx, this.owner, 1.0, 1.0, null);
        }
        var props: Rows.StrikeRowProps = super.get_curSkillInf().props;
        var flag2: Bool;
        if (props.offsetX != null) {
            var owner4: en.Hero = this.owner;
            flag2 = owner4._level != null && (owner4._level == null ? null : owner4._level.map) != null && ((owner4._level == null ? null : owner4._level.map).hasColl(owner4.cx, owner4.cy + 1) && owner4.yr >= (owner4._level == null ? null : owner4._level.map).getGroundYr(owner4.cx, owner4.cy, owner4.xr, owner4.yr) && owner4.dy == 0.0 || !owner4.ignoreSlopes && Math.abs(owner4.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); var slopeX: Int = owner4.cx; var slopeY: Int = owner4.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag2 = false;
        }
        if (flag2) {
            var targetCX = Std.int(this.owner.cx + this.owner.dir * cast(super.get_curSkillInf().props.offsetX, Float));
            var owner5: en.Hero = this.owner;
            var targetPX = (owner5.cx + owner5.xr) * 24.0 + this.owner.dir * cast(super.get_curSkillInf().props.offsetX, Float) * 24.0;
            if (this.owner.sightCheckCase(targetCX, this.owner.cy, (null : Null<Int>))) {
                var owner6: en.Hero = this.owner;
                this.owner._level.fx.groundStones(targetPX, (owner6.cy + owner6.yr) * 24.0, null, super.get_curSkillInf().props.scale);
            }
            if (isHeavyHit) {
                var owner7: en.Hero = this.owner;
                var ownerCx: Int = this.owner.cx;
                var rpDelta = this.owner.dir * cast(super.get_curSkillInf().props.offsetX, Float);
                owner7.breakBreakableGround(ownerCx + Std.int(rpDelta), this.owner.cy);
            }
        } else {
            var cx: Int = this.owner.cx + this.owner.dir * 0;
            var cy: Int = this.owner.cy;
            var map2: LevelMap = this.owner._level.map;
                var spotK: Int = 11;
            var n3: Int = cx + cy * map2.wid;
            var flag3: Bool;
            if (n3 >= map2.fastSpots.length) {
                flag3 = false;
            } else {
                var fastSpot: SpotFlags = map2.fastSpots[n3];
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag3 = true; } else { flag3 = false; }
            }
            if (flag3) {
                this.owner._level.delayer.addS(null, function(): Void {
                    self.owner._level.fx.landSmoke(cx, cy, 20);
                }, 0.0);
            }
            var cx2: Int = this.owner.cx + this.owner.dir;
            var cy = this.owner.cy;
            var map3: LevelMap = this.owner._level.map;
                var spotK2: Int = 11;
            var n5: Int = cx2 + cy * map3.wid;
            var flag4: Bool;
            if (n5 >= map3.fastSpots.length) {
                flag4 = false;
            } else {
                var fastSpot2: SpotFlags = map3.fastSpots[n5];
                if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag4 = true; } else { flag4 = false; }
            }
            if (flag4) {
                this.owner._level.delayer.addS(null, function(): Void {
                    self.owner._level.fx.landSmoke(cx2, cy, 20);
                }, 0.05);
            }
            var cx3: Int = this.owner.cx + this.owner.dir * 2;
            var cy = this.owner.cy;
            var map4: LevelMap = this.owner._level.map;
                var spotK3: Int = 11;
            var n7: Int = cx3 + cy * map4.wid;
            var flag5: Bool;
            if (n7 >= map4.fastSpots.length) {
                flag5 = false;
            } else {
                var fastSpot3: SpotFlags = map4.fastSpots[n7];
                if (fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0) { flag5 = true; } else { flag5 = false; }
            }
            if (flag5) {
                this.owner._level.delayer.addS(null, () -> self.owner._level.fx.landSmoke(cx3, cy, 20), 0.1);
            }
        }
        var anyHit: Bool = false;
        var owner8: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner8._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner8._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (super.canHit(e, null)) {
                this.hitFromWeapon(e);
                anyHit = !Std.is(e, en.inter.BreakableProp);
            }
        }
        if (anyHit && isHeavyHit) {
            super.stopCritFeedback();
            super.playHitSfx(null, null);
            this.owner._level.lAudio.playEvent(this.brokenSfx, 1.0, 1.0, null);
            this.owner.transformInventoryItem(this.item, null);
            var remainingFrames: Int = this.owner.spr.group.frames.length - this.owner.spr.frame;
            var play: AnimManager = this.owner.spr.get_anim().play(super.get_curSkillInf().props.altAnim, null, null);
            var animSpd: Float = cast(super.get_curSkillInf().animSpd, Float);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = animSpd;
            }
            var spentFrames: Int = this.owner.spr.group.frames.length - remainingFrames;
            var framesLength: Int = this.owner.spr.group.frames.length;
            spentFrames = spentFrames < 0 ? 0 : (framesLength < spentFrames ? framesLength : spentFrames);
            var ratio: Float = spentFrames / this.owner.spr.group.frames.length;
            this.owner.spr.get_anim().setPlayRatio(ratio);
            this.owner.spr.setFrame(spentFrames);
            var owner9: en.Hero = this.owner;
            var impactX: Float = (owner9.cx + owner9.xr) * 24.0 + this.owner.dir * 3 * 24;
            var owner10: en.Hero = this.owner;
            var impactY: Float = (owner10.cy + owner10.yr) * 24.0 - owner10.hei * 0.5;
            Boot.ME.slowMo(0.5, 0.2, false, null);
            this.owner.spr.get_anim().suspendForF(60.0 * cast(super.get_curSkillInf().props.duration2, Float));
            this.owner._level.fx.doorExplosion(impactX, impactY, this.owner.dir, 14063996);
            this.owner._level.fx.wood(impactX, impactY, 100, this.owner.dir);
        } else {
            if (anyHit) {
                Boot.ME.slowMo(cast(super.get_curSkillInf().props.duration2, Float), 0.2, false, null);
                this.owner.spr.get_anim().suspendForF(60.0 * cast(super.get_curSkillInf().props.duration2, Float));
            }
        }
        this._isFullCharge = false;
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        if ((super.get_cycle() : Int) % 2 == 0) {
            super.incrementCycle();
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this._isFullCharge);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            this.owner._level.fx.wood((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 10, this.owner.dir);
            var propsBump: Null<Float> = super.get_curSkillInf().props.bump;
            if (propsBump != (cast 0)) {
                var ownerDir: Int;
                ownerDir = this.owner.dir;
                var propsBump2: Float;
                propsBump2 = cast(super.get_curSkillInf().props.bump, Float);
                e.bump(ownerDir * propsBump2, -0.15, null);
            }
            var props: Rows.StrikeRowProps = super.get_curSkillInf().props;
            if (props.duration != null) {
                var value: Float;
                value = e.getDiminishingFactor(68, 1, 3, null) * cast(super.get_curSkillInf().props.duration, Float);
                e.setAffectS(8, value);
            }
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if ((super.get_cycle() : Int) % 2 == 1) {
            super.dynOnAttackAnim(s, cinf);
            var anim: AnimManager = this.owner.spr.get_anim();
            var speed: Float = cast(cinf.animSpd, Float) * super.get_attackSpeed();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = speed;
            }
        }
    }
}
