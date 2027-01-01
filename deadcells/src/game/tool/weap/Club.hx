// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.slib.AnimManager;
import libs.MLib;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.misc.Color;
import libs.misc.Lib;

class Club extends tool.Weapon {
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
        this.touchGroundSfx = hxd.Res.sfx.weapon.weapon_wood_hit_floor;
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
                this.owner._level.lAudio.playEvent(hxd.Res.sfx.weapon.weapon_club_charge_max, null, null, null);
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
                var absDiff: Float;
                if (owner2.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float = ownerCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value2 < absDiff) {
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
            var levelMap: LevelMap = this.owner._level.map;
                var spotK: Int = 11;
            var cellIdx: Int = cx + cy * levelMap.wid;
            var flag3: Bool;
            if (cellIdx >= levelMap.fastSpots.length) {
                flag3 = false;
            } else {
                var fastSpot: SpotFlags = levelMap.fastSpots[cellIdx];
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag3 = true; } else { flag3 = false; }
            }
            if (flag3) {
                this.owner._level.delayer.addS(null, function(): Void {
                    self.owner._level.fx.landSmoke(cx, cy, 20);
                }, 0.0);
            }
            var cx2: Int = this.owner.cx + this.owner.dir;
            var cy = this.owner.cy;
            var levelMap2: LevelMap = this.owner._level.map;
                var spotK2: Int = 11;
            var cellIdx2: Int = cx2 + cy * levelMap2.wid;
            var flag4: Bool;
            if (cellIdx2 >= levelMap2.fastSpots.length) {
                flag4 = false;
            } else {
                var fastSpot2: SpotFlags = levelMap2.fastSpots[cellIdx2];
                if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag4 = true; } else { flag4 = false; }
            }
            if (flag4) {
                this.owner._level.delayer.addS(null, function(): Void {
                    self.owner._level.fx.landSmoke(cx2, cy, 20);
                }, 0.05);
            }
            var cx3: Int = this.owner.cx + this.owner.dir * 2;
            var cy = this.owner.cy;
            var levelMap3: LevelMap = this.owner._level.map;
                var spotK3: Int = 11;
            var cellIdx3: Int = cx3 + cy * levelMap3.wid;
            var flag5: Bool;
            if (cellIdx3 >= levelMap3.fastSpots.length) {
                flag5 = false;
            } else {
                var fastSpot3: SpotFlags = levelMap3.fastSpots[cellIdx3];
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
                var sec: Float;
                sec = e.getDiminishingFactor(68, 1, 3, null) * cast(super.get_curSkillInf().props.duration, Float);
                e.setAffectS(8, sec);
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

class ClubBroken extends tool.Weapon {
    public var woodRechargeFXDone: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.woodRechargeFXDone = true;
        super(o, i);
        i.getCountdown = function(): { var i: Int; @:optional var max: Null<Int>; } {
        var value: Float;
        var frames: Float;
        var value2: Float;
        var n: Int;
        if (this.owner != null && this.owner.cd != null && !this.owner.cd.has("customWoodClubAutoTransform" + this.item.permanentId) || this.owner == null || this.owner.cd == null) {
            value2 = 0.0;
            value = value2;
        } else {
            frames = this.owner.cd.getF("customWoodClubAutoTransform" + this.item.permanentId);
            value2 = frames / this.owner.cd.baseFps;
            value = value2;
        }
        if (value2 > 0.0) {
            var n2: Int = Std.int(value2 + 0.5);
            n = (n2 < value ? n2 + 1 : n2);
        } else {
            if (value2 < 0.0) {
                var value3 = Std.int(value2 - 0.5);
                n = (value3 < value ? value3 + 1 : value3);
            } else {
                n = 0;
            }
        }
        return { i: (n > 0 ? n : 0), max: null };
    };
        if (i.hasAffix("Legendary") && !i.hasAffix(this.itemInf.legendAffixes[0].affix)) {
            var rtBatchRecord: Rows.ItemRow2 = cast Data.item.byId.get("Club");
            var rtAffixes = (cast rtBatchRecord.legendAffixes : Array<{ var affix: String; }>);
            var rtBatchI = 0;
            while (rtBatchI < rtAffixes.length) {
                var affix = rtAffixes[rtBatchI++];
                i.removeOneAffix(affix.affix);
            }
            var rtBatchOther = this.itemInf.legendAffixes;
            var rtBatchI = 0;
            while (rtBatchI < rtBatchOther.length) {
                var affix = rtBatchOther[rtBatchI++];
                i.addAffix(affix.affix);
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var value: Float = (super.isLastCycle() ? 0.25 : 0.1) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float;
                ownerCellX = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float;
                diff = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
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
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            this.owner._level.fx.wood((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 10, this.owner.dir);
            var propsBump: Null<Float> = super.get_curSkillInf().props.bump;
            if (propsBump != (cast 0)) {
                var ownerDir: Int;
                ownerDir = this.owner.dir;
                var propsBump2: Float;
                propsBump2 = cast(super.get_curSkillInf().props.bump, Float);
                var value: Float;
                value = ownerDir * propsBump2;
                var value2: Float;
                value2 = (super.get_cycle() == 0 ? -0.15 : 0.0);
                e.bump(value, value2, null);
            }
            var props: Rows.StrikeRowProps = super.get_curSkillInf().props;
            if (props.duration != null) {
                var propsDuration: Float;
                propsDuration = cast(super.get_curSkillInf().props.duration, Float);
                e.setAffectS(8, propsDuration);
            }
        }
        if (this.item.hasAffix("RebuildOnKill") && e.life <= 0) {
            this.owner.cd.unset("customWoodClubAutoTransform" + this.item.permanentId);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.owner.cd.has("autoTransformItem" + this.item.permanentId)) {
            this.woodRechargeFXDone = false;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var n: Int = 1304428544 | (this.item.permanentId & 2097151);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var frames: Float = this.owner.cd.getF("autoTransformItem" + this.item.permanentId);
            ownerCd2._setF(n, frames / this.owner.cd.baseFps * ownerCd.baseFps, false);
            this.owner.cd.unset("autoTransformItem" + this.item.permanentId);
        }
        if (this.owner != null && this.owner.cd != null && !this.owner.cd.has("customWoodClubAutoTransform" + this.item.permanentId)) {
            this.anticipateNext = false;
            if (!super.isCharging()) {
                this.owner.transformInventoryItem(this.item, null);
                this.woodRechargeCompleteFX();
            }
        }
    }

    public override function onAnticipate(): Void {
        if (this.owner != null && this.owner.cd != null && !this.owner.cd.has("customWoodClubAutoTransform" + this.item.permanentId)) {
            this.anticipateNext = false;
        }
    }

    public function woodRechargeFX(): Void {
        this.woodRechargeFXDone = true;
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var pow: ((Float, Float) -> Float) = Math.pow;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var fx2: Fx = this.owner._level.fx;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var fx: Fx = fx2;
        var fxTile: tool.FxTileCache = assetsFxTile;
        var hero: en.Hero = this.owner;
        GRID = 24;
        var n: Int = 50;
        var i: Int = 0;
        while (i < n) {
            i++;
            var p: HParticle = fx.allocBgNormal(fxTile._fxGibWood[Std.random(fxTile._fxGibWood.length)], (hero.cx + hero.xr) * 24.0 + rnd(0.0, 300.0, true), (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + rnd(0.0, 150.0, true), (null : { var __alloc: Int; }));
            var rnd2: Float = rnd(0.0, 0.4);
            var red: Float = 16777215 >>> 16;
            var value2: Float = ((0 >>> 16) - red) * rnd2;
            var value3: Float = red + value2;
            p.r = Std.int((red + value2 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) / 255.0;
            var green: Float = 16777215 >>> 8 & 255;
            var mixedGreen: Float = green + ((0 >>> 8 & 255) - green) * rnd2;
            p.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
            var blue: Float = 16777215 & 255;
            var value7: Float = ((0 & 255) - blue) * rnd2;
            var value8: Float = blue + value7;
            p.b = Std.int((blue + value7 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
            p.scaleX = p.scaleY = rnd(0.5, 1.5);
            p.setFadeS(1.0, 0.3, 1.5);
            p.rotation = rnd(0.0, 6.28);
            p.dr = rnd(0.1, 0.3, true);
            p.set_lifeS(rnd(1.0, 2.0));
            p.userData = hero;
            p.onUpdate = fx._attractByEntity;
        }
    }

    public function woodRechargeCompleteFX(): Void {
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var pow = Math.pow;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var fx2: Fx = this.owner._level.fx;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var fx: Fx = fx2;
        var fxTile: tool.FxTileCache = assetsFxTile;
        var hero: en.Hero = this.owner;
        GRID = 24;
        var c: Int = 6699527;
        var i: Int = 0;
        var p: HParticle;
        while (i < 55) {
            i++;
            p = fx.allocMid(fxTile._fxLongLine[Std.random(fxTile._fxLongLine.length)], (hero.cx + hero.xr) * 24.0 + rnd(0.0, 25.0, true), (hero.cy + hero.yr) * 24.0 - hero.hei * rnd(0.2, 0.8), (null : { var __alloc: Int; }));
            p.setFadeS(rnd(0.4, 0.8), 0.1, 0.2);
            p.colorize(6699527);
            p.dy = rnd(2.0, 4.0, true);
            p.dsX = rnd(0.2, 0.3);
            p.dsFrict = 0.9;
            p.rotation = 1.57;
            p.frictX = p.frictY = rnd(0.92, 0.96);
            p.set_lifeS(rnd(0.2, 0.3));
            p.userData = hero;
            p.onUpdate = fx._trackEntity;
        }
        i = 0;
        while (i < 20) {
            i++;
            p = fx.allocMid(fxTile._fxGibWood[Std.random(fxTile._fxGibWood.length)], (hero.cx + hero.xr) * 24.0 + rnd(0.0, 30.0, true), (hero.cy + hero.yr) * 24.0 - rnd(6.0, 8.0), (null : { var __alloc: Int; }));
            p.setFadeS(rnd(0.4, 0.8), 0.1, 0.2);
            p.colorize(c);
            p.dx = rnd(0.0, 2.0) * (p.x < (hero.cx + hero.xr) * 24.0 ? 1 : -1);
            p.gy = -rnd(0.15, 0.32);
            p.rotation = rnd(0.0, 0.05, true);
            p.frictX = p.frictY = rnd(0.85, 0.95);
            var pScaleX: Float = p.scaleX;
            p.scaleX *= rnd(0.5, 0.7, true);
            var pScaleY: Float = p.scaleY;
            p.scaleY *= rnd(0.9, 1.8, true);
            p.scaleMul = rnd(0.9, 0.95);
            p.alphaFlicker = 0.5;
            p.set_lifeS(rnd(0.3, 0.7));
            p.userData = hero;
            p.onUpdate = fx._trackEntity;
        }
        i = 0;
        while (i < 30) {
            i++;
            p = fx.allocMid(fxTile._fxGibWood[Std.random(fxTile._fxGibWood.length)], (hero.cx + hero.xr) * 24.0 + rnd(0.0, 15.0, true), (hero.cy + hero.yr) * 24.0 - rnd(1.0, 3.0), (null : { var __alloc: Int; }));
            var rnd2: Float = rnd(0.4, 0.6);
            p.maxAlpha = rnd2;
            p.colorize(c);
            p.dx = rnd(0.0, 2.0, true);
            p.rotation = rnd(0.0, 0.05, true);
            p.frictX = p.frictY = rnd(0.85, 0.95);
            var pScaleX2: Float = p.scaleX;
            p.scaleX *= rnd(0.7, 1.0, true);
            var pScaleY2: Float = p.scaleY;
            p.scaleY *= rnd(0.6, 1.0, true);
            p.scaleMul = rnd(0.9, 0.95);
            p.alphaFlicker = 0.5;
            p.set_lifeS(rnd(0.3, 0.7));
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var flag: Bool;
        if (!this.woodRechargeFXDone) {
            var value: Float;
            if (this.owner != null && this.owner.cd != null && !this.owner.cd.has("customWoodClubAutoTransform" + this.item.permanentId) || this.owner == null || this.owner.cd == null) {
                value = 0.0;
            } else {
                var frames: Float = this.owner.cd.getF("customWoodClubAutoTransform" + this.item.permanentId);
                value = frames / this.owner.cd.baseFps;
            }
            flag = value <= 1.0;
        } else {
            flag = false;
        }
        if (flag) {
            this.owner._level.lAudio.playEvent(hxd.Res.sfx.weapon.weapon_club_ready, null, null, null);
            this.woodRechargeFX();
        }
    }
}
