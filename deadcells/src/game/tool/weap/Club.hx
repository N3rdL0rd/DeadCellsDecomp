// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.slib.AnimManager;

enum __ClosureCtx_22773 {
    Ctx(arg0: Rows.StrikeRow, arg1: tool.Weapon.WeaponSkill, arg2: tool.weap.Club);
}

enum __ClosureCtx_22777 {
    Ctx(arg0: tool.weap.Club, arg1: Int, arg2: Int);
}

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
            var affixes2 = this.itemInf.legendAffixes;
            var idx2 = 0;
            while (idx2 < affixes2.length) {
                var k2 = idx2;
                idx2++;
                var affix2: { var affix: String; } = affixes2[k2];
                i.addAffix(affix2.affix);
            }
        }
    }

    public function getTrueElapsedChargeS(): Float {
        return this.trueChargeF / 60.0;
    }

    public function getFullChargeRatio(): Float {
        var dynamicCharge2: Int = super.get_curSkillInf().dynamicCharge;
        if (dynamicCharge2 != 3) {
            return 0.0;
        }
        return this.getTrueElapsedChargeS() / cast(super.get_curSkillInf().props.fullCharge, Float);
    }

    public function isFullCharge(): Bool {
        var dynamicCharge2: Int = super.get_curSkillInf().dynamicCharge;
        if (dynamicCharge2 != 3) {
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
        var play2: AnimManager = this.owner.spr.get_anim().play(chainInf.animId, null, null);
        play2.play(chainInf.props.altAnim, 99999, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(chainInf.animSpd, Float);
        }
        this.requireRelease = true;
        return;
    };
            skill.dynOnCharging = function(__lam0: Float): Void {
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
            var props2 = chainInf.props;
            if (sprGroupName2 != props2.altAnim) {
                var play2: AnimManager;
                play2 = this.owner.spr.get_anim().play(chainInf.animId, null, null);
                play2.play(chainInf.props.altAnim, 99999, true);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(chainInf.animSpd, Float);
                }
                var preloadTime: Float;
                preloadTime = this.owner.spr.group.frames.length / 30.0 * cast(chainInf.animSpd, Float);
                if (preloadTime < this.getTrueElapsedChargeS()) {
                    var loop2: AnimManager;
                    loop2 = this.owner.spr.get_anim().play(chainInf.props.altAnim, null, null).loop(null);
                    if (!loop2.destroyed && loop2.stack.length > 0) {
                        loop2.stack[loop2.stack.length - 1].speed = cast(chainInf.animSpd, Float);
                    }
                } else {
                    this.owner.spr.get_anim().setPlayRatio(this.getTrueElapsedChargeS() / preloadTime);
                }
            }
        }
        this.setCycleLossCD();
    };
            skill.dynOnInterrupt = (this_) -> {
        var nextAttackSpeed: Null<Float>;
        if (this_ < 1.0) {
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
            var var102 = this.owner.dir * cast(super.get_curSkillInf().props.speed, Float);
            if (owner2.life > 0 && !owner2.destroyed) {
                var var106: Int = (var102 > 0.0 ? 1 : -1);
                var var11 = 0.5 + (owner2.dx + owner2.bdx + (var102 < 0.0 ? -var102 : var102)) * 5.0;
                var var111: Float;
                if (owner2.get_pf() == null) {
                    var111 = 0.0;
                } else {
                    var var18: Float = owner2.cx + owner2.xr;
                    var var115: Int;
                    if (var106 == -1) {
                        var115 = owner2.get_pf().left;
                    } else {
                        var pf: Platform = owner2.get_pf();
                        var115 = pf.left + pf.wid - 1 + 1;
                    }
                    var var122: Float = var18 - var115;
                    var111 = (var122 < 0.0 ? -var122 : var122);
                }
                if (var11 < var111) {
                    (cast owner2 : Entity).bump(var102, 0.0, true);
                }
            }
        }
        var var33: Bool;
        if (super.get_cycle() != 1) {
            var owner3: en.Hero = this.owner;
            var33 = owner3._level != null && (owner3._level == null ? null : owner3._level.map) != null && ((owner3._level == null ? null : owner3._level.map).hasColl(owner3.cx, owner3.cy + 1) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0 || !owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner3._level == null ? null : owner3._level.map); var slopeX: Int = owner3.cx; var slopeY: Int = owner3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var33 = false;
        }
        if (var33) {
            this.owner._level.lAudio.playEventOn(this.touchGroundSfx, this.owner, 1.0, 1.0, null);
        }
        var props2: Rows.StrikeRowProps = super.get_curSkillInf().props;
        var var41: Bool;
        if (props2.offsetX != null) {
            var owner4: en.Hero = this.owner;
            var41 = owner4._level != null && (owner4._level == null ? null : owner4._level.map) != null && ((owner4._level == null ? null : owner4._level.map).hasColl(owner4.cx, owner4.cy + 1) && owner4.yr >= (owner4._level == null ? null : owner4._level.map).getGroundYr(owner4.cx, owner4.cy, owner4.xr, owner4.yr) && owner4.dy == 0.0 || !owner4.ignoreSlopes && Math.abs(owner4.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); var slopeX: Int = owner4.cx; var slopeY: Int = owner4.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var41 = false;
        }
        if (var41) {
            var targetCX = Std.int(this.owner.cx + this.owner.dir * cast(super.get_curSkillInf().props.offsetX, Float));
            var owner5: en.Hero = this.owner;
            var targetPX = (owner5.cx + owner5.xr) * 24.0 + this.owner.dir * cast(super.get_curSkillInf().props.offsetX, Float) * 24.0;
            if (this.owner.sightCheckCase(targetCX, this.owner.cy, (null : Null<Int>))) {
                var owner6: en.Hero = this.owner;
                this.owner._level.fx.groundStones(targetPX, (owner6.cy + owner6.yr) * 24.0, null, super.get_curSkillInf().props.scale);
            }
            if (isHeavyHit) {
                var owner7: en.Hero = this.owner;
                var ownerCx2: Int = this.owner.cx;
                var rpDelta = this.owner.dir * cast(super.get_curSkillInf().props.offsetX, Float);
                owner7.breakBreakableGround(ownerCx2 + Std.int(rpDelta), this.owner.cy);
            }
        } else {
            var var319: Int = this.owner.cx + this.owner.dir * 0;
            var cy: Int = this.owner.cy;
            var map2: LevelMap = this.owner._level.map;
                var spotK: Int = 11;
            var var327: Int = var319 + cy * map2.wid;
            var var50: Bool;
            if (var327 >= map2.fastSpots.length) {
                var50 = false;
            } else {
                var var51: SpotFlags = map2.fastSpots[var327];
                if (var51 != null && (spotK > 31 ? var51.high : var51.low) & 1 << spotK != 0) { var50 = true; } else { var50 = false; }
            }
            if (var50) {
                this.owner._level.delayer.addS(null, function(): Void {
                    self.owner._level.fx.landSmoke(var319, cy, 20);
                }, 0.0);
            }
            var var345: Int = this.owner.cx + this.owner.dir;
            var cy = this.owner.cy;
            var map3: LevelMap = this.owner._level.map;
                var spotK2: Int = 11;
            var var353: Int = var345 + cy * map3.wid;
            var var356: Bool;
            if (var353 >= map3.fastSpots.length) {
                var356 = false;
            } else {
                var var359: SpotFlags = map3.fastSpots[var353];
                if (var359 != null && (spotK2 > 31 ? var359.high : var359.low) & 1 << spotK2 != 0) { var356 = true; } else { var356 = false; }
            }
            if (var356) {
                this.owner._level.delayer.addS(null, function(): Void {
                    self.owner._level.fx.landSmoke(var345, cy, 20);
                }, 0.05);
            }
            var var381: Int = this.owner.cx + this.owner.dir * 2;
            var cy = this.owner.cy;
            var map4: LevelMap = this.owner._level.map;
                var spotK3: Int = 11;
            var var389: Int = var381 + cy * map4.wid;
            var var392: Bool;
            if (var389 >= map4.fastSpots.length) {
                var392 = false;
            } else {
                var var395: SpotFlags = map4.fastSpots[var389];
                if (var395 != null && (spotK3 > 31 ? var395.high : var395.low) & 1 << spotK3 != 0) { var392 = true; } else { var392 = false; }
            }
            if (var392) {
                this.owner._level.delayer.addS(null, () -> self.owner._level.fx.landSmoke(var381, cy, 20), 0.1);
            }
        }
        var anyHit: Bool = false;
        var owner8: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner8._team == null) {
            e = null;
        } else {
            var var412: tool.Team = owner8._team;
            e = var412.opponentsIterator.reset(var412);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = !Std.is(e1, en.inter.BreakableProp);
            }
        }
        if (anyHit && isHeavyHit) {
            super.stopCritFeedback();
            super.playHitSfx(null, null);
            this.owner._level.lAudio.playEvent(this.brokenSfx, 1.0, 1.0, null);
            this.owner.transformInventoryItem(this.item, null);
            var var440: Int = this.owner.spr.group.frames.length - this.owner.spr.frame;
            var play2: AnimManager = this.owner.spr.get_anim().play(super.get_curSkillInf().props.altAnim, null, null);
            var animSpd2: Float = cast(super.get_curSkillInf().animSpd, Float);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = animSpd2;
            }
            var spentFrames: Int = this.owner.spr.group.frames.length - var440;
            var framesLength: Int = this.owner.spr.group.frames.length;
            spentFrames = spentFrames < 0 ? 0 : (framesLength < spentFrames ? framesLength : spentFrames);
            var ratio: Float = spentFrames / this.owner.spr.group.frames.length;
            this.owner.spr.get_anim().setPlayRatio(ratio);
            this.owner.spr.setFrame(spentFrames);
            var owner9: en.Hero = this.owner;
            var var503: Float = (owner9.cx + owner9.xr) * 24.0 + this.owner.dir * 3 * 24;
            var owner10: en.Hero = this.owner;
            var impactY: Float = (owner10.cy + owner10.yr) * 24.0 - owner10.hei * 0.5;
            Boot.ME.slowMo(0.5, 0.2, false, null);
            this.owner.spr.get_anim().suspendForF(60.0 * cast(super.get_curSkillInf().props.duration2, Float));
            this.owner._level.fx.doorExplosion(var503, impactY, this.owner.dir, 14063996);
            this.owner._level.fx.wood(var503, impactY, 100, this.owner.dir);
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
            var props2: Rows.StrikeRowProps = super.get_curSkillInf().props;
            if (props2.duration != null) {
                var var68: Float;
                var68 = e.getDiminishingFactor(68, 1, 3, null) * cast(super.get_curSkillInf().props.duration, Float);
                e.setAffectS(8, var68);
            }
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if ((super.get_cycle() : Int) % 2 == 1) {
            super.dynOnAttackAnim(s, cinf);
            var anim: AnimManager = this.owner.spr.get_anim();
            var var20: Float = cast(cinf.animSpd, Float) * super.get_attackSpeed();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = var20;
            }
        }
    }

    public static function __anon_36170(chainInf: __ClosureCtx_22773, skill: Float): Void {
        var var2: tool.weap.Club = (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; });
        var2.trueChargeF += (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, __param, _): __param; }).tmod * (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, __param, _): __param; }).getCastSpeed();
        if ((switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).getFullChargeRatio() < 1.0) {
            (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).owner._level.fx.chargeCircle((switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).owner.get_headX(), (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).owner.get_headY(), 20.0 * (1.0 - (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).getFullChargeRatio()), (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).getFullChargeRatio(), null);
        } else {
            if (!(switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).fullChargeAnnounceDone && (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).getFullChargeRatio() >= 1.1) {
                (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).fullChargeAnnounceDone = true;
                (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_club_charge_max.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).setCritFeedback(null);
            }
        }
        var sprGroupName: String = (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).owner.spr.groupName;
        if (sprGroupName != (switch (chainInf) { case __ClosureCtx_22773.Ctx(__param, _, _): __param; }).animId) {
            var sprGroupName2: String = (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).owner.spr.groupName;
            var props2: Rows.StrikeRowProps = (switch (chainInf) { case __ClosureCtx_22773.Ctx(__param, _, _): __param; }).props;
            if (sprGroupName2 != props2.altAnim) {
                var play2: AnimManager;
                play2 = (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).owner.spr.get_anim().play((switch (chainInf) { case __ClosureCtx_22773.Ctx(__param, _, _): __param; }).animId, null, null);
                play2.play((switch (chainInf) { case __ClosureCtx_22773.Ctx(__param, _, _): __param; }).props.altAnim, 99999, true);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast((switch (chainInf) { case __ClosureCtx_22773.Ctx(__param, _, _): __param; }).animSpd, Float);
                }
                var preloadTime: Float;
                preloadTime = (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).owner.spr.group.frames.length / 30.0 * cast((switch (chainInf) { case __ClosureCtx_22773.Ctx(__param, _, _): __param; }).animSpd, Float);
                if (preloadTime < (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).getTrueElapsedChargeS()) {
                    var loop2: AnimManager;
                    loop2 = (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).owner.spr.get_anim().play((switch (chainInf) { case __ClosureCtx_22773.Ctx(__param, _, _): __param; }).props.altAnim, null, null).loop(null);
                    if (!loop2.destroyed && loop2.stack.length > 0) {
                        loop2.stack[loop2.stack.length - 1].speed = cast((switch (chainInf) { case __ClosureCtx_22773.Ctx(__param, _, _): __param; }).animSpd, Float);
                    }
                } else {
                    (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).owner.spr.get_anim().setPlayRatio((switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).getTrueElapsedChargeS() / preloadTime);
                }
            }
        }
        (switch (chainInf) { case __ClosureCtx_22773.Ctx(_, _, __param): __param; }).setCycleLossCD();
    }

    public static function __anon_36172(arg0: __ClosureCtx_22777): Void {
        (switch (arg0) { case __ClosureCtx_22777.Ctx(__param, _, _): __param; }).owner._level.fx.landSmoke((switch (arg0) { case __ClosureCtx_22777.Ctx(_, __param, _): __param; }), (switch (arg0) { case __ClosureCtx_22777.Ctx(_, _, __param): __param; }), 20);
    }

    public static function __anon_36173(arg0: __ClosureCtx_22777): Void {
        (switch (arg0) { case __ClosureCtx_22777.Ctx(__param, _, _): __param; }).owner._level.fx.landSmoke((switch (arg0) { case __ClosureCtx_22777.Ctx(_, __param, _): __param; }), (switch (arg0) { case __ClosureCtx_22777.Ctx(_, _, __param): __param; }), 20);
    }
}
