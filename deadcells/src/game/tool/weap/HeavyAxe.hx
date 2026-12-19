// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;

class HeavyAxe extends tool.Cooldown.Weapon {
    public var shouldCrit: Bool;
    public var touchGroundSfx: hxd.res.Sound;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.shouldCrit = false;
        super(o, i);
        this.touchGroundSfx = (cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_metal_hit_floor.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function set_cycle(v: Int): Int {
        if (this.item.hasAffix("LastCycleSpam")) {
            var var9: Int = this.skills.length - 1;
            this._cycle = var9;
            return var9;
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
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var20: tool.Team = owner2._team;
            e = var20.opponentsIterator.reset(var20);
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
            var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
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
                    var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                    props3 = super.get_curSkillInf().props;
                    if (props3.bump != null) {
                        var var59: Float;
                        var59 = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
                        e.bump(var59 * 0.5, 0.0, null);
                    }
                    e.setAffectS(8, cast(this.itemInf.props.duration, Float));
                }
            }
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        super.dynOnAttackAnim(s, cinf);
        var totalAnimTime: Float = this.owner.spr.get_anim().getDurationS(60.0) / s.getCastSpeed();
        var totalFrames: Int = this.owner.spr.group.frames.length;
        var ratioOfImpact: Float = cinf.hitFrame / totalFrames;
        var timeBeforeAnimImpact: Float = ratioOfImpact * totalAnimTime;
        var timeBeforeSkillImpact: Float;
        if (s.chargeF > 0.0) {
            timeBeforeSkillImpact = s.framesToSec(s.chargeF);
        } else {
            timeBeforeSkillImpact = 0.0;
        }
        if (timeBeforeAnimImpact >= timeBeforeSkillImpact) {
            var diffTime: Float = timeBeforeAnimImpact - timeBeforeSkillImpact;
            this.owner.spr.get_anim().setPlayRatio(diffTime / totalAnimTime);
        }
        this.owner.spr.get_anim().onEnterFrame = (this_) -> {
        var frameShake: Int = Std.int(cast(cinf.props.threshold, Float));
        var frameBump: Int = Std.int(cast(cinf.props.fullCharge, Float));
        var sprGroupName: String = this.owner.spr.groupName;
        if (sprGroupName == cinf.animId && this_ == frameShake) {
            this.doGroundShake(cinf);
        }
        var sprGroupName2: String = this.owner.spr.groupName;
        if (sprGroupName2 == cinf.animId && this_ == frameBump) {
            this.owner.bump(cast(this.get_curSkillInf().props.speed, Float) * this.owner.dir, 0.0, null);
        }
        return;
    };
    }

    public function doGroundShake(cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        this.owner._level.viewport.bumpAng(-Math.PI * 0.5, cinf.props.offsetY);
        this.owner._level.viewport.shakeS(0.3, cast(cinf.props.offsetY, Float) * 0.7, 0.3);
        var var63: Float = this.owner.cx + this.owner.dir * cast(cinf.props.offsetX, Float);
        var targetCX: Int = Std.int((var63 > 0.0 ? var63 + 0.5 : (var63 < 0.0 ? var63 - 0.5 : 0.0)));
        var owner2: en.Hero = this.owner;
        var targetPX: Float = (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * cast(cinf.props.offsetX, Float) * 24.0;
        var owner3: en.Hero = this.owner;
        var var30: Bool;
        if (owner3._level != null) {
            var var17: LevelMap;
            if (owner3._level == null) {
                var17 = null;
            } else {
                var17 = owner3._level.map;
            }
            if (var17 != null) {
                var var86: LevelMap;
                if (owner3._level == null) {
                    var86 = null;
                } else {
                    var86 = owner3._level.map;
                }
                var cx2: Int;
                cx2 = owner3.cx;
                var var89: Int;
                var89 = owner3.cy + 1;
                var var113: LevelMap;
                var var115: Int;
                var var116: Int;
                if (cx2 < 0 || cx2 >= var86.wid || var89 < 0 || var89 >= var86.hei || var86.collisions[cx2 + var89 * var86.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = owner3.yr;
                    var var22: LevelMap;
                    if (owner3._level == null) {
                        var22 = null;
                    } else {
                        var22 = owner3._level.map;
                    }
                    var groundYr: Float;
                    groundYr = var22.getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr);
                    if (yr2 >= groundYr && owner3.dy == 0.0) {
                        var30 = true;
                    } else {
                        if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                            if (owner3._level == null) {
                                var113 = null;
                            } else {
                                var113 = owner3._level.map;
                            }
                            var115 = owner3.cx;
                            var116 = owner3.cy;
                            var30 = var115 >= 0 && var115 < var113.wid && var116 >= 0 && var116 < var113.hei && var113.collisions[var115 + var116 * var113.wid] & 512 != 0;
                        } else {
                            var30 = false;
                        }
                    }
                } else {
                    if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                        if (owner3._level == null) {
                            var113 = null;
                        } else {
                            var113 = owner3._level.map;
                        }
                        var115 = owner3.cx;
                        var116 = owner3.cy;
                        var30 = var115 >= 0 && var115 < var113.wid && var116 >= 0 && var116 < var113.hei && var113.collisions[var115 + var116 * var113.wid] & 512 != 0;
                    } else {
                        var30 = false;
                    }
                }
            } else {
                var30 = false;
            }
        } else {
            var30 = false;
        }
        if (var30) {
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
